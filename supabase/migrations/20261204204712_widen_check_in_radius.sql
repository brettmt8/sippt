-- the only way a check-in gets written.
-- the client sends where it is and which shop it claims to be at.
-- everything else (user, quest, points) is decided here.

create or replace function public.check_in(
  p_shop_id bigint,
  p_latitude double precision,
  p_longitude double precision
)
returns public.check_ins
language plpgsql
security definer
set search_path = ''
as $$
declare
  c_earth_radius_ft constant double precision := 20902231;
  c_max_distance_ft constant double precision := 200;
  v_user_id uuid := auth.uid();
  v_shop public.shops%rowtype;
  v_quest public.quests%rowtype;
  v_distance_ft double precision;
  v_check_in public.check_ins%rowtype;
begin
  -- who is checking in comes from the session, never from the client
  if v_user_id is null then
    raise exception 'Not authenticated';
  end if;

  -- the shop must exist
  select * into v_shop
  from public.shops s
  where s.id = p_shop_id;

  if not found then
    raise exception 'Shop % not found', p_shop_id;
  end if;

  -- the user must be near the shop (haversine distance in feet)
  v_distance_ft := c_earth_radius_ft * 2 * asin(sqrt(
    power(sin(radians(p_latitude - v_shop.latitude) / 2), 2)
    + cos(radians(v_shop.latitude)) * cos(radians(p_latitude))
      * power(sin(radians(p_longitude - v_shop.longitude) / 2), 2)
  ));

  if v_distance_ft > c_max_distance_ft then
    raise exception 'Too far from shop (% ft away)', round(v_distance_ft);
  end if;

  -- find the brand's active quest, if any.
  -- one_quest_per_brand_at_a_time guarantees at most one row.
  select * into v_quest
  from public.quests q
  where q.brand_id = v_shop.brand_id
    and q.created_at <= now()
    and q.expires_at > now();

  -- try to complete the quest. if the user already completed it,
  -- the unique index rejects the insert and we log a repeat check-in instead.
  -- this also covers two requests arriving at the same time.
  if found then
    begin
      insert into public.check_ins
        (user_id, shop_id, quest_id, pts_awarded, latitude, longitude)
      values
        (v_user_id, p_shop_id, v_quest.id, v_quest.value, p_latitude, p_longitude)
      returning * into v_check_in; -- valid, end early

      return v_check_in;
    exception when unique_violation then
      null; -- already completed, fall through
    end;
  end if;

  -- repeat check-in, or no active quest: logged with no points
  insert into public.check_ins
    (user_id, shop_id, quest_id, pts_awarded, latitude, longitude)
  values
    (v_user_id, p_shop_id, null, 0, p_latitude, p_longitude)
  returning * into v_check_in;

  return v_check_in;
end;
$$;

-- only signed-in users can call this
revoke execute on function public.check_in(bigint, double precision, double precision) from public, anon;
grant execute on function public.check_in(bigint, double precision, double precision) to authenticated;
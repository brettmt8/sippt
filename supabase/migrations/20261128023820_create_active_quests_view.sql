create or replace view public.active_quests
with (security_invoker = true)
as
select
  id,
  brand_id,
  value,
  expires_at
from public.quests
where expires_at > now();
-- Prevent overlapping quests for the same brand.
-- Expired quests are kept for auditing and don't block new ones,
-- because their time ranges no longer overlap.

create extension if not exists btree_gist;

alter table public.quests
  add constraint one_quest_per_brand_at_a_time
  exclude using gist (
    brand_id with =,
    tstzrange(created_at, expires_at) with &&
  );
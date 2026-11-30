-- 10-recipe-videos.sql
-- 作用：给每杯酒增加「大家推荐的教学视频」列表。
--       老的单个 video / video_name 字段保留不动，前端会自动把它当成第一条显示。
--
-- 在「云开发控制台 → SQL 型数据库 → SQL 编辑器」里执行，可重复执行。

alter table recipes
  add column if not exists videos jsonb not null default '[]'::jsonb;

-- 看一眼结果
select id, name, jsonb_array_length(videos) as 视频数
from recipes
order by created_at desc
limit 5;

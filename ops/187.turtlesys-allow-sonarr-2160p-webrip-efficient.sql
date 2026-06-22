-- TurtleSys local policy override.
-- Dark S01 and similar DV/HDR WEBRip-2160p files are acceptable for the
-- Sonarr 2160p Efficient profile. Keep the profile UHD-only, but include
-- WEBRip-2160p in the enabled UHD equivalence group.

DELETE FROM quality_profile_qualities
WHERE quality_profile_name = '2160p Efficient'
  AND quality_group_name IS NULL
  AND quality_name = 'WEBRip-2160p';

INSERT INTO quality_group_members (
  quality_profile_name,
  quality_group_name,
  quality_name,
  position
)
SELECT '2160p Efficient', '2160p Efficient', 'WEBRip-2160p', 2
WHERE NOT EXISTS (
  SELECT 1
  FROM quality_group_members
  WHERE quality_profile_name = '2160p Efficient'
    AND quality_group_name = '2160p Efficient'
    AND quality_name = 'WEBRip-2160p'
);

UPDATE quality_group_members
SET position = CASE quality_name
  WHEN 'WEBDL-2160p' THEN 0
  WHEN 'Bluray-2160p' THEN 1
  WHEN 'WEBRip-2160p' THEN 2
  ELSE position
END
WHERE quality_profile_name = '2160p Efficient'
  AND quality_group_name = '2160p Efficient'
  AND quality_name IN ('WEBDL-2160p', 'Bluray-2160p', 'WEBRip-2160p');

UPDATE quality_profile_qualities
SET enabled = 1,
    position = 1001,
    upgrade_until = 1
WHERE quality_profile_name = '2160p Efficient'
  AND quality_group_name = '2160p Efficient'
  AND quality_name IS NULL;

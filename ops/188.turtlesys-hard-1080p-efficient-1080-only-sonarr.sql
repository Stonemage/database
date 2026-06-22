-- TurtleSys local policy override.
-- The Sonarr 1080p Efficient profile is an HD uplift lane. Do not allow
-- SD/DVD/480p/576p/720p releases as fallback downloads for managed series.

DELETE FROM quality_group_members
WHERE quality_profile_name = '1080p Efficient'
  AND quality_group_name = '1080p Efficient'
  AND quality_name NOT IN ('HDTV-1080p', 'WEBRip-1080p', 'WEBDL-1080p', 'Bluray-1080p');

INSERT INTO quality_profile_qualities (
  quality_profile_name,
  quality_name,
  quality_group_name,
  position,
  enabled,
  upgrade_until
)
SELECT '1080p Efficient', q.quality_name, NULL, q.position, 0, 0
FROM (
  SELECT 'SDTV' AS quality_name, 100 AS position UNION ALL
  SELECT 'DVD', 101 UNION ALL
  SELECT 'WEBDL-480p', 102 UNION ALL
  SELECT 'WEBRip-480p', 103 UNION ALL
  SELECT 'Bluray-480p', 104 UNION ALL
  SELECT 'Bluray-576p', 105 UNION ALL
  SELECT 'HDTV-720p', 106 UNION ALL
  SELECT 'WEBRip-720p', 107 UNION ALL
  SELECT 'WEBDL-720p', 108 UNION ALL
  SELECT 'Bluray-720p', 109
) q
WHERE NOT EXISTS (
  SELECT 1
  FROM quality_profile_qualities existing
  WHERE existing.quality_profile_name = '1080p Efficient'
    AND existing.quality_name = q.quality_name
    AND existing.quality_group_name IS NULL
);

UPDATE quality_profile_qualities
SET enabled = 0,
    position = CASE quality_name
      WHEN 'SDTV' THEN 100
      WHEN 'DVD' THEN 101
      WHEN 'WEBDL-480p' THEN 102
      WHEN 'WEBRip-480p' THEN 103
      WHEN 'Bluray-480p' THEN 104
      WHEN 'Bluray-576p' THEN 105
      WHEN 'HDTV-720p' THEN 106
      WHEN 'WEBRip-720p' THEN 107
      WHEN 'WEBDL-720p' THEN 108
      WHEN 'Bluray-720p' THEN 109
      ELSE position
    END
WHERE quality_profile_name = '1080p Efficient'
  AND quality_group_name IS NULL
  AND quality_name IN (
    'SDTV',
    'DVD',
    'WEBDL-480p',
    'WEBRip-480p',
    'Bluray-480p',
    'Bluray-576p',
    'HDTV-720p',
    'WEBRip-720p',
    'WEBDL-720p',
    'Bluray-720p'
  );

UPDATE quality_group_members
SET position = CASE quality_name
  WHEN 'HDTV-1080p' THEN 0
  WHEN 'WEBRip-1080p' THEN 1
  WHEN 'WEBDL-1080p' THEN 2
  WHEN 'Bluray-1080p' THEN 3
  ELSE position
END
WHERE quality_profile_name = '1080p Efficient'
  AND quality_group_name = '1080p Efficient'
  AND quality_name IN ('HDTV-1080p', 'WEBRip-1080p', 'WEBDL-1080p', 'Bluray-1080p');

UPDATE quality_profile_qualities
SET enabled = 1,
    position = 1001,
    upgrade_until = 1
WHERE quality_profile_name = '1080p Efficient'
  AND quality_group_name = '1080p Efficient'
  AND quality_name IS NULL;

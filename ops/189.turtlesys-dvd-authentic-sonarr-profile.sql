-- TurtleSys local policy override.
-- Profile for series where the authentic best source is 480p-era media and
-- higher resolution releases are likely AI/synthetic upscales. This profile
-- allows SDTV, 480p WEB/WEBRip/Bluray, 576p Bluray, and DVD, prefers DVD Remux/DVD, and
-- keeps AI/upscale and other hard-block formats rejected.

INSERT INTO quality_profiles (
  name,
  description,
  upgrades_allowed,
  minimum_custom_format_score,
  upgrade_until_score,
  upgrade_score_increment
)
SELECT 'TurtleSys DVD Authentic',
       'TurtleSys exception profile for 480p/576p-era / legacy series. Allows authentic SDTV, 480p WEB/WEBRip/Bluray, 576p Bluray, and DVD releases, prefers DVD Remux/DVD, and hard-blocks AI/upscale and common bad formats.',
       1,
       0,
       1000,
       1
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profiles WHERE name = 'TurtleSys DVD Authentic'
);

UPDATE quality_profiles
SET description = 'TurtleSys exception profile for 480p/576p-era / legacy series. Allows authentic SDTV, 480p WEB/WEBRip/Bluray, 576p Bluray, and DVD releases, prefers DVD Remux/DVD, and hard-blocks AI/upscale and common bad formats.',
    upgrades_allowed = 1,
    minimum_custom_format_score = 0,
    upgrade_until_score = 1000,
    upgrade_score_increment = 1
WHERE name = 'TurtleSys DVD Authentic';

INSERT INTO quality_profile_languages (quality_profile_name, language_name, type)
SELECT 'TurtleSys DVD Authentic', 'Any', 'simple'
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_languages
  WHERE quality_profile_name = 'TurtleSys DVD Authentic'
);

INSERT INTO quality_profile_qualities (
  quality_profile_name,
  quality_name,
  quality_group_name,
  position,
  enabled,
  upgrade_until
)
SELECT 'TurtleSys DVD Authentic', q.name, NULL,
       CASE q.name
         WHEN 'Unknown' THEN 0
         WHEN 'SDTV' THEN 100
         WHEN 'WEBDL-480p' THEN 101
         WHEN 'WEBRip-480p' THEN 102
         WHEN 'Bluray-480p' THEN 103
         WHEN 'Bluray-576p' THEN 104
         WHEN 'HDTV-720p' THEN 105
         WHEN 'WEBRip-720p' THEN 106
         WHEN 'WEBDL-720p' THEN 107
         WHEN 'Bluray-720p' THEN 108
         WHEN 'HDTV-1080p' THEN 109
         WHEN 'WEBRip-1080p' THEN 110
         WHEN 'WEBDL-1080p' THEN 111
         WHEN 'Bluray-1080p' THEN 112
         WHEN 'Bluray-1080p Remux' THEN 113
         WHEN 'HDTV-2160p' THEN 114
         WHEN 'WEBRip-2160p' THEN 115
         WHEN 'WEBDL-2160p' THEN 116
         WHEN 'Bluray-2160p' THEN 117
         WHEN 'Bluray-2160p Remux' THEN 118
         WHEN 'Raw-HD' THEN 119
         WHEN 'DVD' THEN 1001
         ELSE 500
       END,
       CASE WHEN q.name IN ('SDTV', 'WEBDL-480p', 'WEBRip-480p', 'Bluray-480p', 'Bluray-576p', 'DVD') THEN 1 ELSE 0 END,
       CASE WHEN q.name = 'DVD' THEN 1 ELSE 0 END
FROM qualities q
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities existing
  WHERE existing.quality_profile_name = 'TurtleSys DVD Authentic'
    AND existing.quality_name = q.name
    AND existing.quality_group_name IS NULL
);

UPDATE quality_profile_qualities
SET enabled = CASE WHEN quality_name IN ('SDTV', 'WEBDL-480p', 'WEBRip-480p', 'Bluray-480p', 'Bluray-576p', 'DVD') THEN 1 ELSE 0 END,
    upgrade_until = CASE WHEN quality_name = 'DVD' THEN 1 ELSE 0 END,
    position = CASE quality_name
      WHEN 'Unknown' THEN 0
      WHEN 'SDTV' THEN 100
      WHEN 'WEBDL-480p' THEN 101
      WHEN 'WEBRip-480p' THEN 102
      WHEN 'Bluray-480p' THEN 103
      WHEN 'Bluray-576p' THEN 104
      WHEN 'HDTV-720p' THEN 105
      WHEN 'WEBRip-720p' THEN 106
      WHEN 'WEBDL-720p' THEN 107
      WHEN 'Bluray-720p' THEN 108
      WHEN 'HDTV-1080p' THEN 109
      WHEN 'WEBRip-1080p' THEN 110
      WHEN 'WEBDL-1080p' THEN 111
      WHEN 'Bluray-1080p' THEN 112
      WHEN 'Bluray-1080p Remux' THEN 113
      WHEN 'HDTV-2160p' THEN 114
      WHEN 'WEBRip-2160p' THEN 115
      WHEN 'WEBDL-2160p' THEN 116
      WHEN 'Bluray-2160p' THEN 117
      WHEN 'Bluray-2160p Remux' THEN 118
      WHEN 'Raw-HD' THEN 119
      WHEN 'DVD' THEN 1001
      ELSE position
    END
WHERE quality_profile_name = 'TurtleSys DVD Authentic'
  AND quality_group_name IS NULL;

DELETE FROM quality_group_members WHERE quality_profile_name = 'TurtleSys DVD Authentic';
DELETE FROM quality_groups WHERE quality_profile_name = 'TurtleSys DVD Authentic';

-- TurtleSys DVD Authentic-specific blockers. These intentionally live as
-- separate local custom formats instead of broadening shared definitions for
-- every Sonarr profile. UpRez remains hard-blocked; Extras are defined for
-- visibility but are not scored as a rejection because extras bundled with
-- a real release can be desirable.
INSERT INTO regular_expressions (name, pattern, description)
SELECT 'TurtleSys DVD UpRez', '\b(?:up[ ._-]?(?:rez|res|rezzed|rezed)|uprez|upres|up[- ._]?convert(?:ed)?|up[- ._]?remaster(?:ed)?)\b', 'Blocks DVD-era up-res/up-rez/upconverted synthetic releases for TurtleSys DVD Authentic.'
WHERE NOT EXISTS (SELECT 1 FROM regular_expressions WHERE name = 'TurtleSys DVD UpRez');

UPDATE regular_expressions
SET pattern = '\b(?:up[ ._-]?(?:rez|res|rezzed|rezed)|uprez|upres|up[- ._]?convert(?:ed)?|up[- ._]?remaster(?:ed)?)\b',
    description = 'Blocks DVD-era up-res/up-rez/upconverted synthetic releases for TurtleSys DVD Authentic.'
WHERE name = 'TurtleSys DVD UpRez';

INSERT INTO custom_formats (name, description, include_in_rename)
SELECT 'TurtleSys DVD UpRez', 'Blocks uprez/upres/upconverted releases in TurtleSys DVD Authentic.', 0
WHERE NOT EXISTS (SELECT 1 FROM custom_formats WHERE name = 'TurtleSys DVD UpRez');

UPDATE custom_formats
SET description = 'Blocks uprez/upres/upconverted releases in TurtleSys DVD Authentic.',
    include_in_rename = 0
WHERE name = 'TurtleSys DVD UpRez';

INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
SELECT 'TurtleSys DVD UpRez', 'TurtleSys DVD UpRez', 'release_title', 'sonarr', 0, 1
WHERE NOT EXISTS (
  SELECT 1 FROM custom_format_conditions
  WHERE custom_format_name = 'TurtleSys DVD UpRez'
    AND name = 'TurtleSys DVD UpRez'
);

INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name)
SELECT 'TurtleSys DVD UpRez', 'TurtleSys DVD UpRez', 'TurtleSys DVD UpRez'
WHERE NOT EXISTS (
  SELECT 1 FROM condition_patterns
  WHERE custom_format_name = 'TurtleSys DVD UpRez'
    AND condition_name = 'TurtleSys DVD UpRez'
);

INSERT INTO regular_expressions (name, pattern, description)
SELECT 'TurtleSys DVD Extras', '\b(?:featurettes?|bonus(?:es)?|extras?|special[ ._-]?features?|behind[ ._-]?the[ ._-]?scenes|deleted[ ._-]?scenes|interviews?|trailers?)\b', 'Detects extras/featurettes/bonus material for TurtleSys DVD Authentic without rejecting bundled releases.'
WHERE NOT EXISTS (SELECT 1 FROM regular_expressions WHERE name = 'TurtleSys DVD Extras');

UPDATE regular_expressions
SET pattern = '\b(?:featurettes?|bonus(?:es)?|extras?|special[ ._-]?features?|behind[ ._-]?the[ ._-]?scenes|deleted[ ._-]?scenes|interviews?|trailers?)\b',
    description = 'Detects extras/featurettes/bonus material for TurtleSys DVD Authentic without rejecting bundled releases.'
WHERE name = 'TurtleSys DVD Extras';

INSERT INTO custom_formats (name, description, include_in_rename)
SELECT 'TurtleSys DVD Extras', 'Detects extras/featurettes/bonus material in TurtleSys DVD Authentic without rejecting bundled releases.', 0
WHERE NOT EXISTS (SELECT 1 FROM custom_formats WHERE name = 'TurtleSys DVD Extras');

UPDATE custom_formats
SET description = 'Detects extras/featurettes/bonus material in TurtleSys DVD Authentic without rejecting bundled releases.',
    include_in_rename = 0
WHERE name = 'TurtleSys DVD Extras';

INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
SELECT 'TurtleSys DVD Extras', 'TurtleSys DVD Extras', 'release_title', 'sonarr', 0, 1
WHERE NOT EXISTS (
  SELECT 1 FROM custom_format_conditions
  WHERE custom_format_name = 'TurtleSys DVD Extras'
    AND name = 'TurtleSys DVD Extras'
);

INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name)
SELECT 'TurtleSys DVD Extras', 'TurtleSys DVD Extras', 'TurtleSys DVD Extras'
WHERE NOT EXISTS (
  SELECT 1 FROM condition_patterns
  WHERE custom_format_name = 'TurtleSys DVD Extras'
    AND condition_name = 'TurtleSys DVD Extras'
);

DELETE FROM quality_profile_custom_formats WHERE quality_profile_name = 'TurtleSys DVD Authentic';

INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'TurtleSys DVD Authentic', v.name, 'sonarr', v.score
FROM (
  SELECT 'DVD Remux' AS name, 1000 AS score UNION ALL
  SELECT 'DVD', 500 UNION ALL
  SELECT 'Dolby Digital', 50 UNION ALL
  SELECT 'AAC', 10 UNION ALL
  SELECT 'Repack1', 6 UNION ALL
  SELECT 'Repack2', 7 UNION ALL
  SELECT 'Repack3', 8 UNION ALL
  SELECT 'Upscale', -999999 UNION ALL
  SELECT 'AV1', -999999 UNION ALL
  SELECT 'Audio Description', -999999 UNION ALL
  SELECT 'Banned Dual Audio Groups', -999999 UNION ALL
  SELECT 'Banned Groups (Efficient)', -999999 UNION ALL
  SELECT 'Banned Language Groups', -999999 UNION ALL
  SELECT 'Full Disc', -999999 UNION ALL
  SELECT 'German DL', -999999 UNION ALL
  SELECT 'Not Original or English', -999999 UNION ALL
  SELECT 'VP9', -999999 UNION ALL
  SELECT 'VVC', -999999 UNION ALL
  SELECT 'TurtleSys DVD UpRez', -999999
) v
WHERE EXISTS (SELECT 1 FROM custom_formats cf WHERE cf.name = v.name);

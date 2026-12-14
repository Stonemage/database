-- TurtleSys local policy override.
-- Sports/event releases often do not match normal scripted-TV TRaSH/Dictionarry
-- release-group tiers. Clone 1080p Efficient, keep its 1080p-only quality
-- ladder, and add a high-scoring sports/event custom format so legitimate
-- WWE/AEW/UFC/NXT/SmackDown/RAW-style event releases clear the profile minimum.

INSERT INTO quality_profiles (
  name,
  description,
  upgrades_allowed,
  minimum_custom_format_score,
  upgrade_until_score,
  upgrade_score_increment
)
SELECT 'TurtleSys Sports/Event 1080p',
       'TurtleSys exception profile for sports/event TV releases. Based on 1080p Efficient but accepts legitimate event naming that does not hit normal release-group tiers.',
       upgrades_allowed,
       minimum_custom_format_score,
       upgrade_until_score,
       upgrade_score_increment
FROM quality_profiles
WHERE name = '1080p Efficient'
  AND NOT EXISTS (
    SELECT 1 FROM quality_profiles WHERE name = 'TurtleSys Sports/Event 1080p'
  );

UPDATE quality_profiles
SET description = 'TurtleSys exception profile for sports/event TV releases. Based on 1080p Efficient but accepts legitimate event naming that does not hit normal release-group tiers.',
    upgrades_allowed = (SELECT upgrades_allowed FROM quality_profiles WHERE name = '1080p Efficient'),
    minimum_custom_format_score = (SELECT minimum_custom_format_score FROM quality_profiles WHERE name = '1080p Efficient'),
    upgrade_until_score = (SELECT upgrade_until_score FROM quality_profiles WHERE name = '1080p Efficient'),
    upgrade_score_increment = (SELECT upgrade_score_increment FROM quality_profiles WHERE name = '1080p Efficient')
WHERE name = 'TurtleSys Sports/Event 1080p';

DELETE FROM quality_profile_languages
WHERE quality_profile_name = 'TurtleSys Sports/Event 1080p';

INSERT INTO quality_profile_languages (quality_profile_name, language_name, type)
SELECT 'TurtleSys Sports/Event 1080p', language_name, type
FROM quality_profile_languages
WHERE quality_profile_name = '1080p Efficient';

DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'TurtleSys Sports/Event 1080p';

DELETE FROM quality_group_members
WHERE quality_profile_name = 'TurtleSys Sports/Event 1080p';

DELETE FROM quality_groups
WHERE quality_profile_name = 'TurtleSys Sports/Event 1080p';

INSERT INTO quality_groups (quality_profile_name, name)
SELECT 'TurtleSys Sports/Event 1080p',
       CASE
         WHEN name = '1080p Efficient' THEN 'TurtleSys Sports/Event 1080p'
         ELSE name
       END
FROM quality_groups
WHERE quality_profile_name = '1080p Efficient';

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'TurtleSys Sports/Event 1080p',
       CASE
         WHEN quality_group_name = '1080p Efficient' THEN 'TurtleSys Sports/Event 1080p'
         ELSE quality_group_name
       END,
       quality_name,
       position
FROM quality_group_members
WHERE quality_profile_name = '1080p Efficient';

INSERT INTO quality_profile_qualities (
  quality_profile_name,
  quality_name,
  quality_group_name,
  position,
  enabled,
  upgrade_until
)
SELECT 'TurtleSys Sports/Event 1080p',
       quality_name,
       CASE
         WHEN quality_group_name = '1080p Efficient' THEN 'TurtleSys Sports/Event 1080p'
         ELSE quality_group_name
       END,
       position,
       enabled,
       upgrade_until
FROM quality_profile_qualities
WHERE quality_profile_name = '1080p Efficient';

INSERT INTO regular_expressions (name, pattern, description)
SELECT 'TurtleSys Sports/Event Release',
       '\b(?:WWE|AEW|UFC|NXT|Smack(?:Down|down)|RAW|WrestleMania|SummerSlam|Royal[ ._-]?Rumble|Survivor[ ._-]?Series|SC[ ._-]?SDH|60[ ._-]?FPS|60FPS|Fight[ ._-]?Night)\b',
       'Matches legitimate sports/event release naming that may not hit normal scripted-TV release-group tiers.'
WHERE NOT EXISTS (
  SELECT 1 FROM regular_expressions WHERE name = 'TurtleSys Sports/Event Release'
);

UPDATE regular_expressions
SET pattern = '\b(?:WWE|AEW|UFC|NXT|Smack(?:Down|down)|RAW|WrestleMania|SummerSlam|Royal[ ._-]?Rumble|Survivor[ ._-]?Series|SC[ ._-]?SDH|60[ ._-]?FPS|60FPS|Fight[ ._-]?Night)\b',
    description = 'Matches legitimate sports/event release naming that may not hit normal scripted-TV release-group tiers.'
WHERE name = 'TurtleSys Sports/Event Release';

INSERT INTO custom_formats (name, description, include_in_rename)
SELECT 'TurtleSys Sports/Event Release',
       'Scores legitimate sports/event TV release naming for TurtleSys Sports/Event 1080p.',
       0
WHERE NOT EXISTS (
  SELECT 1 FROM custom_formats WHERE name = 'TurtleSys Sports/Event Release'
);

UPDATE custom_formats
SET description = 'Scores legitimate sports/event TV release naming for TurtleSys Sports/Event 1080p.',
    include_in_rename = 0
WHERE name = 'TurtleSys Sports/Event Release';

INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
SELECT 'TurtleSys Sports/Event Release',
       'TurtleSys Sports/Event Release',
       'release_title',
       'sonarr',
       0,
       1
WHERE NOT EXISTS (
  SELECT 1 FROM custom_format_conditions
  WHERE custom_format_name = 'TurtleSys Sports/Event Release'
    AND name = 'TurtleSys Sports/Event Release'
);

INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name)
SELECT 'TurtleSys Sports/Event Release',
       'TurtleSys Sports/Event Release',
       'TurtleSys Sports/Event Release'
WHERE NOT EXISTS (
  SELECT 1 FROM condition_patterns
  WHERE custom_format_name = 'TurtleSys Sports/Event Release'
    AND condition_name = 'TurtleSys Sports/Event Release'
);

DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'TurtleSys Sports/Event 1080p';

INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'TurtleSys Sports/Event 1080p',
       custom_format_name,
       arr_type,
       score
FROM quality_profile_custom_formats
WHERE quality_profile_name = '1080p Efficient';

INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'TurtleSys Sports/Event 1080p',
       'TurtleSys Sports/Event Release',
       'sonarr',
       250000
WHERE EXISTS (
  SELECT 1 FROM custom_formats WHERE name = 'TurtleSys Sports/Event Release'
)
  AND NOT EXISTS (
    SELECT 1 FROM quality_profile_custom_formats
    WHERE quality_profile_name = 'TurtleSys Sports/Event 1080p'
      AND custom_format_name = 'TurtleSys Sports/Event Release'
      AND arr_type = 'sonarr'
  );

UPDATE quality_profile_custom_formats
SET score = 250000
WHERE quality_profile_name = 'TurtleSys Sports/Event 1080p'
  AND custom_format_name = 'TurtleSys Sports/Event Release'
  AND arr_type = 'sonarr';

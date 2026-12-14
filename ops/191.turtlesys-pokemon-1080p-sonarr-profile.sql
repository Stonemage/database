-- TurtleSys local policy override.
-- Current Japanese Pokemon releases use restarted bare episode numbers and
-- often miss the normal Dictionarry release-group tiers. Clone 1080p
-- Efficient and score only exact CRC-tagged Some-Stuffs Pocket Monsters
-- single-episode releases highly enough to clear its minimum score.

INSERT INTO quality_profiles (
  name,
  description,
  upgrades_allowed,
  minimum_custom_format_score,
  upgrade_until_score,
  upgrade_score_increment
)
SELECT 'TurtleSys Pokemon 1080p',
       'TurtleSys exception profile for current Japanese Pokemon episodes. Based on 1080p Efficient and accepts exact CRC-tagged Some-Stuffs Pocket Monsters single-episode releases without weakening global policy.',
       upgrades_allowed,
       minimum_custom_format_score,
       upgrade_until_score,
       upgrade_score_increment
FROM quality_profiles
WHERE name = '1080p Efficient'
  AND NOT EXISTS (
    SELECT 1 FROM quality_profiles WHERE name = 'TurtleSys Pokemon 1080p'
  );

UPDATE quality_profiles
SET description = 'TurtleSys exception profile for current Japanese Pokemon episodes. Based on 1080p Efficient and accepts exact CRC-tagged Some-Stuffs Pocket Monsters single-episode releases without weakening global policy.',
    upgrades_allowed = (SELECT upgrades_allowed FROM quality_profiles WHERE name = '1080p Efficient'),
    minimum_custom_format_score = (SELECT minimum_custom_format_score FROM quality_profiles WHERE name = '1080p Efficient'),
    upgrade_until_score = (SELECT upgrade_until_score FROM quality_profiles WHERE name = '1080p Efficient'),
    upgrade_score_increment = (SELECT upgrade_score_increment FROM quality_profiles WHERE name = '1080p Efficient')
WHERE name = 'TurtleSys Pokemon 1080p';

DELETE FROM quality_profile_languages
WHERE quality_profile_name = 'TurtleSys Pokemon 1080p';

INSERT INTO quality_profile_languages (quality_profile_name, language_name, type)
SELECT 'TurtleSys Pokemon 1080p', language_name, type
FROM quality_profile_languages
WHERE quality_profile_name = '1080p Efficient';

DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'TurtleSys Pokemon 1080p';

DELETE FROM quality_group_members
WHERE quality_profile_name = 'TurtleSys Pokemon 1080p';

DELETE FROM quality_groups
WHERE quality_profile_name = 'TurtleSys Pokemon 1080p';

INSERT INTO quality_groups (quality_profile_name, name)
SELECT 'TurtleSys Pokemon 1080p',
       CASE
         WHEN name = '1080p Efficient' THEN 'TurtleSys Pokemon 1080p'
         ELSE name
       END
FROM quality_groups
WHERE quality_profile_name = '1080p Efficient';

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'TurtleSys Pokemon 1080p',
       CASE
         WHEN quality_group_name = '1080p Efficient' THEN 'TurtleSys Pokemon 1080p'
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
SELECT 'TurtleSys Pokemon 1080p',
       quality_name,
       CASE
         WHEN quality_group_name = '1080p Efficient' THEN 'TurtleSys Pokemon 1080p'
         ELSE quality_group_name
       END,
       position,
       enabled,
       upgrade_until
FROM quality_profile_qualities
WHERE quality_profile_name = '1080p Efficient';

INSERT INTO regular_expressions (name, pattern, description)
SELECT 'TurtleSys Pokemon Some-Stuffs',
       '^\[Some-Stuffs\][ ._-]+Pocket[ ._-]+Monsters[ ._-]+\(2023\)[ ._-]+[0-9]{1,4}[ ._-]+\(1080p(?:[ ._-]+(?:HEVC|AVC|H[ ._-]?26[45]|x26[45]))?(?:[ ._-]+10[ ._-]?bit)?\)(?:[ ._-]+v[0-9]+)?[ ._-]+\[[A-Fa-f0-9]{8}\]$',
       'Matches exact CRC-tagged Some-Stuffs Pocket Monsters (2023) single-episode releases.'
WHERE NOT EXISTS (
  SELECT 1 FROM regular_expressions WHERE name = 'TurtleSys Pokemon Some-Stuffs'
);

UPDATE regular_expressions
SET pattern = '^\[Some-Stuffs\][ ._-]+Pocket[ ._-]+Monsters[ ._-]+\(2023\)[ ._-]+[0-9]{1,4}[ ._-]+\(1080p(?:[ ._-]+(?:HEVC|AVC|H[ ._-]?26[45]|x26[45]))?(?:[ ._-]+10[ ._-]?bit)?\)(?:[ ._-]+v[0-9]+)?[ ._-]+\[[A-Fa-f0-9]{8}\]$',
    description = 'Matches exact CRC-tagged Some-Stuffs Pocket Monsters (2023) single-episode releases.'
WHERE name = 'TurtleSys Pokemon Some-Stuffs';

INSERT INTO custom_formats (name, description, include_in_rename)
SELECT 'TurtleSys Pokemon Some-Stuffs',
       'Scores exact CRC-tagged Some-Stuffs Pocket Monsters releases for TurtleSys Pokemon 1080p.',
       0
WHERE NOT EXISTS (
  SELECT 1 FROM custom_formats WHERE name = 'TurtleSys Pokemon Some-Stuffs'
);

UPDATE custom_formats
SET description = 'Scores exact CRC-tagged Some-Stuffs Pocket Monsters releases for TurtleSys Pokemon 1080p.',
    include_in_rename = 0
WHERE name = 'TurtleSys Pokemon Some-Stuffs';

INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
SELECT 'TurtleSys Pokemon Some-Stuffs',
       'TurtleSys Pokemon Some-Stuffs',
       'release_title',
       'sonarr',
       0,
       1
WHERE NOT EXISTS (
  SELECT 1 FROM custom_format_conditions
  WHERE custom_format_name = 'TurtleSys Pokemon Some-Stuffs'
    AND name = 'TurtleSys Pokemon Some-Stuffs'
);

INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name)
SELECT 'TurtleSys Pokemon Some-Stuffs',
       'TurtleSys Pokemon Some-Stuffs',
       'TurtleSys Pokemon Some-Stuffs'
WHERE NOT EXISTS (
  SELECT 1 FROM condition_patterns
  WHERE custom_format_name = 'TurtleSys Pokemon Some-Stuffs'
    AND condition_name = 'TurtleSys Pokemon Some-Stuffs'
);

DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'TurtleSys Pokemon 1080p';

INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'TurtleSys Pokemon 1080p',
       custom_format_name,
       arr_type,
       score
FROM quality_profile_custom_formats
WHERE quality_profile_name = '1080p Efficient';

INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'TurtleSys Pokemon 1080p',
       'TurtleSys Pokemon Some-Stuffs',
       'sonarr',
       250000
WHERE EXISTS (
  SELECT 1 FROM custom_formats WHERE name = 'TurtleSys Pokemon Some-Stuffs'
)
  AND NOT EXISTS (
    SELECT 1 FROM quality_profile_custom_formats
    WHERE quality_profile_name = 'TurtleSys Pokemon 1080p'
      AND custom_format_name = 'TurtleSys Pokemon Some-Stuffs'
      AND arr_type = 'sonarr'
  );

UPDATE quality_profile_custom_formats
SET score = 250000
WHERE quality_profile_name = 'TurtleSys Pokemon 1080p'
  AND custom_format_name = 'TurtleSys Pokemon Some-Stuffs'
  AND arr_type = 'sonarr';

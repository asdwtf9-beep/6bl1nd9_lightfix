Config = {}

-- 'vehicles' = only vehicle light dots are hidden (street lamps keep theirs)
-- 'all'      = every light dot in the game is hidden (vehicles, street lamps, traffic lights)
-- 'off'      = original look
Config.Mode = 'all'

-- Test command: /lighttest 0 (off), /lighttest 1 (vehicles), /lighttest 2 (all)
-- Only affects the player who types it, until they rejoin. Set to true to enable.
Config.TestCommand = false

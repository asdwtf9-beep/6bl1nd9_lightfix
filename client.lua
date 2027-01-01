-- Overrides values from the game's visualsettings.dat. An override lasts until it is changed back, so no loop is needed.
local MODES = {
    off = {},
    vehicles = {
        { 'car.coronas.CutoffStart', 0.0 },
        { 'car.coronas.CutoffEnd', 0.01 },
    },
    all = {
        { 'misc.coronas.sizeScaleGlobal', 0.0 },
        { 'misc.coronas.intensityScaleGlobal', 0.0 },
    },
}
-- Vanilla b3258 values, used if reading the current ones fails
local DEFAULTS = {
    ['car.coronas.CutoffStart'] = 290.0,
    ['car.coronas.CutoffEnd'] = 300.0,
    ['misc.coronas.sizeScaleGlobal'] = 0.75,
    ['misc.coronas.intensityScaleGlobal'] = 0.5,
}

local original, overridden = {}, {}

local function applyMode(mode)
    local wanted = {}
    for _, entry in ipairs(MODES[mode]) do wanted[entry[1]] = entry[2] end
    for name in pairs(overridden) do
        if wanted[name] == nil then
            SetVisualSettingFloat(name, original[name])
            overridden[name] = nil
        end
    end
    for name, value in pairs(wanted) do
        if original[name] == nil then
            local ok, current = pcall(GetVisualSettingFloat, name)
            original[name] = (ok and type(current) == 'number') and current + 0.0 or DEFAULTS[name]
        end
        SetVisualSettingFloat(name, value)
        overridden[name] = true
    end
end

CreateThread(function()
    while not NetworkIsSessionStarted() do Wait(500) end
    local mode = Config.Mode
    if not MODES[mode] then
        print(('[6bl1nd9_lightfix] Unknown Config.Mode: %s, keeping the original lights.'):format(tostring(mode)))
        mode = 'off'
    end
    applyMode(mode)
end)

AddEventHandler('onClientResourceStop', function(resource)
    if resource == GetCurrentResourceName() then applyMode('off') end
end)

if Config.TestCommand then
    local function notify(text)
        BeginTextCommandThefeedPost('STRING')
        AddTextComponentSubstringPlayerName(text)
        EndTextCommandThefeedPostTicker(false, false)
    end
    local BY_NUMBER = { ['0'] = 'off', ['1'] = 'vehicles', ['2'] = 'all' }
    RegisterCommand('lighttest', function(_, args)
        local mode = BY_NUMBER[args[1] or '']
        if not mode then return notify('Usage: /lighttest 0, 1 or 2') end
        applyMode(mode)
        notify(('Light test: %s'):format(mode))
    end, false)
end

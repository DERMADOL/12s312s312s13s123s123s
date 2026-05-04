--[[
    Luxury Loader — подкачивает основной скрипт с GitHub
    и запускает его в Roblox executor
]]

local GITHUB_RAW_URL = "https://raw.githubusercontent.com/ТВОЙ_ЮЗЕР/ТВОЙ_РЕПО/main/Luxury.lua"

-- Функция для HTTP-запроса (работает в большинстве executor'ов)
local function httpGet(url)
    -- Способ 1: syn.request (Synapse X и производные)
    if syn and syn.request then
        local response = syn.request({
            Url = url,
            Method = "GET",
        })
        if response.StatusCode == 200 then
            return response.Body
        end
    end

    -- Способ 2: http_request (KRNL, Fluxus и др.)
    if http_request then
        local response = http_request({
            Url = url,
            Method = "GET",
        })
        if response.StatusCode == 200 then
            return response.Body
        end
    end

    -- Способ 3: httpget (Script-Ware и др.)
    if httpget then
        return httpget(url)
    end

    -- Способ 4: game:HttpGet (универсальный, может быть ограничен)
    local success, result = pcall(function()
        return game:HttpGet(url)
    end)
    if success then
        return result
    end

    return nil
end

-- Основная логика
local function loadScript()
    local code = httpGet(GITHUB_RAW_URL)

    if not code or code == "" then
        warn("[Luxury] Failed to fetch script from GitHub")
        return
    end

    -- Выполняем загруженный код
    local func, err = loadstring(code)
    if not func then
        warn("[Luxury] Failed to parse script: " .. tostring(err))
        return
    end

    func()
end

loadScript()

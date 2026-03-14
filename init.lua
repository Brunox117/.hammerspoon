-- HOTKEYS para abrir o hacer focus en diferentes apps
local appHotkeys = {
  {key = "1", app = "Cursor"},
  {key = "2", app = "Zen"},
  {key = "3", app = "Ghostty"},
  {key = "4", app = "WhatsApp"}, 
  {key = "q", app = "Google Chrome"},
  {key = "w", app = "WhatsApp"},
  {key = "e", app = "Visual Studio Code"},
  {key = "r", app = "Bruno"},
  {key = "s", app = "Slack"},
}

for _, item in ipairs(appHotkeys) do
  hs.hotkey.bind({"alt"}, item.key, function()
    hs.application.launchOrFocus(item.app)
    -- aqui empieza la nueva funcionalidad
    local app = hs.appfinder.appFromName(item.app)
    local focused = hs.window.focusedWindow()
    if focused and focused:application():name() == item.app then
      local wins = app:allWindows()
      if #wins > 1 then
        local idx = 1
        for i, w in ipairs(wins) do
          if w:id() == focused:id() then idx = i break end
        end
        local nextWin = wins[(idx % #wins) + 1]
        nextWin:focus()
      end
    else
      local wins = app:allWindows()
      if #wins > 0 then wins[1]:focus() end
    end
    -- aqui termina
  end)
end


--LAYOUTS
local function mobileDevLayout()
  hs.application.launchOrFocus("Cursor")
  hs.application.launchOrFocus("Zen")

  hs.timer.doAfter(0.2, function()
    local screen = hs.screen.mainScreen()
    local max = screen:frame()

    local cursor = hs.appfinder.appFromName("Cursor")
    local zen = hs.appfinder.appFromName("Zen")
    if zen then
      local win = zen:mainWindow()
      if win then
        local widthPercent = 0.79 -- Cambia este valor al porcentaje que quieras (por ejemplo, 0.8 para 80%)
        win:setFrame({
          x = max.x + (max.w - max.w * widthPercent),
          y = max.y,
          w = max.w * widthPercent,
          h = max.h
        })
      end
    end
    if cursor then
      local win = cursor:mainWindow()
      if win then
        local widthPercent = 0.79  -- Cambia este valor al porcentaje que quieras (por ejemplo, 0.8 para 80%)
        win:setFrame({
          x = max.x + (max.w - max.w * widthPercent),
          y = max.y,
          w = max.w * widthPercent,
          h = max.h
        })
      end
    end
  end)
end

local function splitLayout()
  hs.application.launchOrFocus("Cursor")
  hs.application.launchOrFocus("Zen")

  hs.timer.doAfter(0.2, function()
    local screen = hs.screen.mainScreen()
    local max = screen:frame()
    local halfWidth = max.w / 2

    local cursor = hs.appfinder.appFromName("Cursor")
    local safari = hs.appfinder.appFromName("Zen")
    
    if cursor then
      local win = cursor:mainWindow()
      if win then
        win:setFrame({
          x = max.x,
          y = max.y,
          w = halfWidth,
          h = max.h
        })
      end
    end
    
    if safari then
      local win = safari:mainWindow()
      if win then
        win:setFrame({
          x = max.x + halfWidth,
          y = max.y,
          w = halfWidth,
          h = max.h
        })
      end
    end
  end)
end

-- Asigna el layout a una hotkey, por ejemplo Alt+0
hs.hotkey.bind({"alt"}, "0", mobileDevLayout)
-- Asigna el split layout a Alt+9
hs.hotkey.bind({"alt"}, "9", splitLayout)

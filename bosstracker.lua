-- BossTracker: lists the Boss Blinds defeated in the current run
-- as a "Bosses" tab on the Run Info screen.
-- Data lives in G.GAME, so it is saved and loaded with the run.

local BossTracker = {}

local PER_ROW = 5

-- Called from end_round() after a Boss Blind is beaten.
function BossTracker.record_defeat()
  local blind = G.GAME.blind and G.GAME.blind.config and G.GAME.blind.config.blind
  if not (blind and blind.key) then return end
  G.GAME.bt_defeated_bosses = G.GAME.bt_defeated_bosses or {}
  table.insert(G.GAME.bt_defeated_bosses, {
    key = blind.key,
    ante = G.GAME.round_resets.ante,
  })
end

local function text(str, scale, colour)
  return {n = G.UIT.T, config = {text = str, scale = scale, colour = colour or G.C.UI.TEXT_LIGHT, shadow = true}}
end

local function blind_sprite(blind)
  local sprite = AnimatedSprite(0, 0, 1.1, 1.1, G.ANIMATION_ATLAS['blind_chips'], blind.pos)
  sprite:define_draw_steps({
    {shader = 'dissolve', shadow_height = 0.05},
    {shader = 'dissolve'},
  })
  sprite.float = true
  sprite.states.hover.can = true
  sprite.states.drag.can = false
  sprite.states.collide.can = true
  sprite.config = {blind = blind, force_focus = true}
  sprite.hover = function()
    if not G.CONTROLLER.dragging.target or G.CONTROLLER.using_touch then
      if not sprite.hovering and sprite.states.visible then
        sprite.hovering = true
        sprite.hover_tilt = 3
        sprite:juice_up(0.05, 0.02)
        play_sound('chips1', math.random() * 0.1 + 0.55, 0.12)
        sprite.config.h_popup = create_UIBox_blind_popup(blind, true)
        sprite.config.h_popup_config = {align = 'cl', offset = {x = -0.1, y = 0}, parent = sprite}
        Node.hover(sprite)
      end
    end
  end
  sprite.stop_hover = function()
    sprite.hovering = false
    Node.stop_hover(sprite)
    sprite.hover_tilt = 0
  end
  return sprite
end

-- Tab contents for the Run Info screen.
function BossTracker.tab()
  local defeated = G.GAME.bt_defeated_bosses or {}

  if #defeated == 0 then
    return {n = G.UIT.ROOT, config = {align = "cm", colour = G.C.CLEAR, padding = 0.2}, nodes = {
      {n = G.UIT.R, config = {align = "cm"}, nodes = {text("No Boss Blinds defeated yet", 0.5)}},
    }}
  end

  local rows = {}
  local row
  for i, entry in ipairs(defeated) do
    local blind = G.P_BLINDS[entry.key]
    if blind then
      if not row or #row.nodes >= PER_ROW then
        row = {n = G.UIT.R, config = {align = "cm", padding = 0.1}, nodes = {}}
        rows[#rows + 1] = row
      end
      row.nodes[#row.nodes + 1] = {n = G.UIT.C, config = {align = "cm", padding = 0.05}, nodes = {
        {n = G.UIT.R, config = {align = "cm"}, nodes = {
          {n = G.UIT.O, config = {object = blind_sprite(blind), focus_with_object = true}},
        }},
        {n = G.UIT.R, config = {align = "cm"}, nodes = {text("Ante " .. tostring(entry.ante), 0.32)}},
      }}
    end
  end

  return {n = G.UIT.ROOT, config = {align = "cm", colour = G.C.CLEAR, padding = 0.1}, nodes = {
    {n = G.UIT.R, config = {align = "cm", padding = 0.1}, nodes = {
      text(#defeated .. " Boss Blind" .. (#defeated == 1 and "" or "s") .. " defeated", 0.5),
    }},
    {n = G.UIT.R, config = {align = "cm", r = 0.1, padding = 0.1, colour = G.C.BLACK, emboss = 0.05}, nodes = {
      {n = G.UIT.C, config = {align = "cm"}, nodes = rows},
    }},
  }}
end

return BossTracker

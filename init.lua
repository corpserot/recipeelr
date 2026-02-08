--[=[
Copyright (C) 2026 corpserot, ACorp.
SPDX-License-Identifier: MIT
]=]

local uinv = unified_inventory
local world_path = core.get_worldpath()

function equal(a, b)
  if type(a) == type(b) and type(a) == 'table' then
    for k, v in pairs(a) do
      if v ~= b[k] then return false end
    end
    for k, v in pairs(b) do
      if v ~= a[k] then return false end
    end
    return true
  end
  return a == b
end

function list_has(ls, v)
  for i = 1, #ls do
    if equal(ls[i], v) then return true end
  end
  return false
end

function set_add(set, v)
  if not list_has(set, v) then
    set[#set + 1] = v
    return true
  end
  return false
end

function flatten(maplist)
  local flat = {}
  for k, v in pairs(maplist) do
    for i = 1, #v do
      flat[#flat + 1] = v[i]
    end
  end
  return flat
end

function is_itemstack(v) return getmetatable(v) == getmetatable(ItemStack()) end

core.register_chatcommand('recipeelr', {
  params = '[pretty]',
  description = 'Peels recipes from the game. Add pretty to make the output human readable.',
  privs = { ['server'] = true },
  func = function(name, param)
    local outputs = uinv.get_registered_outputs() ---@type string[]
    local iomap = {}
    for i = 1, #outputs do
      local output = outputs[i]
      iomap[output] = iomap[output] or {}
      local omap = iomap[output]

      local recipes = uinv.get_recipe_list(output)
      for j = 1, #recipes do
        local recipe = recipes[j]
        for k = 1, #recipe.items do
          local item = recipe.items[k]
          if type(item) == 'string' then
            ---@cast item string
            item = item:match('[^ ]+')
            set_add(omap, { item, recipe.type, output })
          elseif type(item) == 'table' and is_itemstack(item) then
            item = item:get_name()
            set_add(omap, { item, recipe.type, output })
          end
        end
      end
    end

    local file = io.open(world_path .. '/recipeelr.json', 'w')
    local is_pretty = param:lower():trim() == 'pretty'
    local json, errmsg = core.write_json(flatten(iomap, is_pretty))
    if errmsg then error(errmsg) end
    file:write(json)
    file:close()
  end,
})

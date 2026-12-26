-- Recent local videos, one entry per series or directory.
local mp = require "mp"
local input = require "mp.input"
local utils = require "mp.utils"

local video = {}
for ext in ("mkv mp4 mov avi webm m4v ts m2ts mpg mpeg wmv flv rmvb rm vob ogv 3gp mts mxf asf divx f4v"):gmatch("%w+") do
    video[ext] = true
end

local function describe(path)
    local dir, name = utils.split_path(path)
    local stem, ext = name:match("^(.+)%.(%w+)$")
    if not ext or not video[ext:lower()] then return end

    local folder = dir:sub(1, -2)
    local parent, leaf = utils.split_path(folder)
    local title, episode = stem:match("^(.-)[%s._%-]*([Ss]%d+[Ee]%d+)")
    if episode then
        -- Combine season folders only when their parent identifies the series.
        local season = leaf:lower()
        local season_dir = season:match("^season[%s._%-]*%d+$")
            or season:match("^第.+季$") or season:match("s%d+%f[%D]")
        if season_dir and parent ~= "/" and parent ~= "" then
            dir = parent
            if title == "" then title = select(2, utils.split_path(parent:sub(1, -2))) end
        end
        title = title:gsub("[._]+", " ")
        if title == "" then title = leaf end
        return dir .. "\0" .. title:lower(), title .. "  " .. episode:upper()
    end
    return dir, stem
end

local function open_menu()
    local path = mp.command_native({"expand-path", mp.get_property("watch-history-path")})
    local file = io.open(path, "r")
    if not file then
        mp.osd_message("No watch history. Set save-watch-history=yes and play a video.")
        return
    end

    local latest = {}
    local index = 0
    for line in file:lines() do
        local row = utils.parse_json(line)
        if type(row) == "table" and type(row.path) == "string" and row.path:sub(1, 1) == "/" then
            local key, label = describe(row.path)
            if key then
                index = index + 1
                latest[key] = {path = row.path, label = label, index = index}
            end
        end
    end
    file:close()

    local rows, items = {}, {}
    for _, row in pairs(latest) do rows[#rows + 1] = row end
    table.sort(rows, function(a, b) return a.index > b.index end)
    for i, row in ipairs(rows) do items[i] = row.label end
    if #items == 0 then
        mp.osd_message("No local videos in watch history.")
        return
    end
    input.select({
        prompt = "Continue Watching",
        items = items,
        submit = function(i)
            local selected = rows[i].path
            if not utils.file_info(selected) then
                mp.osd_message("File unavailable. Check that the drive is mounted.")
                return
            end
            mp.commandv("loadfile", selected, "replace")
        end,
    })
end

mp.add_key_binding("g-j", "resume", open_menu)

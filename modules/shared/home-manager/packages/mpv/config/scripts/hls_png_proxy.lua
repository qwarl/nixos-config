-- hls_png_proxy.lua
-- Auto-start the local python proxy server and redirect m3u8 playlists through it to strip fake PNG headers.

local utils = require 'mp.utils'
local msg = require 'mp.msg'

local PORT = 12082
local inited = false

-- Helper to urlencode a string
local function urlencode(str)
    if str then
        str = str:gsub("\n", "\r")
        str = str:gsub("([^%w %-%_%.%~])", function(c)
            return string.format("%%%02X", string.byte(c))
        end)
        str = str:gsub(" ", "+")
    end
    return str
end

-- Helper to extract Referer from http-header-fields
local function get_referer()
    local headers = mp.get_property("http-header-fields", "")
    if not headers or headers == "" then return "" end
    
    -- Check for Referer: <value>
    local referer = headers:match("[Rr]eferer:%s*([^,;\r\n]+)")
    return referer or ""
end

-- Start the Python proxy server in the background
local function start_proxy_server()
    if inited then return end
    
    local script_dir = mp.get_script_directory() or mp.command_native({"expand-path", "~~/scripts/"})
    local py_script = utils.join_path(script_dir, "hls_png_proxy.py")
    
    msg.info("Starting HLS PNG Proxy Server...")
    
    -- Check OS to determine python command name (python on Windows, python3 on macOS/Linux)
    local platform = mp.get_property_native("platform")
    local python_cmd = "python3"
    if platform == "windows" then
        python_cmd = "python"
    end
    
    local args = { python_cmd, py_script }
    
    mp.command_native_async({
        name = "subprocess",
        capture_stdout = false,
        capture_stderr = false,
        playback_only = false, -- keep running
        args = args,
    })
    inited = true
end

-- Intercept and redirect HLS streams through the local proxy
mp.add_hook("on_load", 30, function()
    start_proxy_server()
    
    local url = mp.get_property("stream-open-filename", "")
    if not url or url == "" then return end
    
    -- Only proxy external HTTP/HTTPS links pointing to m3u8 playlists
    -- Avoid double-proxying
    if url:find("^https?://") and (url:find("%.m3u8") or url:find("index%-playlist") or url:find("/m3u8")) and not url:find("127%.0%.0%.1") and not url:find("localhost") then
        local referer = get_referer()
        local ua = mp.get_property("user-agent", "")
        
        msg.info("Intercepted HLS URL for PNG Bypass: " .. url)
        if referer ~= "" then
            msg.info("Using Referer: " .. referer)
        end
        
        -- Clear http-proxy if it was set to the YouTube proxy to prevent routing local requests through it
        local current_proxy = mp.get_property("http-proxy", "")
        if current_proxy and current_proxy:find("12081") then
            msg.info("Clearing http-proxy to bypass YouTube proxy for local HLS streaming")
            mp.set_property("http-proxy", "")
        end
        
        -- Build the proxy URL
        local proxy_url = string.format("http://127.0.0.1:%d/m3u8?url=%s&referer=%s&ua=%s", 
            PORT, urlencode(url), urlencode(referer), urlencode(ua))
            
        -- Force mpv to use the proxy URL
        mp.set_property("stream-open-filename", proxy_url)
    end
end)

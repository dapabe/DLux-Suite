local ffi = require("ffi")

local function findHeader()
  local paths = {
    "./libs/luyoga/Yoga.h",
    "./Yoga.h",
    "./dlux-suite/libs/luyoga/Yoga.h",
    "libs/luyoga/Yoga.h",
  }

  for _, path in ipairs(paths) do
    local file = io.open(path, "r")
    if file then
      file:close()
      return path
    end
  end
  return nil
end

local headerPath = findHeader()

if not headerPath then
  local debug_info = "Could not find Yoga.h. Tried paths:\n"
  local test_paths = {
    "./libs/luyoga/Yoga.h",
    "./Yoga.h",
    "./dlux-suite/libs/luyoga/Yoga.h",
    "libs/luyoga/Yoga.h"
  }

  for i, path in ipairs(test_paths) do
    local exists = io.open(path, "r") and "EXISTS" or "MISSING"
    debug_info = debug_info .. string.format("- %s (%s)\n", path, exists)
  end

  -- Verificar directorio actual
  local handle = io.popen("cd"):read("*a")
  debug_info = debug_info .. "Current dir: " .. handle

  error(debug_info)
end

local headerFile = io.open(headerPath, "r")
ffi.cdef(headerFile:read("a"))
headerFile:close()

local function findYogaLibrary()
  local base_paths = {
    "./dlux-suite/libs/luyoga/",
    "./",
    "./dlux-suite/libs/",
  }

  local library_names = {
    "Yoga",
    "libyogacore",

  }

  local extensions = {}

  if jit.os == "Windows" then
    extensions = { ".dll" }
  elseif jit.os == "OSX" then
    extensions = { ".dylib", ".so" }
  else -- Linux
    extensions = { ".so", ".dylib" }
  end


  for _, base_path in ipairs(base_paths) do
    for _, lib_name in ipairs(library_names) do
      for _, ext in ipairs(extensions) do
        local full_path = base_path .. lib_name .. ext
        local file = io.open(full_path, "r")
        if file then
          file:close()
          return full_path
        end
      end
    end
  end

  return nil
end


local lib_path = findYogaLibrary()
local status, yoga

if lib_path then
  print("Found yoga library at: " .. lib_path) -- Debug
  status, yoga = pcall(ffi.load, lib_path)
else
  local cpath = package.cpath

  if jit.os == "OSX" then
    cpath = cpath:gsub("%?%.so", "?.dylib")
  elseif jit.os == "Windows" then
    cpath = cpath:gsub("%?%.so", "?.dll")
  end

  local dllpath = package.searchpath("Yoga", cpath)
  status, yoga = pcall(ffi.load, dllpath or "Yoga")
end

if not status or not yoga then
  local debug_info = "Failed to load yoga library.\n"
  debug_info = debug_info .. "OS: " .. (jit.os or "unknown") .. "\n"
  debug_info = debug_info .. "Arch: " .. (jit.arch or "unknown") .. "\n"
  debug_info = debug_info .. "Package cpath: " .. package.cpath .. "\n"

  local function list_files(dir)
    local handle = io.popen((jit.os == "Windows" and "dir \"" .. dir .. "\" /B 2>nul" or "ls \"" .. dir .. "\" 2>/dev/null"))
    local result = handle:read("*a")
    handle:close()
    return result
  end

  debug_info = debug_info .. "Files in ./libs/luyoga/: " .. list_files("./libs/luyoga") .. "\n"
  debug_info = debug_info .. "Files in ./: " .. list_files("./") .. "\n"

  error(debug_info)
end
_G.yoga = yoga

local Enums = require("luyoga.enums")
require("luyoga.util")

local Style = require("luyoga.style")
local Layout = require("luyoga.layout")
local Node = require("luyoga.node")
local Value = require("luyoga.value")

return {
  Node = Node,
  Layout = Layout,
  Style = Style,
  Value = Value,
  Enums = Enums
}

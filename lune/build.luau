local process = require "@lune/process"
local task = require "@lune/task"
local run = require "util/run"
local watcher = require "util/watcher"

-- Watch mode
local watch = false
for _, arg in process.args do
    if arg == "-w" or arg == "--watch" then
        watch = true
        break
    end
end

local function compile()
    run("rojo", { "sourcemap", ".", "-o", "sourcemap.json" }) --Create build sourcemap
    run("darklua", { "process", "src", "build" }) --Process through Darklua
    run("rojo", { "sourcemap", "build.project.json", "-o", "build.sourcemap.json" }) --Generate sourcemap for Darklua output
    run("rojo", { "build", "build.project.json", "-p", "ksuite.rbxm" })
end

compile()

if watch then
    watcher({
        filePatterns = {
            "src/.*%.luau",
            "./*.project.json"
        },
        onAdded = compile,
        onRemoved = compile,
        onChanged = compile,
    })
end

process.exit(0)
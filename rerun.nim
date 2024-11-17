import std/[osproc, strtabs, paths]

echo $(currentSourcePath.Path.parentDir()/Path"languages")
let (result, exitCode) = execCmdEx("topiary -C config.ncl format test.nim", env = newStringTable({
    "TOPIARY_LANGUAGE_DIR": $(currentSourcePath.Path.parentDir()/Path"languages")
}))

echo result
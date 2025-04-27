import std/[osproc, strtabs, paths, terminal, times, os]
import packages/docutils/highlite

proc runTopiary(file: string): tuple[result: string, passed: bool] =
  let (output, exitCode) = execCmdEx(
    "topiary -C config.ncl format -vv -s --language nim ",
    env = newStringTable({
      "TOPIARY_LANGUAGE_DIR": $(currentSourcePath.Path.parentDir()/Path"languages"),
      "PATH": getenv("PATH")
    }),
    input=readFile("test.nim")
  )
  return (output, exitCode == QuitSuccess)

proc highlight(x: string): string =
  ## Highlights nim code. Very basic, just to make the output readable
  let lang = getSourceLanguage("Nim")
  for (token, cls) in tokenize(x, lang):
    let colour = case cls
      of gtKeyword: fgBlue
      of gtStringLit, gtLongStringLit: fgGreen
      else: fgDefault

    result &= ansiForegroundColorCode(colour) & token & ansiResetCode

proc latestModificationTime(files: openArray[string]): Time =
  ## Returns latest fime from list of files
  for file in files:
    let modTime = file.getLastModificationTime()
    if modTime > result:
      result = modTime

var lastModTime: Time
while true:
  let latest = latestModificationTime(["test.nim", "config.ncl", "languages/nim.scm"])
  if latest > lastModTime:
    lastModTime = latest
    # eraseScreen()
    let (result, passed) = runTopiary("test.nim")
    if passed:
      echo result.highlight
    else:
      echo result
  sleep 100

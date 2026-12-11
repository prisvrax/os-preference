## ```
## nim r ./os.nim
## ```
import std/[os, rdstdin, strformat]

const
  osProfilePos: string = expandTilde("~/.profile")
  osMurexProfilePos: string = expandTilde("~/.murex_profile")
  osDotConfigPos: string = expandTilde("~/.config")
  osDotLocalPos: string = expandTilde("~/.local")

let
  nimSrcPath: string = currentSourcePath()
  nimSrcDir: string = parentDir(nimSrcPath)

if fileExists(osProfilePos):
  if readLineFromStdin("  There is already a profile file. Overwrite? (y)") == "y":
    removeFile(osProfilePos)
    echo fmt("Remove {osProfilePos}")
    createSymlink(fmt("{nimSrcDir}/profile"), osProfilePos)
    echo fmt("Create symlink {osProfilePos}")
else:
  createSymlink(fmt("{nimSrcDir}/profile"), osProfilePos)
  echo fmt("Create symlink {osProfilePos}")

if fileExists(osMurexProfilePos):
  if readLineFromStdin("  There is already a murex profile file. Overwrite? (y)") == "y":
    removeFile(osMurexProfilePos)
    echo fmt("Remove {osMurexProfilePos}")
    createSymlink(fmt("{nimSrcDir}/murex_profile"), osMurexProfilePos)
    echo fmt("Create symlink {osMurexProfilePos}")
else:
  createSymlink(fmt("{nimSrcDir}/murex_profile"), osMurexProfilePos)
  echo fmt("Create symlink {osMurexProfilePos}")

proc createDirSymlink(srcDir: string, dstDir: string) =
  if not dirExists(srcDir):
    echo fmt("Source directory {srcDir} does not exist.")
    return
  let dstParentDir = parentDir(dstDir)
  if not dirExists(dstParentDir):
    createDir(dstParentDir)
    echo fmt("Create directory {dstParentDir}")
  elif symlinkExists(dstDir):
    echo fmt("There is already a {dstDir} symlink.")
    removeFile(dstDir)
    echo fmt("Remove {dstDir}")
  elif dirExists(dstDir):
    echo fmt("There is already a {dstDir} dir.")
    removeDir(dstDir)
    echo fmt("Remove {dstDir}")
  createSymlink(srcDir, dstDir)
  echo fmt("Create {srcDir}'s symlink {dstDir}")

proc createFileSymlink(srcFile: string, dstFile: string) =
  if not fileExists(srcFile):
    echo fmt("Source file {srcFile} does not exist.")
    return
  let dstParentDir = parentDir(dstFile)
  if not dirExists(dstParentDir):
    createDir(dstParentDir)
    echo fmt("Create directory {dstParentDir}")
  elif fileExists(dstFile):
    echo fmt("There is already a {dstFile} file.")
    removeFile(dstFile)
    echo fmt("Remove {dstFile}")
  createSymlink(srcFile, dstFile)
  echo fmt("Create {srcFile}'s symlink {dstFile}")

proc createDirRecFileSymlink(srcDir: string, dstDir: string) =
  if not dirExists(srcDir):
    echo fmt("Source directory {srcDir} does not exist.")
    return
  for currFile in walkDirRec(srcDir):
    let
      currFileRelaPos = currFile.relativePath(srcDir)
      currFileDstPos = fmt("{dstDir}/{currFileRelaPos}")
      currFileParentDstDir = parentDir(currFileDstPos)
    if not dirExists(currFileParentDstDir):
      createDir(currFileParentDstDir)
      echo fmt("Create directory {currFileParentDstDir}")
    elif fileExists(currFileDstPos):
      echo fmt("There is already a {currFileDstPos} file-symlink.")
      removeFile(currFileDstPos)
      echo fmt("Remove {currFileDstPos}")
    createFileSymlink(currFile, currFileDstPos)
    echo fmt("Create {currFile}'s file symlink {currFileDstPos}")

createDirRecFileSymlink(
  fmt("{nimSrcDir}/config/fontconfig"),
  fmt("{osDotConfigPos}/fontconfig"))
createDirSymlink(
  fmt("{nimSrcDir}/config/g"),
  fmt("{osDotConfigPos}/g"))
# createDirRecFileSymlink(
#   fmt("{nimSrcDir}/config/joplin-desktop"),
#   fmt("{osDotConfigPos}/joplin-desktop"))
createDirSymlink(
  fmt("{nimSrcDir}/config/lf"),
  fmt("{osDotConfigPos}/lf"))
createDirSymlink(
  fmt("{nimSrcDir}/config/murex"),
  fmt("{osDotConfigPos}/murex"))
# createDirSymlink(
#   fmt("{nimSrcDir}/config/oils"),
#   fmt("{osDotConfigPos}/oils"))
createDirSymlink(
  fmt("{nimSrcDir}/config/rio"),
  fmt("{osDotConfigPos}/rio"))
# createDirRecFileSymlink(
#   fmt("{nimSrcDir}/config/sublime-text"),
#   fmt("{osDotConfigPos}/sublime-text"))
createDirRecFileSymlink(
  fmt("{nimSrcDir}/config/trae"),
  fmt("{osDotConfigPos}/trae"))

createDirSymlink(
  fmt("{nimSrcDir}/local/share/fcitx5/themes"),
  fmt("{osDotLocalPos}/share/fcitx5/themes"))
createDirRecFileSymlink(
  fmt("{nimSrcDir}/local/share/fcitx5/rime"),
  fmt("{osDotLocalPos}/share/fcitx5/rime"))

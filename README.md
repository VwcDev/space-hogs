# space-hogs

Where did my disk space go? Biggest folders and biggest files under any drive or folder.

Answers "where did my disk space go" without installing WinDirStat: lists the biggest folders one level down and the biggest files anywhere under the path.

## Usage

```
space-hogs                       # C:\, top 15
space-hogs D:\ 30
space-hogs "%USERPROFILE%"
```

## Notes

- Run as admin to include folders your user cannot read.
- Scanning a full C: drive takes a minute or two.

## Install

Download `space-hogs.cmd` (or clone the repo) and run it from a terminal. Put it in a folder that is on your PATH to call it from anywhere. Windows 10 and 11, nothing else to install.

---

Part of a set of small Windows tools. More on [my profile](https://github.com/VwcDev). MIT licensed.

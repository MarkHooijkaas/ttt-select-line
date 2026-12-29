local ttt = require("ttt")
local editor = require("ttt.editor")

local function select_down()
  local sel = editor.selection()

  if sel and sel.active then
    ttt.exec_command("editor.selectToLineEnd")
    ttt.exec_command("editor.selectCharRight")
  else
    ttt.exec_command("editor.goToLineStart")
    local cursor = editor.cursor()
    if cursor.col > 1 then
	    ttt.exec_command("editor.goToLineStart")
    end
    ttt.exec_command("editor.selectToLineEnd")
    ttt.exec_command("editor.selectCharRight")
  end
end

local function select_up()
  local sel = editor.selection()

  if sel and sel.active then
    ttt.exec_command("editor.selectCharLeft")
    ttt.exec_command("editor.selectToLineStart")
    local cursor = editor.cursor()
    if cursor.col > 1 then
	    ttt.exec_command("editor.selectToLineStart")
    end
  else
    ttt.exec_command("editor.goToLineEnd")
    ttt.exec_command("editor.selectToLineStart")
    local cursor = editor.cursor()
    if cursor.col > 1 then
	    ttt.exec_command("editor.selectToLineStart")
    end
  end
end



ttt.register({
  commands={
    { id="select_line.selectDown", title="Select Line: Select Down", handler=select_down},
    { id="select_line.selectUp"  , title="Select Line: Select Up",   handler=select_up},
  },
  keybindings = {
    { key = "ctrl+;",     command = "select_line.selectDown" },
    { key = "ctrl+alt+;", command = "select_line.selectUp" },
  },
})

local taskWindow = nil
local tasksPanel = nil
local taskButton = nil

local tasks = {
  {
    name = "Dragon",
    description = "Defeat dragons",
    icon = 7051,
    progress = 5,
    maxProgress = 10
  },
  {
    name = "Demon",
    description = "Defeat demons",
    icon = 7052,
    progress = 3,
    maxProgress = 10
  },
  {
    name = "Juggernaut",
    description = "Defeat juggernauts",
    icon = 7053,
    progress = 8,
    maxProgress = 10
  }
}

function init()
  print("[Tasks] Initializing...")
  taskWindow = g_ui.loadUI('tasks', modules.game_interface.getMainPanel())
  if not taskWindow then
    print("[Tasks] ERROR: Failed to load UI")
    return
  end

  tasksPanel = taskWindow:getChildById('tasksPanel')
  if not tasksPanel then
    print("[Tasks] ERROR: Failed to find tasksPanel")
    return
  end

  loadTasks()
  g_keyboard.bindKeyPress('Ctrl+U', toggle)
  print("[Tasks] Module initialized successfully")
end

function terminate()
  g_keyboard.unbindKeyPress('Ctrl+U')
  if taskWindow then
    taskWindow:destroy()
  end
end

function loadTasks()
  if not tasksPanel then return end

  tasksPanel:destroyChildren()

  for i, task in ipairs(tasks) do
    local taskWidget = g_ui.createWidget('TaskItem', tasksPanel)

    local taskHeader = taskWidget:getChildById('taskHeader')
    local nameLabel = taskHeader:getChildById('taskName')
    nameLabel:setText(task.name)

    local taskContent = taskWidget:getChildById('taskContent')
    local descLabel = taskContent:getChildById('taskDesc')
    descLabel:setText(task.description)

    local progressBar = taskContent:getChildById('taskProgress')
    progressBar:setPercent((task.progress / task.maxProgress) * 100)

    local progressLabel = taskContent:getChildById('taskProgressText')
    progressLabel:setText(task.progress .. '/' .. task.maxProgress)
  end
end

function updateTaskProgress(taskIndex, progress)
  if taskIndex <= #tasks then
    tasks[taskIndex].progress = math.min(progress, tasks[taskIndex].maxProgress)
    loadTasks()
  end
end

function close()
  if taskWindow then
    taskWindow:hide()
    if taskButton then
      taskButton:setOn(false)
    end
  end
end

function toggle()
  if taskWindow:isVisible() then
    close()
  else
    taskWindow:show()
    if taskButton then
      taskButton:setOn(true)
    end
  end
end

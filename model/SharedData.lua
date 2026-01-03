local sharedData={}
sharedData.whats={
  "mode",
  "主世界坐标",
  "地狱坐标",
  "计算目标"

}

sharedData.set=function(what,data)
  activity.setSharedData(what,data)
end

if activity.getSharedData("mode")==nil then
  sharedData.set("mode","Overworld2Nether")
end

if activity.getSharedData("主世界坐标")==nil then
  sharedData.set("input","")
end

if activity.getSharedData("地狱坐标")==nil then
  sharedData.set("input","")
end

if activity.getSharedData("计算目标")==nil then
  sharedData.set("input","")
end


for i=1,#sharedData.whats do
  local item=sharedData.whats[i]
  sharedData[item]=activity.getSharedData(item)
end

sharedData.get=function(what)
  return activity.getSharedData(what)
end

return sharedData

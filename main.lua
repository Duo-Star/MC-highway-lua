require "model.util"
import "model.MathForest.main"


themeUtil=LuaThemeUtil(this)
cjson=require "cjson"
sharedData= import "model.SharedData"

jost_book_ttf=Typeface.createFromFile(File(activity.getLuaDir().."/res/fonts/jost_book.ttf"))
jost_medium_ttf=Typeface.createFromFile(File(activity.getLuaDir().."/res/fonts/jost_medium.ttf"))
code_ttf=Typeface.createFromFile(File(activity.getLuaDir().."/res/fonts/code.ttf"))


import "lay"

function str2vec(str)
  local str=string.gsub(str,"/tp ","")
  local str=string.gsub(str," ",",")
  if (pcall(function()
      assert(loadstring("return Vector("..str..")"))()
    end)== true) then
    return true, assert(loadstring("return Vector("..str..")"))()
   else
    return false, nil
  end
end

--print(str2vec("/tp 1 2 3").x)

 mode=sharedData.mode
local 主世界坐标=sharedData.主世界坐标
local 地狱坐标=sharedData.地狱坐标
local 计算目标=sharedData.计算目标


--print(mode)

if mode == "Overworld2Nether" then
  这是主世界.setChecked(true)
 elseif mode == "Nether2Overworld" then
  这是地狱.setChecked(true)
 else
  print("初始化异常")
end
主世界传送门.setText(主世界坐标)
地狱传送门.setText(地狱坐标)
目标位置.setText(计算目标)


这是主世界.onClick=function()
  mode="Overworld2Nether"
  cal()
end
这是地狱.onClick=function()
  mode="Nether2Overworld"
  cal()
end
主世界传送门.addTextChangedListener{
  afterTextChanged=function(s)
    cal()
  end
}
地狱传送门.addTextChangedListener{
  afterTextChanged=function(s)
    cal()
  end
}
目标位置.addTextChangedListener{
  afterTextChanged=function(s)
    cal()
  end
}



function onDestroy()
  sharedData.set("mode",mode)
  sharedData.set("主世界坐标",主世界传送门.text)
  sharedData.set("地狱坐标",地狱传送门.text)
  sharedData.set("计算目标",目标位置.text)
end

function Overworld2Nether(ow0,nt0,ow)
  local deltaOW=ow-ow0
  local deltaNT=deltaOW*(1/8)
  return nt0+deltaNT
end

function Nether2Overworld(ow0,nt0,nt)
  local deltaNT=nt-nt0
  local deltaOW=deltaNT*(8)
  return ow0+deltaOW
end


function cal()

  local _run1, Overworld=str2vec(主世界传送门.text)
  local _run2, Nether=str2vec(地狱传送门.text)
  local _run3, Goal=str2vec(目标位置.text)
  local _run = _run1 and _run2 and _run3

  if _run then
    if mode=="Overworld2Nether" then
      开始.setText("由主世界换算地狱")
      输出.setText(
      "[配置]\n"..
      "🐸主世界传送门"..Overworld:translate3d_simple().."\n"..
      "🐷地狱传送门"..Nether:translate3d_simple().."\n"..
      "\n[目标]\n"..
      "🐬主世界目标位置"..Goal:translate3d_simple().."\n"..
      "\n[结果]\n"..
      "👾计算得到下界对应位置"..Overworld2Nether(Overworld, Nether, Goal ):translate3d_simple().."\n"..
      "⛹️‍♀️下界对应位置距离你的地狱传送门"..math.floor((#(Nether-Overworld2Nether(Overworld, Nether, Goal))) *1000)*0.001 .."单位方块"
      )
     elseif mode=="Nether2Overworld" then
      开始.setText("由地狱换算主世界")
      输出.setText(
      "[配置]\n"..
      "🐸主世界传送门"..Overworld:translate3d_simple().."\n"..
      "🐷地狱传送门"..Nether:translate3d_simple().."\n"..
      "\n[目标]\n"..
      "✨地狱目标位置"..Goal:translate3d_simple().."\n"..
      "\n[结果]\n"..
      "🐧计算得到主世界对应位置"..Nether2Overworld(Overworld, Nether, Goal ):translate3d_simple().."\n"..
      "⛹️主世界对应位置距离你的主世界传送门"..math.floor((#(Overworld-Nether2Overworld(Overworld, Nether, Goal))) *1000)*0.001 .."单位方块"

      )


    end
    helptxt.setText("Help?")
   else
    helptxt.setText("🛑 请检查输入")
  end

end

cal()






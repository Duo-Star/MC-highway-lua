
lay={ LinearLayout,
  layout_width="fill",
  layout_height="fill",
  orientation=1,
  id="root_lay",
  { MaterialCardView,
    layout_height="53dp",
    layout_width="fill",
    radius="0dp",
    cardElevation="10dp",
    strokeColor=0,strokeWidth=0,
    { FrameLayout,
      layout_width='fill',
      layout_height='fill',

      { TextView,
        layout_gravity='center|left',
        textSize='20dp',
        layout_margin='10dp',
        text=" MC走高速",
        Typeface=jost_book_ttf,
      },

      { LinearLayout,
        orientation="0",
        layout_height="53dp",
        layout_width="fill",
        gravity="center|right",
        {MaterialCardView,
          layout_gravity='center|left',
          CardBackgroundColor=0,
          radius="5dp",strokeColor=0,strokeWidth=0,
          cardElevation="0dp",
          layout_margin='5dp';
          id="helpbtn",
          onClick=function()
            (newbsd{ LinearLayout, orientation="vertical", layout_width='fill', layout_height='fill',
              {TextView, text="帮助", textColor=primaryc,
                textSize="23dp", Typeface=jost_book_ttf, padding="10dp", layout_gravity="center" },
              { ScrollView, id="scrollView", layout_width="fill", layout_height="fill",
                { LinearLayout, orientation="vertical", layout_width='fill', layout_height='fill', id="broad",
                  {TextView,
                    text=[[🌑众嗦粥汁，下界是高速，那应该如何将主世界想去的地方与下界「进行坐标互换」呢？

🌒在「配置」中填好你所创建的主世界和下界传送门坐标作为计算基准

🌓接下来，在「目标」中输入你想去的「主世界或下界坐标」

🌔选择好「转换的方向」

🌕系统将自动计算目标位置的「对应坐标」，和到您的「距离」

🪼「坐标填写」以下几种方式均可
1,2,3
1 2 3
/tp 1 2 3

🌝祝你旅途愉快(*・ω・)/

1.0.2 ❤️ made by Duo 2025 7 24
]],
                    Typeface=code_ttf,
                    textSize="18dp",
                    padding="15dp",
                    layout_gravity="top",
                  },
                },
              },
            }).show()
          end,
          { TextView,
            layout_gravity='center|left',
            textSize='15dp',
            layout_margin='12dp',
            text="Help?",
            Typeface=jost_book_ttf,
            textColor=primaryc,
            id="helptxt",
          },
        },

        {MaterialCardView,
          layout_width='45dp',
          layout_height='45dp',
          CardBackgroundColor=0,
          radius="30dp",strokeColor=0,strokeWidth=0,
          cardElevation="0dp",
          layout_margin='5dp';
          onClick=function()
            pop=PopupMenu(activity,top_lay)
            menu=pop.Menu
            menu.add('WT?').onMenuItemClick=function(a)
              print("用于进行主世界和下界坐标换算")
            end
            menu.add('MC,GO!').onMenuItemClick=function(a)
              --打开程序("com.netease.mc.vivo")
              task(10,function()
                启动应用("我的世界：移动版")
              end)
            end
            menu.add('Duo').onMenuItemClick=function(a)
              加QQ群(663251235)
            end
            pop.show()
          end,
          { AppCompatImageView,
            layout_width='25dp',
            layout_height='25dp',
            layout_gravity='center',
            src="res/imgs/more.png",
            layout_margin='3dp',
            colorFilter=primaryc,
          };
        },
      },
    },
  },
  {Space,id="top_lay",layout_width="0",layout_height="0",layout_gravity='top|right'},
  { LinearLayout,
    layout_width="fill",
    layout_height="fill",
    orientation=1,layout_margin="3dp",
    { FrameLayout,
      layout_width='fill',
      { TextView,
        layout_gravity='center|left',
        textSize='15dp',
        layout_margin='10dp',
        text="配置",Typeface=jost_book_ttf,
        textColor=primaryc,
      },
      { MaterialCardView,
        layout_gravity='center|right',
        CardBackgroundColor=0,
        radius="5dp",strokeColor=0,strokeWidth=0,
        cardElevation="0dp",
        layout_margin='5dp';
        onClick=function()
          
          mode="Overworld2Nether"
          这是主世界.setChecked(true)
          主世界传送门.setText("-856 80 -221")
          地狱传送门.setText("-111 129 -30")
          目标位置.setText("1749 96 -653")
        end,
        { TextView,
          layout_gravity='center',
          textSize='15dp',
          layout_margin='12dp',
          text="[填充示例]",
          Typeface=jost_book_ttf,
          textColor=primaryc,
        },
      }
    },
    {
      MaterialCardView,
      radius="6dp",
      layout_margin="8dp",
      layout_width="fill",
      strokeWidth="1dp",
      {
        EditText;
        layout_width="fill";
        id="主世界传送门";
        textSize="18dp",
        background="#00000000";
        gravity="left";
        Hint='主世界传送门';
        Typeface=code_ttf,
        padding="10dp",
      };
    },
    {
      MaterialCardView,
      radius="6dp",
      layout_margin="8dp",
      layout_width="fill",
      strokeWidth="1dp",
      {
        EditText;
        layout_width="fill";
        id="地狱传送门";
        textSize="18dp",
        background="#00000000";
        gravity="left";
        Hint='地狱传送门';
        Typeface=code_ttf,
        padding="10dp",
      };
    },
    { TextView,
      layout_gravity='center|left',
      textSize='15dp',
      layout_margin='10dp',
      text="目标",Typeface=jost_book_ttf,
      textColor=primaryc,
    },
    {
      MaterialCardView,
      radius="6dp",
      layout_margin="8dp",
      layout_width="fill",
      strokeWidth="1dp",
      {
        EditText;
        layout_width="match_parent";
        id="目标位置";
        textSize="18dp",
        background="#00000000";
        -- gravity="left";
        Hint='目标位置';
        Typeface=code_ttf,
        padding="10dp",
      };

    },
    {
      FrameLayout,
      layout_width="fill",
      {
        RadioGroup;
        orientation="horizontal";
        layout_margin="10dp";
        layout_gravity="center";
        layout_height="100";
        {
          MaterialRadioButton;
          checked="true";
          text="这是主世界";
          id="这是主世界";
        };
        {Space,
          layout_width="15dp",
        },
        {
          MaterialRadioButton;
          text="这是地狱";
          id="这是地狱";
        };
      },
    },
    { TextView,
      layout_gravity='center|left',
      textSize='15dp',
      layout_margin='10dp',
      text="开始",
      id="开始",
      Typeface=jost_book_ttf,
      textColor=primaryc,
    },
    {
      MaterialCardView,
      radius="8dp",
      layout_margin="5dp",
      layout_width="fill",
      layout_height="fill";
      strokeWidth="1dp",
      {HorizontalScrollView,
        layout_width="fill",
        layout_height="fill";
        {
          TextView;
          layout_width="fill";
          id="输出";
          textSize="20dp",
          layout_height="fill";
          background="#00000000";
          gravity="left";
          Typeface=code_ttf,
          padding="15dp",
        };
      }
    },
  },
}
activity.setContentView(loadlayout(lay))


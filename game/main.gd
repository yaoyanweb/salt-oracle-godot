extends Node2D
const Battle=preload("res://battle.gd")
var b=Battle.new()
var time=0.0
func _process(delta):
 time+=delta
 queue_redraw()
func _unhandled_key_input(e):
 if e.pressed and not e.echo:
  if e.keycode==KEY_R:b=Battle.new()
  else:b.act(e.keycode-KEY_0)
func text(x,y,s,size=22,tint="f8e4c4"):
 draw_string(ThemeDB.fallback_font,Vector2(x,y),str(s),0,-1,size,Color(tint))
func box(x,y,w,h,tint):
 draw_rect(Rect2(x,y,w,h),Color(tint))
func gem(x,y,w,h,col):
 draw_colored_polygon(PackedVector2Array([Vector2(x-w,y),Vector2(x,y-h),Vector2(x+w,y),Vector2(x,y+h)]),Color(col))
func orb(x,y,r,col):
 draw_circle(Vector2(x,y),r,Color(col))
func _draw():
 box(0,0,1120,700,"181934")
 box(30,92,1060,318,"443063")
 orb(547,232,116,"ffb990")
 orb(590,211,108,"443063")
 for i in 37:
  gem(52+(i*89)%992,110+(i*173)%175,2,4,"f4ce9f")
 for j in 10:gem(105*j+82,383,89,65+(j*91)%56,"302547")
 box(30,353,1060,57,"a65c70")
 for i in 22:box(60+i*46,361+(i*47)%42,32,3,"ffb182")
 var dy=sin(time*2)*4
 orb(246,278+dy,40,"ffcb86")
 gem(246,310+dy,58,65,"168989")
 gem(247,292+dy,29,48,"102348")
 box(239,278+dy,22,5,"ffd88a")
 draw_line(Vector2(302,356),Vector2(338,208),Color("ffdca3"),7)
 gem(339,204,12,21,"73fbe6")
 var col=["e488a7","b697fd","ff8e54"][b.stage]
 if b.enemy>0:
  for i in 6:
   var angle=i*TAU/6+time*.42
   gem(849+cos(angle)*90,263+sin(angle)*83,13,23,col)
  gem(849,267-dy,67,85,col)
  gem(849,267-dy,48,52,"2b1d42")
  orb(849,267-dy,18,"ffe38b")
  orb(849,267-dy,8,"231730")
 text(45,58,"SALT  ORACLE",32)
 text(430,56,"GATE   %d / 3"%[b.stage+1],24,"7ee9cf")
 text(705,56,b.state,24)
 text(931,55,"R    Restart",19)
 text(65,142,"Life   %d / 16"%b.hp,23)
 box(65,157,224,11,"291d48")
 box(65,157,14*b.hp,11,"71e7c3")
 text(794,142,["Opal","Amethyst","Amber"][b.stage]+"   %d HP"%b.enemy)
 box(794,157,240,11,"291d48")
 box(794,157,240.0*b.enemy/Battle.MAXIMA[b.stage],11,col)
 if b.state=="FIGHT":box(416,295,254,46,"181934");text(445,326,"Next strike    "+str(b.forecast()),25)
 text(55,463,b.hint,23)
 text(715,462,"Blade  "+str(b.blade),21)
 text(865,462,"Salt",21)
 for i in 3:gem(932+38*i,455,12,18,"73fbe6" if b.salt>i else "454671")
 var buttons=["1    Slash|Blade damage  /  +1 salt","2    Guard|Hit 1, block 6  /  +1 salt","3    Shatter|Blade +6, no reply  /  -2 salt"]
 if b.state=="CAMP":buttons=["1    Hone|Permanent blade +1","2    Rest|Heal 8, up to 16"]
 if b.state in ["CLEAR","FALLEN"]:buttons=["R    New passage|Start over"]
 for i in buttons.size():
  var x=45+350*i
  box(x,505,332,108,"322d54")
  text(x+20,547,buttons[i].split("|")[0],25,"7ee9cf")
  text(x+20,586,buttons[i].split("|")[1],18)
 text(52,663,"Defeat three guardians. Lethal hits cancel retaliation. Keep salt between gates.",19)

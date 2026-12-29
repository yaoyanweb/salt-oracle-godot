extends SceneTree
const B=preload("res://battle.gd")
var errors=0
func check(t,n):
 if t:print("PASS ",n)
 else:
  print("FAIL ",n)
  errors+=1
func replay(s):
 var b=B.new()
 for i in s:b.act(int(i))
 return b
func _initialize():
 var b=B.new()
 check(not b.act(3) and b.hp==16 and b.turn==0,"unfunded")
 b=replay("1")
 check(b.hp==14 and b.salt==1 and b.enemy==9 and b.forecast()==6,"slash")
 b=replay("12")
 check(b.hp==14 and b.salt==2 and b.enemy==8,"guard")
 b=replay("113")
 check(b.state=="CAMP" and b.hp==8 and b.salt==0 and not b.act(3),"shatter")
 b.act(1)
 check(b.blade==4 and b.enemy==18 and b.turn==0,"hone")
 b=replay("1111")
 check(b.salt==3 and b.hp==5 and b.state=="CAMP","cap and lethal")
 b=replay("11312232212")
 check(b.stage==2 and b.hp==16 and b.salt==3,"rest and carry")
 b=replay("113122322123231")
 check(b.state=="CLEAR" and b.hp==16 and not b.act(1),"victory")
 b=replay("111111")
 check(b.state=="FALLEN" and not b.act(2),"defeat")
 var scene=load("res://main.tscn").instantiate()
 for k in "113122322123231":
  var e=InputEventKey.new()
  e.keycode=KEY_0+int(k)
  e.pressed=true
  scene._unhandled_key_input(e)
 check(scene.b.state=="CLEAR","keyboard")
 var reset=InputEventKey.new()
 reset.keycode=KEY_R
 reset.pressed=true
 scene._unhandled_key_input(reset)
 check(scene.b.stage==0 and scene.b.blade==3 and scene.b.hp==16,"reset")
 scene.free()
 quit(errors)

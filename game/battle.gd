extends RefCounted
const MAXIMA=[12,18,24]
const MOVES=[[2,6,3],[6,3,8,2],[8,4,10,5]]
var hp=16
var stage=0
var enemy=12
var turn=0
var salt=0
var blade=3
var state="FIGHT"
var hint="Slay the glass guardians to return the tide."
func forecast():
 var line=MOVES[stage]
 return line[turn%line.size()]
func act(k):
 if state=="CAMP":
  if k!=1 and k!=2:return false
  if k==1:blade+=1
  else:hp=mini(16,hp+8)
  stage+=1
  turn=0
  enemy=MAXIMA[stage]
  state="FIGHT"
  hint="New gate / salt carries over."
  return true
 if state!="FIGHT" or k<1 or k>3:return false
 if k==3 and salt<2:
  hint="Gather two crystals first."
  return false
 var dmg=forecast()
 var hit=0
 match k:
  1:
   hit=blade
   salt=mini(3,salt+1)
  2:
   hit=1
   salt=mini(3,salt+1)
   dmg=maxi(0,dmg-6)
  3:
   hit=blade+6
   salt-=2
   dmg=0
 enemy=maxi(0,enemy-hit)
 if enemy==0:
  state="CLEAR" if stage==2 else "CAMP"
  hint="The tide is free!" if state=="CLEAR" else "Choose a reward to enter the next gate."
  return true
 hp=maxi(0,hp-dmg)
 turn+=1
 hint="Strike %d    /    incoming %d" % [hit,dmg]
 if hp==0:
  state="FALLEN"
  hint="The sea claims its due. Press R."
 return true

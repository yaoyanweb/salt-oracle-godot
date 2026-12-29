extends Node2D
var intent="1 / 2 / 3"
func _unhandled_key_input(e):
 if e.pressed:
  intent=e.as_text()
  queue_redraw()
func _draw():
 draw_rect(Rect2(0,0,1120,700),Color("241b44"))
 draw_string(ThemeDB.fallback_font,Vector2(110,244),"Salt Oracle  |  Action: "+intent,0,-1,35)

global.right = keyboard_check(ord("D"))
global.left = keyboard_check(ord("A"))
global.up = keyboard_check(ord("W"))
global.down = keyboard_check(ord("S")) 
global.dash = keyboard_check(vk_space) or keyboard_check(ord("Q")) 

global.shoot = mouse_check_button(mb_left)
global.shootpressed = mouse_check_button_pressed(mb_left)

global.pause = keyboard_check_pressed(vk_escape) 
global.interact = keyboard_check_pressed(ord("E")) or keyboard_check_pressed(vk_enter)

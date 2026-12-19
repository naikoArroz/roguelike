var _xspd = lengthdir_x(spd, dir)
var _yspd = lengthdir_y(spd, dir)

x += _xspd 
y += _yspd 

image_angle = dir

var _phantom = instance_create_depth(x,y, obj_phantom, depth+1)
_phantom.sprite_index = sprite_index 
_phantom.image_xscale = image_xscale
_phantom.image_angle = dir
_phantom.image_index = image_index 
_phantom.timealive = 4 

if instance_exists(obj_player)
{
    var _px = obj_player.x 
    var _py = obj_player.y 

    if point_distance(x,y, _px, _py ) > 3000
    {

        instance_destroy(id)

    }

}
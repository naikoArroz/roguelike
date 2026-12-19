var _movex = global.left - global.right
var _movey = global.up - global.down 
var _shoot = global.shoot
var _dir = point_direction(x,y, mouse_x, mouse_y)
var _dash = global.dash

pside = sign(xspd)

if !candash {

    dashusetimer--
    if dashusetimer <= 0{

        candash = true

    }

}

switch (state) {

    case player_states.normal:

    if _movex != 0 or !_movey != 0{

        var _mdir = point_direction(0, 0, _movex, _movey)
        xspd = lengthdir_x(spd, _mdir)
        yspd = lengthdir_y(spd, _mdir)

    }else{

        xspd = 0
        yspd = 0

    }

    if _dash && candash {

        if _movex != 0 or _movey != 0 {

            dashdir = point_direction(0, 0, _movex, _movey)

        }else{

            dashdir = point_direction(0, 0, pside, 0)

        }

        dashtimer = dashduration
        candash = true 
        dashusetimer = dashcooldown
        invulnerable = true 
        state = player_states.dash

    }

    break;

    case player_states.dash:

        xspd = lengthdir_x(dashspeed, dashdir)
        yspd = lengthdir_y(dashspeed, dashdir)

        dashtimer--

        var _phantom = instance_create_depth(x,y, depth+1, obj_phantom)
        _phantom.sprite_index = sprite_index
        _phantom.image_index = image_index
        _phantom.image_xscale = image_xscale
        _phantom.image_yscale = image_yscale

        if dashtimer <= 0 {

            xspd = 0
            yspd = 0
            invulnerable = false
            state = player_states.normal

        }


    break;



}

if hp = 0 {

    //ded

}


if _shoot && shoottimer = 0 {

    var _atk = instance_create_depth(x,y, obj_shoot, depth-1)
    _atk.dir = _dir
    shoottimer = shootcooldown

}
if shoottimer > 0 {

    shoottimer--
    
}
yspd = _movey * spd 
xspd = _movex * spd 

if !invulnerable {

    getdamaged(hp, obj_damage_player)

}
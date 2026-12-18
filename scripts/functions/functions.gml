//make the particle and vfx funcs
function getdamaged(_hp, _dmgobj) {

    if place_meeting(x,y, _dmgobj)
    {

        _hp -= _dmgobj.damage

    }
}
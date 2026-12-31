extends Node
# https://forum.godotengine.org/t/how-to-make-global-constants-and-variables/17883
# make sure to alter texture filtering after scaling down

const GRID_SIZE: int = 20 # change this to increase num of tiles, remember to scale down tiles in tile_placement.gd
const TILE_SIZE: int = 16 # change this to 16 if grid_size is 20, or 32 if grid_size is 10
const HALF_TILE: Vector2 = Vector2(GlobalConstants.TILE_SIZE/2, GlobalConstants.TILE_SIZE/2)

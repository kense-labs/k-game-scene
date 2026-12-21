namespace game_scene_core;

import std;

inline fn valid_scene_id(id: i64, max_scenes: i64) -> bool {
    return id >= 0 && id < max_scenes;
}

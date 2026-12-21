namespace game_scene;

import std;
import .internal.game_scene_core;

struct SceneManager {
    max_scenes:   i64  = 4,
    active_scene: i64  = -1,
    generation:   i64  = 0,
    loading:      bool = false,
}

struct LoadSceneResult {
    ok:           bool = false,
    rc:           i64  = 0,
    active_scene: i64  = -1,
    generation:   i64  = 0,
}

inline fn scene_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "scene_transition_in_progress"; }
    if rc == 2 { return "invalid_scene_id"; }
    return "unknown_error";
}

inline fn load_scene(mgr: SceneManager&, scene_id: i64) -> LoadSceneResult {
    if mgr.loading {
        return LoadSceneResult { ok: false, rc: 1, .. };
    }
    if !game_scene_core::valid_scene_id(scene_id, mgr.max_scenes) {
        return LoadSceneResult { ok: false, rc: 2, .. };
    }
    mgr.active_scene = scene_id;
    mgr.generation += 1;
    return LoadSceneResult { ok: true, rc: 0, active_scene: mgr.active_scene, generation: mgr.generation };
}

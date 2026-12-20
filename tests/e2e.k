import std;
import game_scene from "..";

fn main() {
    var m = game_scene::SceneManager { max_scenes: 4, active_scene: -1, generation: 0, loading: false };
    let r = game_scene::load_scene(m, 2);
    assert(r.ok && r.active_scene == 2 && r.generation == 1);

    m.loading = true;
    let e = game_scene::load_scene(m, 1);
    assert(!e.ok && e.rc == 1 && m.active_scene == 2);
    assert(game_scene::scene_diagnostic(e.rc) == "scene_transition_in_progress");
    assert(game_scene::scene_diagnostic(0) == "ok");
    assert(game_scene::scene_diagnostic(1) == "scene_transition_in_progress");
    assert(game_scene::scene_diagnostic(2) == "invalid_scene_id");
    assert(game_scene::scene_diagnostic(99) == "unknown_error");
    m.loading = false;
    let cov_e2 = game_scene::load_scene(m, 9);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    print("E2E OK");
}

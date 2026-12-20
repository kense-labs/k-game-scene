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
    print("E2E OK");
}

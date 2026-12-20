import std;
import game_scene from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sid in -1..5 {
        for ld in 0..2 {
            var m = game_scene::SceneManager { max_scenes: 4, active_scene: 0, generation: 3, loading: ld == 1 };
            let res = game_scene::load_scene(m, sid);
            let exp = (ld == 0) && (sid >= 0 && sid < 4);
            let post = if exp {
                res.rc == 0 && res.active_scene == sid && res.generation == 4
            } else {
                res.rc > 0 && m.active_scene == 0 && m.generation == 3
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}

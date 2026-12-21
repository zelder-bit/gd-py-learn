# Progress

## Status
| Module | Track | Status | Started | Reviewed |
|---|---|---|---|---|
| 01 · Pong | Godot | 🟢 In progress (Lesson 06 next) | 2026-10-20 | |
| 02 · Log Analyzer CLI | Python | 🔒 Locked (unlocks after Module 1 review) | | |
| 03 · Snake | Godot | 🔒 | | |
| 04 · System Monitor TUI | Python | 🔒 | | |
| 05 · Breakout | Godot | 🔒 | | |
| 06 · Level/Data Validator | Python | 🔒 | | |
| 07+ | — | 🔒 see ROADMAP.md | | |

## Module 1 · Pong (`projects/01-pong/`)
- [x] Lesson 01 · Editor, scene tree & GDScript basics
- [x] Lesson 02 · Input & paddles
- [x] Lesson 03 · The ball: velocity & wall bounces
- [x] Lesson 04 · Paddle collisions & bounce angles
- [x] Lesson 05 · Goals, scoring & signals
- [ ] Lesson 06 · Game states & the CPU paddle
- [ ] Lesson 07 · Polish, win condition & review prep
- [ ] 🔍 Requested code review

> **How this file works:** your words are written as plain text. Notes from Claude are in quote blocks starting with 💬. Add new session entries at the bottom of each lesson's log.

---

## Lesson 01 · Editor, Scene Tree & GDScript Basics ✅

### Decisions
| Decision | Choice | My reasoning |
|---|---|---|
| Stretch mode | `canvas_items` | Set strecth to canvas so that it resizes automatically. |
| Stretch aspect | `keep` | I set the aspect to keep so that the play area doesnt get distorted. |
| Speed type | `float` (`200.0`) | |

> 💬 **Stretch mode:** `viewport` resizes automatically too. What sets `canvas_items` apart is that it **redraws at the real window resolution**, so flat shapes stay sharp instead of being a stretched image.
>
> 💬 **Aspect:** `expand` doesn't distort either; only `ignore` does. What `keep` actually gives you is a **fixed play area**: every window shape shows the same 1280×720 world, with black bars filling the extra space, so your paddle clamps and goals match what the player sees.
>
> 💬 **Speed type:** pixels-per-second values are usually floats because `× delta` gives fractional pixels anyway. `:= 200.0` infers `float`. `= float(200)` with no `:` or `:=` would have left the variable untyped.

### Session log

**2026-10-20, 10:00–10:10 PM**
- Can't find viewport window adjustment.

> 💬 It's under **Project → Project Settings → General → Display → Window**. The fastest route is to type `stretch` or `viewport` in the **Filter Settings** box. Some options only appear with **Advanced Settings** toggled on.

**2026-10-20, 10:17 PM**
- Was treating the spec section like the lesson, woops.

> 💬 Lesson layout: **Concepts** = read first. **Milestones** = what you actually *do*, in order. **Spec** = definition of done, ticked at the end. **Hints / Debugging / Docs** = for when you're stuck.

**2026-10-24, 6:06 PM**
- Set stretch and aspect. My reasoning is in the Decisions table above.

**2026-10-24, 7:28 PM**
- For this section in https://docs.godotengine.org/en/stable/getting_started/step_by_step/scripting_first_script.html - This expression, Vector2.UP.rotated(rotation) , how does this add velocity? Without the speed does it just make the icnon move up while rotating?

> 💬 `Vector2.UP.rotated(rotation)` is a **direction, not a velocity**. It's an arrow of length 1 pointing where the sprite faces:
> - `Vector2.UP` = `(0, -1)`; y grows downward on screen.
> - `.rotated(...)` turns the arrow but keeps its length at 1.
> - `* speed` stretches it to 400 px/s, which makes it a **velocity**.
> - `* delta` shrinks it to this frame's step.
>
> Without `* speed`, it moves at 1 px/s in the direction it *faces*, which keeps turning, so it effectively spins in place. Even with speed, it travels in a **circle**, because "forward" keeps rotating.
>
> **Direction × speed, kept separate** comes back in Lesson 03.
>
> **Side bug you hit:** `to_string(x)` was a **parse error**. `to_string()` is a no-argument method called *on* an object. A parse error stops the **whole script** from loading, which is why nothing moved. Use `str(x)`, or pass several arguments to `print()`.

**2026-10-24, 7:49 PM**
- "Break it on purpose" - Output seems to catch items earlier. If i attempt to run a scene with broken syntax, it shows up in the debugger panel and provides a stack trace

> 💬 The **script editor** catches parse errors earliest: a red underline and an error bar appear *as you type*, before you run anything. Output and the Debugger only see errors once the game runs, and the Debugger adds the stack trace.

**2026-10-24, 8:01 PM**
- Stretch goal: Not sure what you are asking for res:// and $NodePath. I don't see anything significantly out of the ordinary. Not exactly sure what $NodePath is, i maybe overthinking it, is it just the paths to the nodes within the scene? Like ColorRect? Not sure.

> 💬 Yes, you had it right. The point is that they're **two different trees**:
>
> | | `res://…` | `$…` |
> |---|---|---|
> | Points into | **Files on disk** in the project | **Nodes in the running scene tree** |
> | Example | `res://color_rect.gd` (top of `main.tscn`) | `$ColorRect` written in Main's script |
> | Relative to | Project root, like a chroot | **The node running the script** |
>
> Both use `/` for nesting, and `$` supports `..` too (`$"../Sibling"`). One names *files*, the other names *live objects*.

**2026-10-24, 8:59 PM**
- Local tree vs remote tree Local: Editing in the file directly Remote: Editing via the exported value in the properties tab

> 💬 You edit both in the **Inspector**. The difference is *which copy* you're editing:
> - **Local** = the scene as saved in the editor. Edits are written to `main.tscn`, **persist**, and show in `git diff`.
> - **Remote** = the live running game. Edits apply **instantly** but are **thrown away** when the game stops.
>
> Ops analogy: `sysctl -w` (running system) vs. editing `/etc/sysctl.conf` (what you boot with).

**2026-10-24, 8:59 PM**
- Timer test (you test it)

> 💬 Measured headless over 3 s: **190.0 px/s at a 60 FPS cap, 189.0 px/s at 30 FPS** (exported value 190.556). The rate holds at both frame rates, so `delta` scaling works ✅. That's about 6.7 s to cross 1280 px. Run it yourself next time; watching it hold is the point.

### Reflection

**1. Where does state live in the saved project: in the `.tscn`, the `.gd`, or `project.godot`? What would you change in each, and how would git show it?**

.gd are the scripts. .tscn files store the active scene state o that would be the answer. project.godot stores config related items. git shows them as any other code change via diffs.

> 💬 Mostly there. The sharper version is **defaults vs. overrides**:
> - `.gd` holds behaviour plus **default** values (your `200.0`).
> - `.tscn` holds the node tree plus **per-node overrides**. That's why `speed = 190.556` landed in `main.tscn` and not in the script. It's the *saved* scene; runtime state never reaches disk.
> - `project.godot` holds project-wide settings (window size, main scene).
>
> Ops analogy: a Terraform module's variable defaults vs. a `.tfvars` file. This is central to Lesson 02, where two paddle instances share one script with different controls.

**2. Explain `delta` in your own words using a rate or throughput analogy from your ops work. What breaks if you leave it out?**

delta is the time between the current frame and last frame. Its allows for variables that would be affected by frame rate to be normalized across all ranges. Ops related items would be ethernet speeds between different ports and using network tools to create policies to normalize traffic for users. If left out some users may have an advantage over other users, and in terms of Ops work, that benefit may not be needed and could be wasteful.

> 💬 The definition is right, and fairness is a good point: without `delta`, a 144 Hz monitor gets a faster paddle than a 60 Hz one. A closer analogy: `delta` is like **dividing a byte counter by the sampling interval** to get bytes/sec. Without it, your numbers depend on how often you happen to poll.

**3. What surprised you coming from JavaScript: what felt familiar, and what felt like a step backward?**

GDScript reminds me alot of python, which i have used in work / generated a lot of handy scripts. It seems more human readable than JS and more forgiving.

> 💬 GDScript was deliberately designed to resemble Python (indentation blocks, `func`/`def`-style syntax, `and`/`or`/`not`), so this carries straight into Module 2. One caution: "forgiving" mostly comes from optional typing. Keep typing everything, because that's what makes the editor catch mistakes early.

---

## Lesson 02 · Input & Paddles ✅

### Session log
- I'll pick CharacterBody2D because an example you provide says paddles LOL. But because it also has collision auto detected for I imagine it will be the easiest and it expects to be moved unlike a rigid / static one.

---

## Lesson 03 · The Ball: Velocity & Wall Bounces ✅

### Decisions
| Decision | Choice | My reasoning |
|---|---|---|
| Ball body type | `CharacterBody2D` + `move_and_collide()` | |
| Motion storage | Store velocity; `ball_direction` only builds the serve | Serve needs a direction; after that the bounce works on velocity. |

### Session log

**2026-11-21, 9:00 PM MT (2–3 hr block)**
- Plan for tonight: finish 03 (walls), then 04 and 05 core milestones only. 06–07 next session.
- Already done: ball scene, random serve angle left/right (printed to verify).
- Q: how to center the parent node onto the ColorRect?

> 💬 Do it the other way round: leave the parent alone and move the child. A ColorRect's `position` is its **top-left corner**, while a Node2D's origin is a point. Set the rect's position to minus half its size so it sits centered on the origin. Collision shapes are already centered, so the visual and the hitbox will then line up.
- Walls added. Ball hits a wall and stops.

> 💬 That's expected at this stage: `move_and_collide()` stops at the contact point and hands you back a report, and nothing changes direction until your code reads that report.
- Fixed origin points on the other objects (rects centered on their parents). Had to redo `paddle.gd` afterwards; resolved now.

- The clamp itself was fine; the work was finding the right values for its limits (`top_height`, `bottom_height`) now that the origin is the paddle's center.

> 💬 Right: same `clamp()` call, new bounds. With a centered origin each limit is the screen edge offset by half the paddle's height.
- 9:59 PM: stopped for the night (~1 hr). Next session starts at the bounce (reading list for bounce next: `move_and_collide()` return → `KinematicCollision2D.get_normal()` → `Vector2.bounce()`).

**2026-11-22**
- Bounce attempt: read the collision and called `bounce()` on `ball_velocity`, but the ball still doesn't bounce. The docs' example works, mine doesn't.

> 💬 The docs' bullet stores `velocity` as a member variable, so the bounced value is still there next frame. `ball_velocity` is a local `var` that's rebuilt from `ball_direction * speed` at the top of every frame, so the bounce gets thrown away. Bounce the thing that survives between frames.
- 2:03 PM: ball bounces off walls now (velocity moved out of the per-frame local). Milestone 4 next: 60 s bounce test + print velocity length per bounce.
- Speed stays the same on every bounce (printed length). Raised speed to 4000: still bounces, never escapes.
- Keeping `ball_direction`: it's needed in `_ready()` to build the initial serve velocity.

> 💬 Agreed it's needed, but only inside `_ready()`. That makes it a candidate for a local `var` there rather than a member variable. Your call; either is fine for Pong.
- 3:06 PM: 20+ serves, none near-vertical. Lesson 03 done.

---

## Lesson 04 · Paddle Collisions & Bounce Angles ✅

### Decisions
| Decision | Choice | My reasoning |
|---|---|---|
| Paddle vs. wall classification | Groups (set in the Node dock GUI) | Most flexible and easy to see; Godot builds other features around groups too. |
| Max bounce angle | | |

### Session log

**2026-11-22, 3:06 PM**
- Started Lesson 04.
- Milestone 1: ball already bounces off paddles with no new code; the wall bounce handles any collider.
- Milestone 2a: chose groups for classification, added via the GUI. Added on both paddle instances in Main (ctrl-select); both show the group.

> 💬 Works, but the tag lives on the *instances*, not the paddle scene. A third paddle (or a re-instanced one) wouldn't have it. Putting it in `paddle.tscn` makes "is a paddle" part of what a paddle is. Same idea as baking config into an AMI vs. setting it per-instance by hand.
- Moved the group to `paddle.tscn` (root node, listed under "Scene Groups").
- Milestone 2 done: prints "paddle" / "wall" correctly per collision, plus a hit counter for each.

> 💬 Counter bug: the wall lines run on every collision, paddle or not, so a paddle hit counts as a wall hit too and adds 2 to the total. Check that wall + paddle = total.
- Fixed: was missing the `else`. Counters add up now. Milestone 2 ✅
- 6:52 PM, Milestone 3 plan: reach into the paddle's ColorRect from the ball for its height, split it into 3 zones (up / middle / down).

> 💬 Two notes. (1) The paddle script already computes its height in `_ready()`. Asking the paddle for it beats the ball digging into the paddle's child nodes, which breaks if the paddle's node tree changes. (2) Three zones is a valid arcade design, but the spec wants the angle to be a *continuous* function of the offset (centre ≈ 0°, edges ≈ ±max). Three zones gives only 3 angles. Try it as a stepping stone if it helps, then go continuous.
- Q: why is the collision on my paddle off?

> 💬 Shapes line up in the scene files (paddle shape is only 0.5 px off-centre). Suspects: the paddle moves by setting `position` directly, which teleports it into the ball instead of being stopped by it; and the clamp runs *before* the move, so the paddle can overshoot the edge for a frame. Also spotted: the Ball instance in Main overrides `script` and has `speed = null`.
- It was the 0.5 px offset I could see.

> 💬 Cause: resizing a shape by dragging one edge handle moves its centre by half the change, and 145 is odd, so the centre lands on a half pixel. Fix: set the CollisionShape2D's Position back to (0, 0) in the Inspector; prefer even sizes (e.g. 144) so half-height is a whole pixel.
- At (0, 0) it's offset at the top instead.

> 💬 So the data matched and the *drawing* didn't: a ColorRect edge at -72.5 gets rounded to a whole pixel when drawn, the shape outline doesn't. The 0.5 was just moving the mismatch around. Real fix: even height (144) on both, offsets ±72.
- Changed paddle height to 144: shape and visual line up now. Lesson: keep sizes even, centres at 0.

**2026-11-27**
- Q: how does `ball.gd` read a variable from `paddle.gd`?

> 💬 The variable lives on the paddle *instance*, not the file. `get_collider()` returns a handle to that instance, so its member vars are a dot away. No autocomplete because the handle is typed as plain `Object`; `class_name` + a cast fixes that (stretch).
- Ball reads the paddle's height off the collider now; prints 144.

**2026-11-29**

> 💬 Logged from today's session and commits (through `83458ec`). Code was read, not run, by me.
>
> - Right-paddle zones broke the left paddle: separate `if`s, with the `else` belonging only to the last one. An `if`/`elif`/`else` chain fixed it (you confirmed in game).
> - Moved the "which side?" check into `get_left_or_right_paddle() -> String`. A rename missed one call site; searching the project for the old name catches that.
> - Added speed-up: +50 when the hitting side changes, tracked in `hit_history`. Middle hits now leave along the collision normal.
>
> **Milestones:** 1 ✅ · 2 ✅ · 3 in progress (zones give fixed angles; spec wants a continuous angle from the hit offset, with an exported max) · 4 in progress (no cap yet; the 50 isn't exported) · 5 not started · 6 not stress-tested.
>
> **Open items:**
> - `hit_history.size() > 1` skips the lookup when there is exactly one entry.
> - The Ball instance in `main.tscn` sets `speed = 150.0`, which overrides the script default of 200.
> - `paddle_consecutive` and `get_paddle_angle()` are unused.

**2026-12-06**

Collision layers (milestone 5), from my paper table, with masks as set in the editor:

| Body | Layer | Mask |
|------|-------|------|
| Ball | 1 `ball` | 2 `paddles`, 3 `walls` |
| Paddle | 2 `paddles` | 1 `ball` |
| Walls | 3 `walls` | none |

- Paper had paddle and walls masking 1 (ball). Set to none in the editor: the ball does the colliding, and a paddle masking the ball gets blocked when pushed into it.
- Negative test: unticked paddles from the ball mask, ball passed through both paddles and still bounced off walls. Restored it.

**2026-12-19**
- Ball got pinned on top of a paddle on top/bottom hits: the paddle teleported (`position +=`) into it. Paddles now move with `move_and_collide` and mask the ball, so they stop at it. This replaces the "mask none" decision above.
- Bug on the way: `delta` applied twice made the paddle crawl. Apply it once, at the call.
- Stress test passes. Lesson 04 done (`d2d3799`).
- Carried over: Ball overrides `speed`/`max_speed` in `main.tscn`; paddle clamps before moving.

---

## Lesson 05 · Goals, Scoring & Signals ✅

### Decisions
| Decision | Choice | My reasoning |
|---|---|---|
| Which goal fired | `@export_enum` side on each goal instance, sent as the signal payload | |
| Signal connections | In code, in `_ready()` | |
| Score storage | `Dictionary[String, int]` on `Main` | |
| Score signal payload | A `duplicate()` snapshot of the whole scoreboard | |
| HUD | Own scene (`hud.tscn`), `CanvasLayer` + anchored `Label`s | |
| Who waits before the re-serve | Ball (`await` inside `respawn_ball()`) | |

### Session log

**2026-12-19 / 12-20**

> 💬 Logged by Claude from this session's chat and commits (`4a6abb7` → `fe032a8`). Code was read, not run, by me.
>
> - **Milestone 1:** goal `Area2D`s replaced the side walls. Their default mask (layer 1, `ball`) means only the ball can trigger them.
> - **Milestone 2:** first attempt wired the built-in `body_entered` straight to Ball, which respawned itself. Reworked: the goal listens to its own `body_entered` and emits `goal_made(side)`; Main connects to both goals with one handler. Script moved from the instances to `goal.tscn`, and `extends Node` → `extends Area2D`.
> - **Milestone 3:** Main owns the score. Payload went from "who scored" (would force the HUD to keep its own count) → the live dictionary (passed **by reference**, so a listener could write to the real score) → a `duplicate()` snapshot.
> - **Milestone 4:** Main connects `player_scored` to the HUD's function; the HUD has no reference to Main. Hyphenated node names renamed to snake_case; labels anchored.
> - **Milestone 5:** goal → ball parked, velocity zero, ~1 s `await`, serve toward the side that conceded. Also: `respawn_ball()` resets speed to the starting value.
> - Side trip: the "Godot crash" was xfwm4 not repainting; `xfwm4 --replace` fixed it.
>
> **Carried over:**
> - The ball's `await` can wake up after a restart or state change and serve anyway. Lesson 06's state machine is the place to handle it.
> - Right paddle top-face hit uses `from_angle(+max_angle)` with no x-flip (points right/down).
> - Untyped: `server` parameter, `hit_history`, `number_of_bounces`. `hit_history` isn't reset on respawn.
> - Magic numbers: serve position `Vector2(970, 447)` and the serve angle ranges.
> - Signal declares plain `Dictionary`; the HUD handler takes `Dictionary[String, int]`.

### Reflection

**1. Draw your "who signals whom" diagram. Which arrows go *up* and which go *down*? Any that you broke?**

Items that are referencing a signal should not be looking upwards, if you are doing that via get_parent, then you are doing it wrong. Such as when we put items into main and I was initially going to put the hud to reference the signal in main, when i could just use main as a signal itself and then reference a function that lived in hud.

> 💬 Right rule, and a good example. The arrows themselves, for the record:
> - **Up (signals):** goal → Main (`goal_made`). Also goal → itself (`body_entered`).
> - **Down (calls and connects):** Main → Ball (`respawn_ball()`), Main → goals and HUD (`connect`).
> - **Main → HUD** is a signal, even though Main *could* call `$hud.update_score_board(...)` directly, since the HUD is its child. The signal costs one line and lets a second listener (sound, a log) subscribe later without touching Main. Both are legitimate.
> - **Broken, then fixed:** your first milestone 2 wiring connected the goals straight to Ball, a sideways link between siblings. The HUD `$main` connect never got committed.

**2. What bug appeared when the ball sat in the goal during the delay, and how did you stop it?**

I did not run into this.

> 💬 That's because of the order you chose: you **park the ball at centre and zero its velocity first, then wait**. The ball is never inside or moving through a goal during the delay. If you'd awaited first, the ball would keep flying through and past the goal for a second, through whatever is behind it. Your design avoided the bug instead of patching it. The leftover risk is the stale `await` noted above.

**3. How would your design change if there were four goals?**

I would need to add different serve directions, but i believe most things would work similarly.

> 💬 Serve directions, yes. Two places would **break quietly**, though:
> - Main's flip rule is `if right … else …`. A `top` goal falls into the `else` and gives player 2 a point. An `if`/`else` over two values assumes there are only two; `match` with no catch-all (or an error on unknown sides) fails loudly instead.
> - `goal_side` is an enum of `left`/`right`, and Main connects each goal by name, one line per goal. With four (or N), connecting every node in a `goal` group in a loop scales better. That's the same group tool you used for paddles.
>
> The goal scene itself wouldn't change at all, which shows the signal design is doing its job.


---

## Questions for Review
-

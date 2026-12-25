  ;; Function 11596
  ;; Public source: SkCanvas::save() | src/core/SkCanvas.cpp | match: exact
  ;; Exports: kd = pencil_canvas_save
  (func $pencil_canvas_save (type 1) (param $canvas i32) (result i32)
    (local i32)
    local.get $canvas
    local.get $canvas
    i32.load offset=2620
    local.tee 1
    i32.const 1
    i32.add
    i32.store offset=2620
    local.get $canvas
    i32.load offset=2596
    local.tee $canvas
    local.get $canvas
    i32.load offset=76
    i32.const 1
    i32.add
    i32.store offset=76
    local.get 1)

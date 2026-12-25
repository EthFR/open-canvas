  ;; Function 11628
  ;; Public source: SkCanvas::drawCircle(float, float, float, SkPaint const&) | src/core/SkCanvas.cpp | match: exact
  ;; Exports: cd = pencil_canvas_draw_circle
  (func $pencil_canvas_draw_circle (type 96) (param $canvas i32) (param $cx f32) (param $cy f32) (param $radius f32) (param $paint i32)
    (local i32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get $cy
    f32.const 0x0p+0 (;=0;)
    local.get $radius
    local.get $radius
    f32.const 0x0p+0 (;=0;)
    f32.lt
    select
    local.tee $radius
    f32.add
    local.tee 6
    local.get $cy
    local.get $radius
    f32.sub
    local.tee $cy
    local.get $cy
    local.get 6
    f32.lt
    select
    f32.store offset=12
    local.get 5
    local.get $cx
    local.get $radius
    f32.add
    local.tee 7
    local.get $cx
    local.get $radius
    f32.sub
    local.tee $cx
    local.get $cx
    local.get 7
    f32.lt
    select
    f32.store offset=8
    local.get 5
    local.get 6
    local.get $cy
    local.get $cy
    local.get 6
    f32.gt
    select
    f32.store offset=4
    local.get 5
    local.get 7
    local.get $cx
    local.get $cx
    local.get 7
    f32.gt
    select
    f32.store
    local.get $canvas
    local.get 5
    local.get $paint
    local.get $canvas
    i32.load
    i32.load offset=108
    call_indirect (type 4)
    local.get 5
    i32.const 16
    i32.add
    global.set 0)

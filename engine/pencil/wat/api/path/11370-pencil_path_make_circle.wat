  ;; Function 11370
  ;; Exports: yh = pencil_path_make_circle
  (func $pencil_path_make_circle (type 102) (param $centerX f32) (param $centerY f32) (param $radius f32) (param $direction i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 4
    local.get $centerX
    local.get $centerY
    local.get $radius
    local.get $direction
    i32.const 255
    i32.and
    call $via_path_make_circle_5683
    local.get 4)

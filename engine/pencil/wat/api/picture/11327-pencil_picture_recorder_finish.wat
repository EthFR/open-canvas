  ;; Function 11327
  ;; Exports: pi = pencil_picture_recorder_finish
  (func $pencil_picture_recorder_finish (type 1) (param $picture_recorder i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 12
    i32.add
    local.get $picture_recorder
    call $via_picture_recorder_finish_2522
    local.get 1
    i32.load offset=12
    local.get 1
    i32.const 16
    i32.add
    global.set 0)

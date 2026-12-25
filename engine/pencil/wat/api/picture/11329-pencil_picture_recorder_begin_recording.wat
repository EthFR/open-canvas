  ;; Function 11329
  ;; Exports: oi = pencil_picture_recorder_begin_recording
  (func $pencil_picture_recorder_begin_recording (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    v128.load align=4
    v128.store
    local.get 0
    local.get 2
    call $via_picture_recorder_begin_recording_2043
    local.get 2
    i32.const 16
    i32.add
    global.set 0)

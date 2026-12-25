  ;; Function 11328
  ;; Exports: qi = pencil_picture_recorder_dispose
  (func $pencil_picture_recorder_dispose (type 0) (param $picture_recorder i32)
    local.get $picture_recorder
    if  ;; label = @1
      local.get $picture_recorder
      call $via_picture_recorder_dispose_1117
      call $free
    end)

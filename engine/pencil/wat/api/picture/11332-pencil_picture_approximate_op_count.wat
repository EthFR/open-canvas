  ;; Function 11332
  ;; Exports: ui = pencil_picture_approximate_op_count
  (func $pencil_picture_approximate_op_count (type 1) (param $picture i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get $picture
    i32.load offset=32
    local.tee $picture
    if (result i32)  ;; label = @1
      local.get $picture
      i32.load offset=8
    else
      i32.const 2
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)

  ;; Function 11385
  ;; Exports: Gh = pencil_path_count_points
  (func $pencil_path_count_points (type 1) (param $path i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get $path
    i32.load
    i64.load offset=36 align=4
    i64.store offset=8 align=4
    local.get 1
    i32.load offset=12
    local.tee $path
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      call $fn_1062
      unreachable
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get $path)

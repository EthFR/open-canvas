  ;; Function 11379
  ;; Exports: Hh = pencil_path_get_point
  (func $pencil_path_get_point (type 4) (param $path i32) (param $index i32) (param $pointOut i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get $path
      i32.load
      local.tee $path
      i32.load offset=40
      local.get $index
      i32.gt_u
      if  ;; label = @2
        local.get 3
        local.get $path
        i32.load offset=36
        local.get $index
        i32.const 3
        i32.shl
        i32.add
        i64.load align=4
        i64.store offset=8 align=4
        br 1 (;@1;)
      end
      local.get 3
      i64.const 0
      i64.store offset=8 align=4
    end
    local.get $pointOut
    local.get 3
    f32.load offset=8
    f32.store
    local.get $pointOut
    local.get 3
    f32.load offset=12
    f32.store offset=4
    local.get 3
    i32.const 16
    i32.add
    global.set 0)

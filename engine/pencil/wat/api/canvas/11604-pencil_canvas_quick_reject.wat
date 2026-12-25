  ;; Function 11604
  ;; Exports: Kd = pencil_canvas_quick_reject
  (func $pencil_canvas_quick_reject (type 3) (param $canvas i32) (param $bounds i32) (result i32)
    (local f32 f32 f32 f32 f32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get $bounds
    v128.load align=4
    v128.store
    global.get 0
    i32.const 16
    i32.sub
    local.tee $bounds
    global.set 0
    local.get $bounds
    local.get $canvas
    i32.load offset=2596
    i32.const 12
    i32.add
    local.get 7
    call $fn_699
    local.get $bounds
    f32.load
    local.tee 2
    local.get 2
    f32.sub
    local.get $bounds
    f32.load offset=4
    local.tee 4
    f32.mul
    local.get $bounds
    f32.load offset=8
    local.tee 5
    f32.mul
    local.get $bounds
    f32.load offset=12
    local.tee 6
    f32.mul
    local.tee 3
    local.get 3
    f32.ne
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get $canvas
      f32.load offset=2652
      local.tee 3
      local.get 2
      local.get 2
      local.get 3
      f32.lt
      select
      local.get $canvas
      f32.load offset=2660
      local.tee 2
      local.get 5
      local.get 2
      local.get 5
      f32.lt
      select
      f32.lt
      i32.eqz
      local.get $canvas
      f32.load offset=2656
      local.tee 2
      local.get 4
      local.get 2
      local.get 4
      f32.gt
      select
      local.get $canvas
      f32.load offset=2664
      local.tee 2
      local.get 6
      local.get 2
      local.get 6
      f32.lt
      select
      f32.lt
      i32.eqz
      i32.or
    end
    local.get $bounds
    i32.const 16
    i32.add
    global.set 0
    local.get 7
    i32.const 16
    i32.add
    global.set 0)

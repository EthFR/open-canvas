  ;; Function 11497
  ;; Exports: Pf = pencil_paint_get_blend_mode
  (func $pencil_paint_get_blend_mode (type 1) (param $paint i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 8
    i32.add
    local.set 1
    block  ;; label = @1
      local.get $paint
      i32.load offset=20
      local.tee $paint
      if  ;; label = @2
        local.get 1
        local.get $paint
        local.get $paint
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1
      i32.store8 offset=4
      local.get 1
      i32.const 3
      i32.store
    end
    local.get 2
    i32.load8_u offset=12
    local.set $paint
    local.get 2
    i32.load offset=8
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    i32.const -1
    local.get $paint
    select)

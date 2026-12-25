  ;; Function 11638
  ;; Exports: _c = pencil_runtime_effect_make_blender
  (func $pencil_runtime_effect_make_blender (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 28
      i32.add
      local.get 1
      local.get 2
      call $fn_395
      local.get 3
      i32.load offset=28
      local.set 4
    end
    local.get 3
    local.get 4
    i32.store offset=24
    local.get 3
    i64.const 0
    i64.store offset=16 align=4
    local.get 3
    i64.const 0
    i64.store offset=8
    local.get 3
    i32.const 28
    i32.add
    local.get 0
    local.get 3
    i32.const 24
    i32.add
    local.get 3
    i32.const 8
    i32.add
    call $via_runtime_effect_make_blender_3364
    block  ;; label = @1
      local.get 3
      i32.load offset=24
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 1
      i32.sub
      i32.store
      local.get 1
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store
      local.get 0
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=8
        local.get 1
        call_indirect (type 2)
      end
      local.get 0
      call $free
    end
    local.get 3
    i32.load offset=28
    local.get 3
    i32.const 32
    i32.add
    global.set 0)

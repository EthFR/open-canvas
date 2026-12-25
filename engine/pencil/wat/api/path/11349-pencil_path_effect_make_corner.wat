  ;; Function 11349
  ;; Exports: ai = pencil_path_effect_make_corner
  (func $pencil_path_effect_make_corner (type 63) (param f32) (result i32)
    (local i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      f32.sub
      local.tee 3
      local.get 3
      f32.ne
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 1
      local.get 0
      f32.store offset=8
      local.get 1
      i32.const 1
      i32.store offset=4
      local.get 1
      i32.const 940996
      i32.store
    end
    local.get 2
    local.get 1
    i32.store offset=12
    local.get 2
    i32.load offset=12
    local.get 2
    i32.const 16
    i32.add
    global.set 0)

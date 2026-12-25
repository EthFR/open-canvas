  ;; Function 11279
  ;; Exports: lj = pencil_surface_make_image_from_texture
  (func $pencil_surface_make_image_from_texture (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 272
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 1)
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 6
      i32.const 32856
      i32.store offset=264
      local.get 6
      local.get 1
      i32.store offset=260
      local.get 6
      i32.const 3553
      i32.store offset=256
      local.get 6
      i32.const 0
      i32.store8 offset=268
      local.get 6
      i64.const 0
      i64.store offset=24 align=4
      local.get 6
      i64.const 0
      i64.store offset=8
      local.get 6
      i32.const 32
      i32.add
      local.tee 1
      local.get 2
      local.get 3
      i32.const 0
      local.get 6
      i32.const 256
      i32.add
      local.get 6
      i32.const 8
      i32.add
      call $fn_6092
      local.get 6
      i32.const 0
      i32.store offset=16
      local.get 6
      i32.const 20
      i32.add
      local.get 0
      local.get 1
      i32.const 1
      local.get 4
      local.get 5
      local.get 6
      i32.const 16
      i32.add
      call $fn_6227
      block  ;; label = @2
        local.get 6
        i32.load offset=16
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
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
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.store
        local.get 0
        call $free
      end
      local.get 6
      i32.load offset=20
      local.set 0
      local.get 6
      i32.const 32
      i32.add
      call $fn_1869
    end
    local.get 6
    i32.const 272
    i32.add
    global.set 0
    local.get 0)

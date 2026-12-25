  ;; Function 11276
  ;; Exports: sj = pencil_surface_make_render_target
  (func $pencil_surface_make_render_target (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 7
      i32.const 12
      i32.add
      local.tee 8
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      call $fn_3668
      local.get 7
      i32.const 8
      i32.add
      local.get 0
      i32.const 1
      local.get 8
      local.get 6
      i32.const 1
      i32.const 0
      i32.const 0
      i32.const 0
      call $fn_1413
      local.get 7
      i32.load offset=8
      local.set 0
      local.get 8
      call $fn_211
      drop
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0
    local.get 0)

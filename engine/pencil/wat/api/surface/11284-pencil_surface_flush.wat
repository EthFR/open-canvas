  ;; Function 11284
  ;; Exports: pj = pencil_surface_flush
  (func $pencil_surface_flush (type 0) (param $surface i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get $surface
      local.get $surface
      i32.load
      i32.load offset=24
      call_indirect (type 1)
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 14
      i32.add
      local.set 3
      global.get 0
      i32.const -64
      i32.add
      local.tee 1
      global.set 0
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=8
      local.get 1
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
      block  ;; label = @2
        local.get $surface
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store16 align=1
          br 1 (;@2;)
        end
        local.get $surface
        local.get $surface
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store16 align=1
          br 1 (;@2;)
        end
        local.get $surface
        i32.load offset=52
        call $fn_1593
        local.set 4
        local.get 1
        local.get 2
        i32.store offset=48
        i32.const 0
        local.set $surface
        local.get 4
        if  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.set $surface
        end
        local.get 1
        local.get $surface
        i32.store offset=60
        local.get 1
        local.get $surface
        i32.const 0
        i32.ne
        i32.store offset=56
        local.get 1
        local.get 1
        i32.const 60
        i32.add
        i32.store offset=52
        local.get 1
        local.get 1
        i64.load offset=52 align=4
        i64.store offset=8
        local.get 3
        local.get 1
        i32.const 48
        i32.add
        local.get 1
        i32.const 8
        i32.add
        local.get 1
        i32.const 16
        i32.add
        call $fn_1264
      end
      local.get 1
      i64.const 0
      i64.store offset=24
      i32.const 0
      local.set $surface
      local.get 1
      i32.const 0
      i32.store8 offset=17
      local.get 1
      i32.const 0
      i32.store8 offset=16
      block  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=60
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.const 16
        i32.add
        call $fn_1866
        local.set $surface
      end
      local.get 3
      local.get $surface
      local.get 3
      i32.load8_u
      i32.and
      i32.store8
      local.get 1
      i32.const -64
      i32.sub
      global.set 0
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)

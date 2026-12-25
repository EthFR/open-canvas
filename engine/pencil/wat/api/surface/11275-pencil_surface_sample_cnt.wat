  ;; Function 11275
  ;; Exports: kj = pencil_surface_sample_cnt
  (func $pencil_surface_sample_cnt (type 1) (param $surface i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get $surface
        i32.eqz
        br_if 0 (;@2;)
        local.get $surface
        local.get $surface
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        global.get 0
        i32.const -64
        i32.add
        local.tee 1
        global.set 0
        block  ;; label = @3
          local.get $surface
          local.get $surface
          i32.load
          i32.load offset=24
          call_indirect (type 1)
          local.tee 3
          local.get 3
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          i32.store offset=44
          i32.const 0
          local.set 3
          local.get $surface
          i32.load offset=52
          call $fn_1593
          local.tee 5
          if  ;; label = @4
            local.get 5
            local.get 5
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            local.set 3
          end
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=24 align=8
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 1
          local.get 3
          i32.store offset=60
          local.get 1
          local.get 3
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
          i64.store
          local.get 1
          i32.const 50
          i32.add
          local.get 1
          i32.const 44
          i32.add
          local.get 1
          local.get 1
          i32.const 8
          i32.add
          call $fn_1264
          local.get 1
          i32.load8_u offset=50
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get $surface
          i32.load offset=52
          call $fn_1593
          local.tee $surface
          local.get $surface
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load offset=8
          local.tee $surface
          i32.eqz
          br_if 0 (;@3;)
          local.get $surface
          local.get $surface
          i32.load
          i32.load offset=56
          call_indirect (type 1)
          local.set 4
        end
        local.get 1
        i32.const -64
        i32.sub
        global.set 0
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.store8 offset=200
      local.get 2
      i32.const 5
      i32.store offset=20
      local.get 2
      i32.const 0
      i32.store16
    end
    local.get 2
    i32.load8_u
    local.set $surface
    local.get 2
    i32.load offset=12
    local.get 2
    i32.load8_u offset=200
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.const 24
      i32.add
      local.get 2
      i32.load offset=24
      i32.load
      call_indirect (type 1)
      drop
    end
    local.get 2
    i32.const 0
    i32.store8 offset=200
    local.get 2
    i32.const 208
    i32.add
    global.set 0
    i32.const 0
    local.get $surface
    select)

  ;; Function 11309
  ;; Exports: Ji = pencil_shader_make_sweep_gradient
  (func $pencil_shader_make_sweep_gradient (type 262) (param f32 f32 i32 i32 i32 i32 i32 f32 f32 i32) (result i32)
    (local i32 i32 i64 v128)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
            call $fn_631
            unreachable
          end
          local.get 3
          i32.const 268435455
          i32.ge_u
          br_if 2 (;@1;)
        end
        local.get 10
        i32.const 0
        i32.store16 offset=105 align=1
        local.get 10
        local.get 5
        i32.store offset=100
        local.get 10
        i32.const 0
        i32.store offset=96
        local.get 10
        local.get 9
        i32.const 1
        i32.and
        i32.store8 offset=104
        local.get 10
        local.get 3
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.tee 12
        local.get 2
        i64.extend_i32_u
        i64.or
        i64.store offset=80
        local.get 10
        local.get 12
        local.get 4
        i64.extend_i32_u
        i64.or
        i64.const 0
        local.get 4
        select
        i64.store offset=88
        local.get 10
        i64.const 69784829952
        i64.store offset=64
        local.get 10
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=48
        local.get 10
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=32
        local.get 10
        local.get 1
        f32.store offset=24
        local.get 10
        local.get 0
        f32.store offset=20
        local.get 6
        if  ;; label = @3
          local.get 6
          f32.load offset=32
          local.set 0
          local.get 10
          local.get 6
          v128.load align=4
          v128.store offset=32
          local.get 6
          v128.load offset=16 align=4
          local.set 13
          local.get 10
          i32.const 128
          i32.store offset=68
          local.get 10
          local.get 0
          f32.store offset=64
          local.get 10
          local.get 13
          v128.store offset=48
          local.get 10
          i32.const 32
          i32.add
          local.set 11
        end
        local.get 10
        local.get 10
        i64.load offset=20 align=4
        i64.store offset=8
        local.get 10
        i32.const 28
        i32.add
        local.get 10
        i32.const 8
        i32.add
        local.get 7
        local.get 8
        local.get 10
        i32.const 80
        i32.add
        local.get 11
        call $via_shader_make_sweep_gradient_2579
        local.get 10
        i32.load offset=28
        block  ;; label = @3
          local.get 10
          i32.load offset=96
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          local.tee 4
          i32.const 1
          i32.sub
          i32.store
          local.get 4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.store
          local.get 2
          call $free
        end
        local.get 10
        i32.const 112
        i32.add
        global.set 0
        return
      end
      call $fn_1062
      unreachable
    end
    call $fn_613
    unreachable)

  ;; Function 11311
  ;; Exports: Hi = pencil_shader_make_linear_gradient
  (func $pencil_shader_make_linear_gradient (type 264) (param f32 f32 f32 f32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i64 v128)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    local.get 3
    f32.store offset=108
    local.get 10
    local.get 2
    f32.store offset=104
    local.get 10
    local.get 1
    f32.store offset=100
    local.get 10
    local.get 0
    f32.store offset=96
    block  ;; label = @1
      local.get 5
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.eqz
            br_if 1 (;@3;)
            call $fn_631
            unreachable
          end
          local.get 5
          i32.const 268435455
          i32.ge_u
          br_if 2 (;@1;)
        end
        local.get 10
        i32.const 0
        i32.store16 offset=89 align=1
        local.get 10
        local.get 7
        i32.store offset=84
        local.get 10
        i32.const 0
        i32.store offset=80
        local.get 10
        local.get 9
        i32.const 1
        i32.and
        i32.store8 offset=88
        local.get 10
        local.get 5
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.tee 11
        local.get 4
        i64.extend_i32_u
        i64.or
        i64.store offset=64
        local.get 10
        local.get 11
        local.get 6
        i64.extend_i32_u
        i64.or
        i64.const 0
        local.get 6
        select
        i64.store offset=72
        local.get 10
        i64.const 69784829952
        i64.store offset=48
        local.get 10
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=32
        local.get 10
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 10
        i32.const 12
        i32.add
        local.get 10
        i32.const 96
        i32.add
        local.get 10
        i32.const -64
        i32.sub
        local.get 8
        if (result i32)  ;; label = @3
          local.get 8
          f32.load offset=32
          local.set 0
          local.get 10
          local.get 8
          v128.load align=4
          v128.store offset=16
          local.get 8
          v128.load offset=16 align=4
          local.set 12
          local.get 10
          i32.const 128
          i32.store offset=52
          local.get 10
          local.get 0
          f32.store offset=48
          local.get 10
          local.get 12
          v128.store offset=32
          local.get 10
          i32.const 16
          i32.add
        else
          i32.const 0
        end
        call $via_shader_make_linear_gradient_3449
        local.get 10
        i32.load offset=12
        block  ;; label = @3
          local.get 10
          i32.load offset=80
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load
          local.tee 6
          i32.const 1
          i32.sub
          i32.store
          local.get 6
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.const 1
          i32.store
          local.get 4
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

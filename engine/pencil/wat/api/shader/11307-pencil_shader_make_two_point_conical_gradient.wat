  ;; Function 11307
  ;; Exports: Li = pencil_shader_make_two_point_conical_gradient
  (func $pencil_shader_make_two_point_conical_gradient (type 261) (param f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64 v128)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      local.get 7
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.eqz
            br_if 1 (;@3;)
            call $fn_631
            unreachable
          end
          local.get 7
          i32.const 268435455
          i32.ge_u
          br_if 2 (;@1;)
        end
        local.get 12
        i32.const 0
        i32.store16 offset=121 align=1
        local.get 12
        local.get 9
        i32.store offset=116
        local.get 12
        i32.const 0
        i32.store offset=112
        local.get 12
        local.get 11
        i32.const 1
        i32.and
        i32.store8 offset=120
        local.get 12
        local.get 7
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.tee 14
        local.get 6
        i64.extend_i32_u
        i64.or
        i64.store offset=96
        local.get 12
        local.get 14
        local.get 8
        i64.extend_i32_u
        i64.or
        i64.const 0
        local.get 8
        select
        i64.store offset=104
        local.get 12
        i64.const 69784829952
        i64.store offset=80
        local.get 12
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=64
        local.get 12
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=48
        local.get 12
        local.get 1
        f32.store offset=40
        local.get 12
        local.get 0
        f32.store offset=36
        local.get 12
        local.get 4
        f32.store offset=32
        local.get 12
        local.get 3
        f32.store offset=28
        local.get 10
        if  ;; label = @3
          local.get 10
          f32.load offset=32
          local.set 0
          local.get 12
          local.get 10
          v128.load align=4
          v128.store offset=48
          local.get 10
          v128.load offset=16 align=4
          local.set 15
          local.get 12
          i32.const 128
          i32.store offset=84
          local.get 12
          local.get 0
          f32.store offset=80
          local.get 12
          local.get 15
          v128.store offset=64
          local.get 12
          i32.const 48
          i32.add
          local.set 13
        end
        local.get 12
        local.get 12
        i64.load offset=36 align=4
        i64.store offset=16
        local.get 12
        local.get 12
        i64.load offset=28 align=4
        i64.store offset=8
        local.get 12
        i32.const 44
        i32.add
        local.get 12
        i32.const 16
        i32.add
        local.get 2
        local.get 12
        i32.const 8
        i32.add
        local.get 5
        local.get 12
        i32.const 96
        i32.add
        local.get 13
        call $via_shader_make_two_point_conical_gradient_3448
        local.get 12
        i32.load offset=44
        block  ;; label = @3
          local.get 12
          i32.load offset=112
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 6
          i32.load
          local.tee 8
          i32.const 1
          i32.sub
          i32.store
          local.get 8
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          i32.const 1
          i32.store
          local.get 6
          call $free
        end
        local.get 12
        i32.const 128
        i32.add
        global.set 0
        return
      end
      call $fn_1062
      unreachable
    end
    call $fn_613
    unreachable)

  ;; Function 11236
  ;; Exports: ck = pencil_typeface_get_variation_design_parameters
  (func $pencil_typeface_get_variation_design_parameters (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.le_s
        if  ;; label = @3
          i32.const 0
          local.set 1
          br 1 (;@2;)
        end
        i32.const -1
        local.get 1
        i64.extend_i32_u
        i64.const 20
        i64.mul
        local.tee 9
        i32.wrap_i64
        local.tee 4
        local.get 9
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        select
        call $allocate_or_abort_207
        local.tee 6
        local.set 3
        local.get 4
        i32.const 20
        i32.sub
        local.tee 4
        i32.const 20
        i32.div_u
        i32.const 1
        i32.add
        i32.const 7
        i32.and
        local.tee 7
        if  ;; label = @3
          loop  ;; label = @4
            local.get 3
            i32.const 0
            i32.store16 offset=16
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 3
            i32.const 20
            i32.add
            local.set 3
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 140
        i32.ge_u
        if  ;; label = @3
          local.get 6
          local.get 1
          i32.const 20
          i32.mul
          i32.add
          local.set 4
          loop  ;; label = @4
            local.get 3
            i32.const 0
            i32.store16 offset=16
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=20 align=4
            local.get 3
            i32.const 0
            i32.store16 offset=36
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=40 align=4
            local.get 3
            i32.const 0
            i32.store16 offset=56
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=60 align=4
            local.get 3
            i32.const 0
            i32.store16 offset=76
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=80 align=4
            local.get 3
            i32.const 0
            i32.store16 offset=96
            local.get 3
            i32.const 0
            i32.store16 offset=116
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=100 align=4
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=120 align=4
            local.get 3
            i32.const 0
            i32.store16 offset=136
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=140 align=4
            local.get 3
            i32.const 0
            i32.store16 offset=156
            local.get 3
            i32.const 160
            i32.add
            local.tee 3
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 6
        i32.store offset=8
        local.get 5
        local.get 1
        i32.store offset=12
        local.get 1
        i32.const 214748364
        i32.ge_u
        br_if 1 (;@1;)
        local.get 5
        local.get 5
        i64.load offset=8 align=4
        i64.store
        local.get 0
        local.get 5
        call $fn_5497
        local.tee 0
        local.get 1
        local.get 0
        local.get 1
        i32.lt_s
        select
        local.set 1
        local.get 0
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 2
            local.get 3
            i32.const 20
            i32.mul
            local.tee 4
            i32.add
            local.tee 0
            local.get 4
            local.get 6
            i32.add
            local.tee 4
            i32.load
            i32.store
            local.get 0
            local.get 4
            f32.load offset=4
            f32.store offset=4
            local.get 0
            local.get 4
            f32.load offset=8
            f32.store offset=8
            local.get 0
            local.get 4
            f32.load offset=12
            f32.store offset=12
            local.get 0
            f32.const 0x1p+0 (;=1;)
            f32.const 0x0p+0 (;=0;)
            local.get 4
            i32.load16_u offset=16
            i32.const 1
            i32.and
            select
            f32.store offset=16
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        call $free
      end
      local.get 5
      i32.const 16
      i32.add
      global.set 0
      local.get 1
      return
    end
    call $fn_613
    unreachable)

  ;; Function 400
  ;; Public source: FT_MulDiv | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_400 (type 5) (param i32 i32 i32) (result i32)
    (local i64 i64 i32)
    i64.const 0
    local.get 2
    i64.extend_i32_s
    local.tee 3
    i64.sub
    local.get 3
    local.get 2
    i32.const 0
    i32.lt_s
    local.tee 5
    select
    local.tee 3
    i64.eqz
    if (result i32)  ;; label = @1
      i32.const 2147483647
    else
      i64.const 0
      local.get 1
      i64.extend_i32_s
      local.tee 4
      i64.sub
      local.get 4
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i64.const 0
      local.get 0
      i64.extend_i32_s
      local.tee 4
      i64.sub
      local.get 4
      local.get 0
      i32.const 0
      i32.lt_s
      select
      i64.mul
      local.get 3
      i64.const 1
      i64.shr_u
      i64.add
      local.get 3
      i64.div_u
      i32.wrap_i64
    end
    i32.const 0
    i32.const 0
    local.get 0
    i32.const 31
    i32.shr_s
    i32.const 1
    i32.or
    local.tee 0
    i32.sub
    local.get 0
    local.get 1
    i32.const 0
    i32.lt_s
    select
    local.tee 0
    i32.sub
    local.get 0
    local.get 5
    select
    i32.mul)
  ;; Function 401
  ;; Public source: utext_next32 | third_party/externals/icu/source/common/utext.cpp | match: close
  (func $fn_401 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=40
    local.tee 1
    local.get 0
    i32.load offset=44
    i32.ge_s
    if  ;; label = @1
      local.get 0
      local.get 0
      i64.load offset=16
      i32.const 1
      local.get 0
      i32.load offset=52
      i32.load offset=24
      call_indirect (type 35)
      i32.eqz
      if  ;; label = @2
        i32.const -1
        return
      end
      local.get 0
      i32.load offset=40
      local.set 1
    end
    local.get 0
    local.get 1
    i32.const 1
    i32.add
    local.tee 2
    i32.store offset=40
    block  ;; label = @1
      local.get 0
      i32.load offset=48
      local.tee 3
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 1
      i32.const 64512
      i32.and
      i32.const 55296
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=44
      local.get 2
      i32.le_s
      if  ;; label = @2
        local.get 0
        local.get 0
        i64.load offset=16
        i32.const 1
        local.get 0
        i32.load offset=52
        i32.load offset=24
        call_indirect (type 35)
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=48
        local.set 3
        local.get 0
        i32.load offset=40
        local.set 2
      end
      local.get 3
      local.get 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 3
      i32.const 64512
      i32.and
      i32.const 56320
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 1
      i32.add
      i32.store offset=40
      local.get 1
      i32.const 10
      i32.shl
      local.get 3
      i32.add
      i32.const 56613888
      i32.sub
      local.set 1
    end
    local.get 1)
  ;; Function 402
  ;; Public source: SkSL::RP::Builder::binary_op(SkSL::RP::BuilderOp, int) | src/sksl/codegen/SkSLRasterPipelineBuilder.cpp | match: exact
  (func $fn_402 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.get 4
          i32.const 5
          i32.shl
          i32.add
          local.tee 4
          i32.const 4
          i32.sub
          i32.load
          local.tee 6
          local.get 0
          i32.load offset=20
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.const 32
          i32.sub
          i32.load
          i32.const 537
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.const 20
          i32.sub
          i32.load
          local.get 2
          i32.lt_s
          br_if 0 (;@3;)
          local.get 4
          i32.const 16
          i32.sub
          i32.load
          local.set 4
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 1
              i32.sub
              local.tee 5
              i32.const 261
              i32.eq
              if  ;; label = @6
                i32.const 261
                local.set 5
                br 1 (;@5;)
              end
              local.get 2
              i32.const 2
              i32.gt_s
              br_if 2 (;@3;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.const 368
                  i32.sub
                  br_table 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 1 (;@6;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 0 (;@7;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 4 (;@3;) 5 (;@2;) 3 (;@4;)
                end
                i32.const 384
                i32.const 373
                local.get 4
                i32.const -2147483648
                i32.eq
                select
                local.set 5
                i32.const 0
                local.get 4
                i32.sub
                local.set 4
                br 1 (;@5;)
              end
              local.get 4
              i32.const -2147483648
              i32.xor
              local.set 4
              i32.const 367
              local.set 5
            end
            local.get 1
            local.get 5
            i32.eq
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 1
          i32.const 273
          i32.eq
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.const 262
          i32.sub
          br_table 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;)
        end
        local.get 3
        i32.const 0
        i32.store offset=24
        local.get 3
        i64.const 0
        i64.store offset=16 align=4
        local.get 3
        local.get 2
        i32.store offset=12
        local.get 3
        i64.const -1
        i64.store offset=4 align=4
        local.get 3
        local.get 1
        i32.store
        local.get 3
        local.get 0
        i32.load offset=20
        i32.store offset=28
        local.get 0
        local.get 3
        call $fn_337
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      local.get 6
      call $fn_441
      local.get 3
      i64.const 0
      i64.store offset=20 align=4
      local.get 3
      local.get 4
      i32.store offset=16
      local.get 3
      local.get 2
      i32.store offset=12
      local.get 3
      i64.const -1
      i64.store offset=4 align=4
      local.get 3
      local.get 5
      i32.store
      local.get 3
      local.get 0
      i32.load offset=20
      i32.store offset=28
      local.get 0
      local.get 3
      call $fn_337
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 403
  ;; Public source: skia_private::TArray<SkSL::Type const*, true>::push_back(SkSL::Type const*&&) | src/sksl/ir/SkSLFunctionDeclaration.cpp | match: exact
  (func $fn_403 (type 2) (param i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 1
        i32.load
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1073741823
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 3
      i64.const 1073741823
      i64.store offset=24
      local.get 3
      i32.const 4
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 2
      i32.const 1
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 0
      i32.load offset=4
      i32.const 2
      i32.shl
      local.tee 2
      local.get 3
      i32.load offset=8
      i32.add
      local.get 1
      i32.load
      i32.store
      local.get 3
      i64.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 2
        i32.eqz
        local.tee 1
        br_if 0 (;@2;)
        local.get 1
        br_if 0 (;@2;)
        local.get 4
        i32.wrap_i64
        local.get 0
        i32.load
        local.get 2
        memory.copy
      end
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 4
      i64.store32
      local.get 0
      local.get 4
      i64.const 33
      i64.shr_u
      i32.wrap_i64
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.set 2
    end
    local.get 0
    local.get 2
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 404
  ;; Public source: expf | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_404 (type 52) (param f32) (result f32)
    (local f64 f64 i32 i64)
    block (result f32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.reinterpret_f32
        i32.const 20
        i32.shr_u
        i32.const 2047
        i32.and
        local.tee 3
        i32.const 1067
        i32.lt_u
        br_if 0 (;@2;)
        f32.const 0x0p+0 (;=0;)
        local.get 0
        f32.const -inf (;=-inf;)
        f32.eq
        br_if 1 (;@1;)
        drop
        local.get 3
        i32.const 2040
        i32.ge_u
        if  ;; label = @3
          local.get 0
          local.get 0
          f32.add
          return
        end
        local.get 0
        f32.const 0x1.62e42ep+6 (;=88.7228;)
        f32.gt
        if  ;; label = @3
          global.get 0
          i32.const 16
          i32.sub
          local.tee 3
          f32.const 0x1p+97 (;=1.58456e+29;)
          f32.store offset=12
          local.get 3
          f32.load offset=12
          f32.const 0x1p+97 (;=1.58456e+29;)
          f32.mul
          return
        end
        local.get 0
        f32.const -0x1.9fe368p+6 (;=-103.972;)
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        global.get 0
        i32.const 16
        i32.sub
        local.tee 3
        f32.const 0x1p-95 (;=2.52435e-29;)
        f32.store offset=12
        local.get 3
        f32.load offset=12
        f32.const 0x1p-95 (;=2.52435e-29;)
        f32.mul
        return
      end
      i32.const 879560
      f64.load
      i32.const 879552
      f64.load
      local.get 0
      f64.promote_f32
      f64.mul
      local.tee 1
      local.get 1
      i32.const 879544
      f64.load
      local.tee 1
      f64.add
      local.tee 2
      local.get 1
      f64.sub
      f64.sub
      local.tee 1
      f64.mul
      i32.const 879568
      f64.load
      f64.add
      local.get 1
      local.get 1
      f64.mul
      f64.mul
      i32.const 879576
      f64.load
      local.get 1
      f64.mul
      f64.const 0x1p+0 (;=1;)
      f64.add
      f64.add
      local.get 2
      i64.reinterpret_f64
      local.tee 4
      i64.const 47
      i64.shl
      local.get 4
      i32.wrap_i64
      i32.const 31
      i32.and
      i32.const 3
      i32.shl
      i64.load offset=879256
      i64.add
      f64.reinterpret_i64
      f64.mul
      f32.demote_f64
    end)
  ;; Function 405
  ;; Public source: icu::UnicodeSet::contains(int) const | third_party/externals/icu/source/common/uniset.cpp | match: exact
  ;; Initial table slot: 3939
  (func $fn_405 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=48
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.const 4
          i32.add
          local.set 0
          local.get 2
          i32.load offset=28
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 2
      local.get 1
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 3)
      return
    end
    i32.const 0
    local.set 2
    local.get 1
    i32.const 1114111
    i32.le_s
    if (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=8
        local.tee 4
        i32.load
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.const 1
        i32.sub
        local.set 3
        local.get 0
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 2
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        local.get 4
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        i32.load
        i32.ge_s
        br_if 0 (;@2;)
        local.get 3
        i32.const 1
        i32.shr_u
        local.set 2
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 0
          local.get 2
          local.get 1
          local.get 4
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.lt_s
          local.tee 5
          select
          local.tee 0
          local.get 0
          local.get 2
          local.get 3
          local.get 5
          select
          local.tee 3
          i32.add
          i32.const 1
          i32.shr_u
          local.tee 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 1
      i32.and
    else
      i32.const 0
    end)
  ;; Function 406
  (func $fn_406 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 f64 f64 f64 f64 f64 f64 f64)
    local.get 1
    i32.load offset=36
    local.tee 21
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 1
      local.get 1
      call $fn_252
      local.tee 21
      i32.store offset=36
    end
    local.get 2
    i32.load offset=36
    local.tee 22
    i32.const 128
    i32.and
    if (result i32)  ;; label = @1
      local.get 2
      local.get 2
      call $fn_252
      local.tee 22
      i32.store offset=36
      local.get 1
      i32.load offset=36
    else
      local.get 21
    end
    i32.const 143
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 2
      v128.load align=4
      v128.store align=4
      local.get 0
      local.get 2
      i64.load offset=32 align=4
      i64.store offset=32 align=4
      local.get 0
      local.get 2
      v128.load offset=16 align=4
      v128.store offset=16 align=4
      return
    end
    local.get 22
    i32.const 143
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 0
      local.get 1
      i64.load offset=32 align=4
      i64.store offset=32 align=4
      local.get 0
      local.get 1
      v128.load offset=16 align=4
      v128.store offset=16 align=4
      return
    end
    local.get 21
    local.get 22
    i32.or
    local.tee 21
    i32.const 12
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 1
      f32.load offset=8
      local.set 8
      local.get 2
      f32.load offset=8
      local.set 9
      local.get 1
      f32.load offset=20
      local.set 10
      local.get 2
      f32.load offset=20
      local.set 4
      local.get 2
      f32.load
      local.set 5
      local.get 1
      f32.load
      local.set 3
      local.get 2
      f32.load offset=16
      local.set 6
      local.get 1
      f32.load offset=16
      local.set 7
      local.get 0
      i32.const 1065353216
      i32.store offset=32
      local.get 0
      i64.const 0
      i64.store offset=24 align=4
      local.get 0
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      local.get 7
      local.get 6
      f32.mul
      local.tee 6
      f32.store offset=16
      local.get 0
      local.get 3
      local.get 5
      f32.mul
      local.tee 5
      f32.store
      local.get 0
      local.get 10
      local.get 7
      local.get 4
      f32.mul
      f32.add
      local.tee 7
      f32.store offset=20
      local.get 0
      local.get 8
      local.get 3
      local.get 9
      f32.mul
      f32.add
      local.tee 3
      f32.store offset=8
      local.get 0
      local.get 3
      f32.const 0x0p+0 (;=0;)
      f32.ne
      local.get 7
      f32.const 0x0p+0 (;=0;)
      f32.ne
      i32.or
      i32.const 2
      i32.const 2
      i32.const 0
      local.get 6
      f32.const 0x1p+0 (;=1;)
      f32.ne
      select
      local.get 5
      f32.const 0x1p+0 (;=1;)
      f32.ne
      select
      i32.or
      local.tee 0
      i32.const 16
      i32.or
      local.get 0
      local.get 6
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      local.get 0
      local.get 5
      f32.const 0x0p+0 (;=0;)
      f32.ne
      select
      i32.store offset=36
      return
    end
    local.get 2
    f32.load
    local.set 3
    local.get 1
    f32.load
    local.set 7
    local.get 0
    block (result i32)  ;; label = @1
      local.get 21
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 2
        f32.load offset=8
        local.tee 6
        local.get 1
        f32.load offset=24
        local.tee 5
        f32.mul
        local.get 2
        f32.load offset=20
        local.tee 8
        local.get 1
        f32.load offset=28
        local.tee 9
        f32.mul
        f32.add
        local.get 2
        f32.load offset=32
        local.tee 10
        local.get 1
        f32.load offset=32
        local.tee 4
        f32.mul
        f32.add
        local.set 12
        local.get 2
        f32.load offset=4
        local.tee 11
        local.get 5
        f32.mul
        local.get 2
        f32.load offset=16
        local.tee 13
        local.get 9
        f32.mul
        f32.add
        local.get 2
        f32.load offset=28
        local.tee 14
        local.get 4
        f32.mul
        f32.add
        local.set 19
        local.get 3
        local.get 5
        f32.mul
        local.get 2
        f32.load offset=12
        local.tee 5
        local.get 9
        f32.mul
        f32.add
        local.get 2
        f32.load offset=24
        local.tee 9
        local.get 4
        f32.mul
        f32.add
        local.set 20
        local.get 6
        local.get 1
        f32.load offset=12
        local.tee 4
        f32.mul
        local.get 8
        local.get 1
        f32.load offset=16
        local.tee 15
        f32.mul
        f32.add
        local.get 10
        local.get 1
        f32.load offset=20
        local.tee 16
        f32.mul
        f32.add
        local.set 17
        local.get 11
        local.get 4
        f32.mul
        local.get 13
        local.get 15
        f32.mul
        f32.add
        local.get 14
        local.get 16
        f32.mul
        f32.add
        local.set 18
        local.get 3
        local.get 4
        f32.mul
        local.get 5
        local.get 15
        f32.mul
        f32.add
        local.get 9
        local.get 16
        f32.mul
        f32.add
        local.set 4
        local.get 7
        local.get 6
        f32.mul
        local.get 1
        f32.load offset=4
        local.tee 6
        local.get 8
        f32.mul
        f32.add
        local.get 1
        f32.load offset=8
        local.tee 8
        local.get 10
        f32.mul
        f32.add
        local.set 10
        local.get 7
        local.get 11
        f32.mul
        local.get 6
        local.get 13
        f32.mul
        f32.add
        local.get 8
        local.get 14
        f32.mul
        f32.add
        local.set 11
        local.get 7
        local.get 3
        f32.mul
        local.get 6
        local.get 5
        f32.mul
        f32.add
        local.get 8
        local.get 9
        f32.mul
        f32.add
        local.set 3
        i32.const 128
        br 1 (;@1;)
      end
      local.get 1
      f32.load offset=20
      local.get 2
      f32.load offset=8
      f64.promote_f32
      local.tee 23
      local.get 1
      f32.load offset=12
      f64.promote_f32
      local.tee 24
      f64.mul
      local.get 2
      f32.load offset=20
      f64.promote_f32
      local.tee 25
      local.get 1
      f32.load offset=16
      f64.promote_f32
      local.tee 26
      f64.mul
      f64.add
      f32.demote_f64
      f32.add
      local.set 17
      local.get 1
      f32.load offset=8
      local.get 7
      f64.promote_f32
      local.tee 27
      local.get 23
      f64.mul
      local.get 1
      f32.load offset=4
      f64.promote_f32
      local.tee 23
      local.get 25
      f64.mul
      f64.add
      f32.demote_f64
      f32.add
      local.set 10
      local.get 2
      f32.load offset=4
      f64.promote_f32
      local.tee 25
      local.get 24
      f64.mul
      local.get 2
      f32.load offset=16
      f64.promote_f32
      local.tee 28
      local.get 26
      f64.mul
      f64.add
      f32.demote_f64
      local.set 18
      local.get 3
      f64.promote_f32
      local.tee 29
      local.get 24
      f64.mul
      local.get 2
      f32.load offset=12
      f64.promote_f32
      local.tee 24
      local.get 26
      f64.mul
      f64.add
      f32.demote_f64
      local.set 4
      local.get 27
      local.get 25
      f64.mul
      local.get 23
      local.get 28
      f64.mul
      f64.add
      f32.demote_f64
      local.set 11
      local.get 27
      local.get 29
      f64.mul
      local.get 23
      local.get 24
      f64.mul
      f64.add
      f32.demote_f64
      local.set 3
      f32.const 0x1p+0 (;=1;)
      local.set 12
      i32.const 192
    end
    i32.store offset=36
    local.get 0
    local.get 12
    f32.store offset=32
    local.get 0
    local.get 19
    f32.store offset=28
    local.get 0
    local.get 20
    f32.store offset=24
    local.get 0
    local.get 17
    f32.store offset=20
    local.get 0
    local.get 18
    f32.store offset=16
    local.get 0
    local.get 4
    f32.store offset=12
    local.get 0
    local.get 10
    f32.store offset=8
    local.get 0
    local.get 11
    f32.store offset=4
    local.get 0
    local.get 3
    f32.store)
  ;; Function 407
  ;; Direct callers in the API: pencil_color_filter_make_compose, pencil_color_filter_make_lerp, pencil_font_collection_set_default_font_manager, pencil_font_collection_set_dynamic_font_manager, pencil_font_dispose, pencil_font_make, pencil_font_set_typeface, pencil_image_encode_to_bytes ...
  (func $fn_407 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 106760
    i32.store offset=8
    local.get 0
    i32.const 73
    i32.store offset=4
    local.get 0
    i32.const 56233
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 408
  ;; Public source: skia_private::TArray<float, true>::push_back_raw(int) | modules/skparagraph/src/Decorations.cpp (shared by several files) | match: exact
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $fn_408 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.sub
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 4
        br 1 (;@1;)
      end
      i32.const 1073741823
      local.get 2
      i32.sub
      local.get 1
      i32.lt_s
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 3
      i64.const 1073741823
      i64.store offset=24
      local.get 3
      i32.const 4
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 1
      local.get 2
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 3
      i32.load offset=12
      local.set 5
      local.get 3
      i32.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 2
        i32.shl
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load
        local.get 2
        memory.copy
      end
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 4
      i32.store
      local.get 0
      local.get 5
      i32.const 1
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.set 2
    end
    local.get 0
    local.get 1
    local.get 2
    i32.add
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 4
    local.get 2
    i32.const 2
    i32.shl
    i32.add)
  ;; Function 409
  ;; Public source: umtx_lock | third_party/externals/icu/source/common/umutex.cpp | match: likely
  (func $fn_409 (type 0) (param i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 1856512
      local.get 0
      select
      local.tee 0
      i32.atomic.load offset=24
      br_if 0 (;@1;)
      local.get 0
      i32.atomic.load offset=24
      br_if 0 (;@1;)
      i32.const 1856436
      i32.atomic.load
      i32.const -1
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.const 3758
        i32.store offset=12
        local.get 1
        local.get 1
        i32.const 12
        i32.add
        i32.store offset=8
        i32.const 1856436
        local.get 1
        i32.const 8
        i32.add
        i32.const 3759
        call $fn_3652
      end
      i32.const 1856424
      i32.load
      drop
      local.get 0
      i32.atomic.load offset=24
      i32.eqz
      if  ;; label = @2
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i64.const 0
        i64.store offset=16 align=4
        local.get 0
        local.get 0
        i32.atomic.store offset=24
        local.get 0
        i32.atomic.load offset=24
        drop
        local.get 0
        i32.const 1856428
        i32.load
        i32.store offset=28
        i32.const 1856428
        local.get 0
        i32.store
      end
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 410
  ;; Public source: SkBlitter::~SkBlitter() | match: likely
  ;; Initial table slot: 1026
  (func $fn_410 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 913508
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 411
  ;; Public source: std::__2::istreambuf_iterator<char, std::__2::char_traits<char>>::equal[abi:nn190106](std::__2::istreambuf_iterator<char, std::__2::char_traits<char>> const&) const | match: exact
  (func $fn_411 (type 3) (param i32 i32) (result i32)
    local.get 0
    call $fn_5982
    local.get 1
    call $fn_5982
    i32.xor
    i32.const 1
    i32.xor)
  ;; Function 412
  ;; Public source: SkPoint::normalize() | src/core/SkPoint.cpp | match: exact
  (func $fn_412 (type 1) (param i32) (result i32)
    (local f32 f32 f32 f32 i32 f64 f64 f64)
    local.get 0
    block (result f32)  ;; label = @1
      f32.const 0x0p+0 (;=0;)
      f64.const 0x1p+0 (;=1;)
      local.get 0
      f32.load
      f64.promote_f32
      local.tee 6
      local.get 6
      f64.mul
      local.get 0
      f32.load offset=4
      f64.promote_f32
      local.tee 7
      local.get 7
      f64.mul
      f64.add
      f64.sqrt
      f64.div
      local.tee 8
      local.get 6
      f64.mul
      f32.demote_f64
      local.tee 1
      local.get 1
      f32.sub
      local.get 8
      local.get 7
      f64.mul
      f32.demote_f64
      local.tee 3
      f32.mul
      local.tee 4
      local.get 4
      f32.ne
      br_if 0 (;@1;)
      drop
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.eq
      if  ;; label = @2
        f32.const 0x0p+0 (;=0;)
        local.get 3
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
      local.set 5
      local.get 1
      local.set 2
      local.get 3
    end
    f32.store offset=4
    local.get 0
    local.get 2
    f32.store
    local.get 5)
  ;; Function 413
  ;; Public source: ft_black_reset | third_party/externals/freetype/src/raster/raster.c | match: exact
  ;; Initial table slot: 77, 1064, 1104, 1146, 1420, 1450, 1945, 1965, 1968, 2462, 3037, 3038, 3039, 3040, 3430, 3619, 3620, 3622, 3624, 3625, 3636, 3637, 4503, 4506, 4512, 6842, 6957, 6977, 7084, 7090, 7099, 7108, 7117, 7166, 7671, 7731, 7745, 7824, 7867, 7884, 8553
  (func $fn_413 (type 4) (param i32 i32 i32))
  ;; Function 414
  ;; Direct callers in the API: pencil_canvas_read_pixels, pencil_canvas_write_pixels, pencil_gr_context_adopt_texture, pencil_image_read_pixels, pencil_image_reinterpret_color_space, pencil_images_deferred_from_picture, pencil_make_onscreen_gl_surface, pencil_shader_make_color
  (func $fn_414 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      i32.const 1853340
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853340
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1853336
      i32.const 129604
      call $fn_1210
      i32.store
      i32.const 1853340
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853336
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 1
    i32.store)
  ;; Function 415
  ;; Public source: SkIRect skif::Mapping::map<SkIRect>(SkIRect const&, SkMatrix const&) | src/core/SkImageFilterTypes.cpp | match: exact
  (func $fn_415 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f64 f64 f64 f64 f64 i32 i32 i32 i64 i64 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i64.load32_s offset=8
          local.get 1
          i64.load32_s
          i64.sub
          local.tee 15
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 1
          i64.load32_s offset=12
          local.get 1
          i64.load32_s offset=4
          i64.sub
          local.tee 16
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 15
          local.get 16
          i64.or
          i64.const 2147483648
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=36
      local.tee 13
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 2
        call $fn_252
        local.tee 13
        i32.store offset=36
      end
      local.get 13
      i32.const 12
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load
        local.set 13
        local.get 2
        f32.load offset=8
        local.set 3
        local.get 2
        f32.load
        local.set 4
        local.get 1
        i32.load offset=8
        local.set 14
        local.get 0
        local.get 2
        f32.load offset=16
        f64.promote_f32
        local.tee 9
        local.get 1
        i32.load offset=12
        f64.convert_i32_s
        f64.mul
        local.get 2
        f32.load offset=20
        f64.promote_f32
        local.tee 8
        f64.add
        local.tee 7
        local.get 9
        local.get 1
        i32.load offset=4
        f64.convert_i32_s
        f64.mul
        local.get 8
        f64.add
        local.tee 9
        local.get 7
        local.get 9
        f64.gt
        select
        f64.const -0x1.0624dep-10 (;=-0.001;)
        f64.add
        f64.ceil
        local.tee 8
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 8
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 8
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 8
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        i32.store offset=12
        local.get 0
        local.get 4
        f64.promote_f32
        local.tee 10
        local.get 14
        f64.convert_i32_s
        f64.mul
        local.get 3
        f64.promote_f32
        local.tee 11
        f64.add
        local.tee 8
        local.get 10
        local.get 13
        f64.convert_i32_s
        f64.mul
        local.get 11
        f64.add
        local.tee 10
        local.get 8
        local.get 10
        f64.gt
        select
        f64.const -0x1.0624dep-10 (;=-0.001;)
        f64.add
        f64.ceil
        local.tee 11
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 11
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 11
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 11
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        i32.store offset=8
        local.get 0
        local.get 7
        local.get 9
        local.get 7
        local.get 9
        f64.lt
        select
        f64.const 0x1.0624dep-10 (;=0.001;)
        f64.add
        f64.floor
        local.tee 7
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 7
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 7
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 7
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        i32.store offset=4
        local.get 0
        local.get 8
        local.get 10
        local.get 8
        local.get 10
        f64.lt
        select
        f64.const 0x1.0624dep-10 (;=0.001;)
        f64.add
        f64.floor
        local.tee 7
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        local.get 7
        f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
        f64.lt
        select
        local.tee 7
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        local.get 7
        f64.const -0x1.fffffffcp+30 (;=-2.14748e+09;)
        f64.gt
        select
        i32.trunc_sat_f64_s
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      v128.load align=4
      local.set 17
      local.get 12
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
      local.get 12
      local.get 17
      f32x4.convert_i32x4_s
      v128.store
      local.get 2
      local.get 12
      i32.const 16
      i32.add
      local.get 12
      call $fn_259
      drop
      local.get 12
      f32.load offset=24
      local.set 3
      local.get 12
      f32.load offset=16
      local.set 4
      local.get 12
      f32.load offset=20
      local.set 6
      local.get 0
      local.get 12
      f32.load offset=28
      f32.const -0x1.0624dep-10 (;=-0.001;)
      f32.add
      f32.ceil
      local.tee 5
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 5
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 5
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 5
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=12
      local.get 0
      local.get 3
      f32.const -0x1.0624dep-10 (;=-0.001;)
      f32.add
      f32.ceil
      local.tee 3
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 3
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 3
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 3
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=8
      local.get 0
      local.get 6
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.add
      f32.floor
      local.tee 3
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 3
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 3
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 3
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=4
      local.get 0
      local.get 4
      f32.const 0x1.0624dep-10 (;=0.001;)
      f32.add
      f32.floor
      local.tee 3
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 3
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 3
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 3
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store
    end
    local.get 12
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 416
  ;; Public source: SkSL::SymbolTable::addWithoutOwnershipOrDie(SkSL::Symbol*) | src/sksl/ir/SkSLSymbolTable.cpp | match: close
  (func $fn_416 (type 2) (param i32 i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 1
    call $fn_5449
    i32.eqz
    if  ;; label = @1
      local.get 2
      local.get 1
      i64.load offset=12 align=4
      local.tee 3
      i64.store32 offset=12
      local.get 2
      i32.const 133
      i32.store offset=4
      local.get 2
      i32.const 44753
      i32.store
      local.get 2
      local.get 3
      i64.const 32
      i64.shr_u
      i64.store32 offset=8
      i32.const 123385
      local.get 2
      call $fn_231
      unreachable
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 417
  ;; Public source: __shgetc | match: exact
  (func $fn_417 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i64 i64)
    block  ;; label = @1
      local.get 0
      i64.load offset=112
      local.tee 4
      i64.const 0
      i64.ne
      local.get 4
      local.get 0
      i64.load offset=120
      local.get 0
      i32.load offset=4
      local.tee 1
      local.get 0
      i32.load offset=44
      local.tee 2
      i32.sub
      i64.extend_i32_s
      i64.add
      local.tee 5
      i64.le_s
      i32.and
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        i32.const -1
        local.set 1
        block  ;; label = @3
          local.get 0
          call $fn_3659
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.const 15
          i32.add
          i32.const 1
          local.get 0
          i32.load offset=32
          call_indirect (type 5)
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=15
          local.set 1
        end
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 1
        local.tee 3
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.set 1
        local.get 0
        i32.load offset=44
        local.set 2
      end
      local.get 0
      i64.const -1
      i64.store offset=112
      local.get 0
      local.get 1
      i32.store offset=104
      local.get 0
      local.get 5
      local.get 2
      local.get 1
      i32.sub
      i64.extend_i32_s
      i64.add
      i64.store offset=120
      i32.const -1
      return
    end
    local.get 5
    i64.const 1
    i64.add
    local.set 5
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.load offset=8
    local.set 2
    block  ;; label = @1
      local.get 0
      i64.load offset=112
      local.tee 4
      i64.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      i64.sub
      local.tee 4
      local.get 2
      local.get 1
      i32.sub
      i64.extend_i32_s
      i64.ge_s
      br_if 0 (;@1;)
      local.get 1
      local.get 4
      i32.wrap_i64
      i32.add
      local.set 2
    end
    local.get 0
    local.get 2
    i32.store offset=104
    local.get 0
    local.get 5
    local.get 0
    i32.load offset=44
    local.tee 0
    local.get 1
    i32.sub
    i64.extend_i32_s
    i64.add
    i64.store offset=120
    local.get 0
    local.get 1
    i32.ge_u
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.sub
      local.get 3
      i32.store8
    end
    local.get 3)
  ;; Function 418
  ;; Public source: SkPDFDict::~SkPDFDict() | src/pdf/SkPDFTypes.cpp | match: exact
  ;; Initial table slot: 6458
  (func $fn_418 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    if  ;; label = @1
      local.get 0
      i32.const 4
      i32.add
      call $fn_2291
      local.get 0
      i32.load offset=12
      drop
      local.get 0
      i32.load offset=4
      call $free
    end
    local.get 0)
  ;; Function 419
  ;; Public source: SkRecord::grow() | src/core/SkRecord.cpp | match: exact
  (func $fn_419 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load offset=12
    local.tee 1
    i32.const 1
    i32.shl
    i32.const 4
    local.get 1
    select
    local.tee 1
    i32.store offset=12
    local.get 1
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=16
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 1
      i32.const 3
      i32.shl
      call $fn_588
    else
      i32.const 0
    end
    local.set 1
    local.get 0
    i32.load offset=16
    local.set 2
    local.get 0
    local.get 1
    i32.store offset=16
    local.get 2
    if  ;; label = @1
      local.get 2
      call $free_if_nonzero_208
    end)
  ;; Function 420
  ;; Public source: SkSL::Type::MakeAliasType(std::__2::basic_string_view<char, std::__2::char_traits<char>>, SkSL::Type const&) | src/sksl/ir/SkSLType.cpp | match: exact
  (func $fn_420 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const 36
    call $fn_245
    local.set 2
    local.get 1
    i32.load8_u offset=28
    local.set 3
    local.get 2
    local.get 0
    i64.load align=4
    i64.store offset=12 align=4
    local.get 2
    i64.const 42966450175
    i64.store offset=4 align=4
    local.get 2
    local.get 3
    i32.store8 offset=28
    local.get 2
    i64.const 0
    i64.store offset=20 align=4
    local.get 2
    i32.const 931760
    i32.store
    local.get 2
    i32.const 24
    i32.add
    local.get 1
    i32.const 24
    i32.add
    call $fn_443
    drop
    local.get 2
    local.get 1
    i32.store offset=32
    local.get 2
    i32.const 931928
    i32.store
    local.get 2)
  ;; Function 421
  ;; Public source: SkSL::String::printf(char const*, ...) | src/sksl/SkSLString.cpp | match: exact
  (func $fn_421 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    local.get 1
    local.get 3
    i32.load offset=12
    call $fn_5477
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 422
  ;; Public source: SkStrikeSpec::~SkStrikeSpec() | src/core/SkStrikeSpec.cpp | match: likely
  ;; Direct callers in the API: pencil_canvas_draw_simple_text
  (func $fn_422 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=132
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=128
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=124
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    call $fn_1559)
  ;; Function 423
  ;; Public source: SkDebugf(char const*, ...) | src/core/SkDebug.cpp | match: exact
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $fn_423 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.store offset=12
    local.get 0
    local.get 1
    call $fn_6432
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 424
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>::__assign_external(char const*) | match: exact
  (func $fn_424 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    local.get 1
    call $fn_218
    call $fn_1392)
  ;; Function 425
  ;; Public source: std::__2::basic_string<wchar_t, std::__2::char_traits<wchar_t>, std::__2::allocator<wchar_t>>::__assign_external(wchar_t const*) | match: likely
  (func $fn_425 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      call $fn_2705
      local.tee 2
      local.get 0
      i32.load offset=8
      local.tee 5
      i32.const 2147483647
      i32.and
      i32.const 1
      i32.sub
      i32.const 1
      local.get 0
      i32.load8_s offset=11
      local.tee 6
      i32.const 0
      i32.lt_s
      local.tee 3
      select
      local.tee 4
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 0
        local.get 3
        select
        local.set 3
        block  ;; label = @3
          local.get 2
          if (result i32)  ;; label = @4
            local.get 2
            i32.const 2
            i32.shl
            local.tee 4
            if  ;; label = @5
              local.get 3
              local.get 1
              local.get 4
              memory.copy
            end
            local.get 0
            i32.load8_s offset=11
          else
            local.get 5
            i32.const 24
            i32.shr_u
          end
          i32.extend8_s
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.const 127
          i32.and
          i32.store8 offset=11
        end
        local.get 3
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      local.get 2
      local.get 4
      i32.sub
      local.get 0
      i32.load offset=4
      local.get 6
      local.get 3
      select
      local.tee 0
      i32.const 0
      local.get 0
      local.get 2
      local.get 1
      call $fn_5932
    end)
  ;; Function 426
  ;; Public source: bool std::__2::operator==[abi:nn190106]<wchar_t, std::__2::char_traits<wchar_t>>(std::__2::istreambuf_iterator<wchar_t, std::__2::char_traits<wchar_t>> const&, std::__2::istreambuf_iterator<wchar_t, std::__2::char_traits<wchar_t>> const&) | match: likely
  (func $fn_426 (type 3) (param i32 i32) (result i32)
    local.get 0
    call $fn_5973
    local.get 1
    call $fn_5973
    i32.xor
    i32.const 1
    i32.xor)
  ;; Function 427
  (func $fn_427 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=56
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=52
        local.tee 1
        local.get 1
        i32.load offset=2620
        i32.const 1
        i32.sub
        i32.store offset=2620
        local.get 1
        call $fn_1733
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=56
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    call $fn_249
    drop)
  ;; Function 428
  ;; Public source: SkColorSpaceXformSteps::SkColorSpaceXformSteps(SkColorSpace const*, SkAlphaType, SkColorSpace const*, SkAlphaType) | src/core/SkColorSpaceXformSteps.cpp | match: close
  (func $fn_428 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 f32 f32 f32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=3 align=1
    local.get 1
    i32.eqz
    if  ;; label = @1
      call $fn_508
      local.set 1
    end
    local.get 3
    local.get 1
    local.get 3
    select
    local.set 6
    block  ;; label = @1
      local.get 2
      local.get 4
      local.get 4
      i32.const 1
      i32.eq
      select
      local.tee 7
      local.get 2
      i32.eq
      if  ;; label = @2
        local.get 1
        i64.load32_u offset=8
        local.get 1
        i64.load32_u offset=4
        i64.const 32
        i64.shl
        i64.or
        local.get 6
        i64.load32_u offset=8
        local.get 6
        i64.load32_u offset=4
        i64.const 32
        i64.shl
        i64.or
        i64.eq
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 68
      i32.add
      local.tee 3
      local.get 1
      v128.load offset=12 align=4
      v128.store align=4
      local.get 3
      local.get 1
      i32.load offset=36
      i32.store offset=24
      local.get 3
      local.get 1
      i64.load offset=28 align=4
      i64.store offset=16 align=4
      local.get 5
      local.get 6
      v128.load offset=12 align=4
      v128.store offset=40 align=4
      local.get 5
      local.get 6
      i32.load offset=36
      i32.store offset=64
      local.get 5
      local.get 6
      i64.load offset=28 align=4
      i64.store offset=56 align=4
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 0
              i32.const 0
              call $fn_603
              i32.const 5
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 5
            f32.load offset=72
            local.set 9
            local.get 0
            i32.const 1
            i32.store8 offset=1
            local.get 0
            i32.const 130116
            v128.load align=4
            v128.store offset=8 align=4
            local.get 0
            i32.const 130140
            i32.load
            i32.store offset=32
            local.get 0
            i32.const 130132
            i64.load align=4
            i64.store offset=24 align=4
            f32.const 0x1.388p+13 (;=10000;)
            local.get 9
            f32.div
            local.set 8
            br 2 (;@2;)
          end
          local.get 5
          f32.load offset=72
          local.set 10
          local.get 5
          f32.load offset=76
          local.get 0
          i32.const 1
          i32.store8 offset=1
          local.get 0
          i32.const -1083528533
          i32.store offset=32
          local.get 0
          i32.const 130144
          i64.load align=4
          i64.store offset=8 align=4
          local.get 0
          i32.const 130152
          v128.load align=4
          v128.store offset=16 align=4
          local.get 10
          f32.div
          local.set 8
          local.get 5
          f32.load offset=80
          local.tee 9
          f32.const 0x1p+0 (;=1;)
          f32.eq
          br_if 1 (;@2;)
          local.get 0
          i32.const 1
          i32.store8 offset=2
          local.get 0
          local.get 9
          f32.const -0x1p+0 (;=-1;)
          f32.add
          f32.store offset=112
          local.get 1
          local.get 0
          i32.const 100
          i32.add
          call $fn_5911
          br 1 (;@2;)
        end
        local.get 0
        local.get 5
        i32.const 68
        i32.add
        i32.const 130172
        i32.const 28
        call $fn_219
        local.tee 3
        i32.const 0
        i32.ne
        i32.store8 offset=1
        f32.const 0x1p+0 (;=1;)
        local.set 8
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        v128.load offset=12 align=4
        v128.store offset=8 align=4
        local.get 0
        local.get 1
        i32.load offset=36
        i32.store offset=32
        local.get 0
        local.get 1
        i64.load offset=28 align=4
        i64.store offset=24 align=4
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.const 40
              i32.add
              i32.const 0
              i32.const 0
              call $fn_603
              i32.const 5
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 5
            f32.load offset=44
            local.set 9
            local.get 0
            i32.const 1
            i32.store8 offset=5
            local.get 0
            i32.const 130116
            i64.load align=4
            i64.store offset=36 align=4
            local.get 0
            i32.const 130124
            v128.load align=4
            v128.store offset=44 align=4
            local.get 0
            i32.const 130140
            i32.load
            i32.store offset=60
            local.get 0
            i32.const 36
            i32.add
            local.tee 3
            local.get 3
            call $fn_912
            drop
            local.get 8
            f32.const 0x1.388p+13 (;=10000;)
            local.get 9
            f32.div
            f32.div
            local.set 8
            br 2 (;@2;)
          end
          local.get 5
          f32.load offset=44
          local.set 10
          local.get 5
          f32.load offset=48
          local.set 9
          local.get 0
          i32.const 1
          i32.store8 offset=5
          local.get 0
          i32.const -1083528533
          i32.store offset=60
          local.get 0
          i32.const 130144
          i64.load align=4
          i64.store offset=36 align=4
          local.get 0
          i32.const 130152
          v128.load align=4
          v128.store offset=44 align=4
          local.get 0
          i32.const 36
          i32.add
          local.tee 3
          local.get 3
          call $fn_912
          drop
          local.get 8
          local.get 9
          local.get 10
          f32.div
          f32.div
          local.set 8
          local.get 5
          f32.load offset=52
          local.tee 9
          f32.const 0x1p+0 (;=1;)
          f32.eq
          br_if 1 (;@2;)
          local.get 0
          i32.const 1
          i32.store8 offset=4
          local.get 0
          f32.const 0x1p+0 (;=1;)
          local.get 9
          f32.div
          f32.const -0x1p+0 (;=-1;)
          f32.add
          f32.store offset=128
          local.get 6
          local.get 0
          i32.const 116
          i32.add
          call $fn_5911
          br 1 (;@2;)
        end
        local.get 0
        local.get 5
        i32.const 40
        i32.add
        i32.const 130172
        i32.const 28
        call $fn_219
        local.tee 3
        i32.const 0
        i32.ne
        i32.store8 offset=5
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.atomic.load8_u offset=140
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 1 (;@4;)
            end
            local.get 6
            i32.const 0
            i32.const 1
            i32.atomic.rmw8.cmpxchg_u offset=140
            br_if 0 (;@4;)
            local.get 6
            i32.const 40
            i32.add
            local.get 6
            i32.const 104
            i32.add
            local.tee 3
            call $fn_1502
            i32.eqz
            if  ;; label = @5
              i32.const 126668
              local.get 3
              call $fn_1502
              drop
            end
            local.get 6
            i32.const 12
            i32.add
            local.get 6
            i32.const 76
            i32.add
            call $fn_912
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.const 128464
              v128.load align=4
              v128.store offset=76 align=4
              local.get 6
              i32.const 128488
              i32.load
              i32.store offset=100
              local.get 6
              i32.const 128480
              i64.load align=4
              i64.store offset=92 align=4
            end
            local.get 6
            i32.const 2
            i32.atomic.store8 offset=140
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 6
            i32.atomic.load8_u offset=140
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 6
        v128.load offset=76 align=4
        v128.store offset=36 align=4
        local.get 0
        local.get 6
        i32.load offset=100
        i32.store offset=60
        local.get 0
        local.get 6
        i64.load offset=92 align=4
        i64.store offset=52 align=4
      end
      local.get 0
      local.get 2
      i32.const 2
      i32.eq
      i32.store8
      local.get 6
      i32.load offset=8
      local.set 4
      local.get 1
      i32.load offset=8
      local.set 3
      local.get 0
      local.get 7
      i32.const 2
      i32.eq
      local.get 2
      i32.const 1
      i32.ne
      i32.and
      i32.store8 offset=6
      local.get 0
      local.get 3
      local.get 4
      i32.ne
      local.get 8
      f32.const 0x1p+0 (;=1;)
      f32.ne
      i32.or
      local.tee 3
      i32.store8 offset=3
      i32.const 0
      local.set 2
      local.get 3
      if  ;; label = @2
        local.get 1
        local.get 6
        local.get 5
        i32.const 4
        i32.add
        call $fn_5171
        local.get 0
        local.get 8
        local.get 5
        f32.load offset=4
        f32.mul
        f32.store offset=64
        local.get 0
        local.get 8
        local.get 5
        f32.load offset=16
        f32.mul
        f32.store offset=68
        local.get 0
        local.get 8
        local.get 5
        f32.load offset=28
        f32.mul
        f32.store offset=72
        local.get 0
        local.get 8
        local.get 5
        f32.load offset=8
        f32.mul
        f32.store offset=76
        local.get 0
        local.get 8
        local.get 5
        f32.load offset=20
        f32.mul
        f32.store offset=80
        local.get 0
        local.get 8
        local.get 5
        f32.load offset=32
        f32.mul
        f32.store offset=84
        local.get 0
        local.get 8
        local.get 5
        f32.load offset=12
        f32.mul
        f32.store offset=88
        local.get 0
        local.get 8
        local.get 5
        f32.load offset=24
        f32.mul
        f32.store offset=92
        local.get 0
        local.get 8
        local.get 5
        f32.load offset=36
        f32.mul
        f32.store offset=96
        local.get 0
        i32.load8_u offset=3
        local.set 2
      end
      local.get 0
      i32.load8_u offset=4
      local.set 4
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=2
            local.tee 3
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            f32.load offset=112
            f32.const 0x1p+0 (;=1;)
            f32.add
            local.get 0
            f32.load offset=128
            f32.const 0x1p+0 (;=1;)
            f32.add
            f32.mul
            f32.const 0x1p+0 (;=1;)
            f32.ne
            br_if 1 (;@3;)
            i32.const 0
            local.set 4
            local.get 0
            i32.const 0
            i32.store8 offset=4
            local.get 0
            i32.const 0
            i32.store8 offset=2
            i32.const 0
            local.set 3
          end
          local.get 3
          local.get 0
          i32.load8_u offset=1
          local.tee 3
          i32.const -1
          i32.xor
          i32.or
          local.get 2
          i32.or
          i32.const 1
          i32.and
          local.get 4
          i32.const 1
          i32.and
          i32.or
          if  ;; label = @4
            local.get 0
            i32.load8_u offset=5
            br 2 (;@2;)
          end
          i32.const 1
          local.set 3
          i32.const 0
          local.get 0
          i32.load8_u offset=5
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          drop
          i32.const 1
          local.get 1
          i32.load offset=4
          local.get 6
          i32.load offset=4
          i32.ne
          br_if 1 (;@2;)
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=5
          local.get 0
          i32.const 0
          i32.store8 offset=1
          i32.const 0
          local.set 3
          i32.const 0
          br 1 (;@2;)
        end
        local.get 0
        i32.load8_u offset=1
        local.set 3
        local.get 0
        i32.load8_u offset=5
      end
      local.get 0
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=6
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store8 offset=6
      local.get 0
      i32.const 0
      i32.store8
    end
    local.get 5
    i32.const 96
    i32.add
    global.set 0
    local.get 0)
  ;; Function 429
  ;; Public source: round | match: exact
  (func $fn_429 (type 53) (param f64) (result f64)
    (local f64 i64 i32)
    local.get 0
    i64.reinterpret_f64
    local.tee 2
    i64.const 52
    i64.shr_u
    i32.wrap_i64
    i32.const 2047
    i32.and
    local.tee 3
    i32.const 1074
    i32.le_u
    if (result f64)  ;; label = @1
      local.get 3
      i32.const 1021
      i32.le_u
      if  ;; label = @2
        local.get 0
        f64.const 0x0p+0 (;=0;)
        f64.mul
        return
      end
      block (result f64)  ;; label = @2
        local.get 0
        f64.abs
        local.tee 0
        f64.const 0x1p+52 (;=4.5036e+15;)
        f64.add
        f64.const -0x1p+52 (;=-4.5036e+15;)
        f64.add
        local.get 0
        f64.sub
        local.tee 1
        f64.const 0x1p-1 (;=0.5;)
        f64.gt
        if  ;; label = @3
          local.get 0
          local.get 1
          f64.add
          f64.const -0x1p+0 (;=-1;)
          f64.add
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        f64.add
        local.tee 0
        local.get 1
        f64.const -0x1p-1 (;=-0.5;)
        f64.le
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        f64.const 0x1p+0 (;=1;)
        f64.add
      end
      local.tee 0
      f64.neg
      local.get 0
      local.get 2
      i64.const 0
      i64.lt_s
      select
    else
      local.get 0
    end)
  ;; Function 430
  ;; Public source: GrFragmentProcessor::ProgramImpl::invokeChild(int, char const*, char const*, GrFragmentProcessor::ProgramImpl::EmitArgs&, std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: close
  (func $fn_430 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      i32.load offset=12
      local.tee 8
      i32.load offset=20
      i32.ge_s
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      i32.load offset=16
      local.get 3
      select
      local.set 3
      block  ;; label = @2
        local.get 8
        i32.load offset=16
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 8
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_236
          drop
          br 1 (;@2;)
        end
        local.get 2
        local.get 1
        i32.load offset=12
        i32.ge_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=8
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.load offset=4
        local.set 1
        local.get 7
        local.get 3
        i32.store offset=52
        local.get 7
        local.get 1
        i32.const 8
        i32.add
        i32.store offset=48
        local.get 0
        i32.const 37982
        local.get 7
        i32.const 48
        i32.add
        call $fn_373
        local.get 8
        i32.load8_u offset=32
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 7
          local.get 4
          if (result i32)  ;; label = @4
            local.get 4
          else
            local.get 5
            i32.load offset=20
            i32.const 110494
            local.get 5
            i32.load offset=12
            i32.load8_u offset=32
            i32.const 32
            i32.and
            select
          end
          i32.store offset=32
          local.get 0
          i32.const 38129
          local.get 7
          i32.const 32
          i32.add
          call $fn_291
        end
        block  ;; label = @3
          local.get 5
          i32.load
          local.tee 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load offset=4
          local.get 8
          call $fn_2215
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            local.get 7
            local.get 6
            i32.load
            i32.store offset=20
            local.get 7
            local.get 1
            i32.store offset=16
            local.get 0
            i32.const 37576
            local.get 7
            i32.const 16
            i32.add
            call $fn_291
            br 1 (;@3;)
          end
          local.get 7
          local.get 5
          i32.load offset=24
          i32.store
          local.get 0
          i32.const 38129
          local.get 7
          call $fn_291
        end
        local.get 0
        i32.const 111313
        call $fn_224
      end
      local.get 7
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    unreachable)
  ;; Function 431
  ;; Public source: GrGLSLVaryingHandler::addVarying(char const*, GrGLSLVarying*, GrGLSLVaryingHandler::Interpolation) | src/gpu/ganesh/glsl/GrGLSLVarying.cpp | match: close
  (func $fn_431 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    i32.load offset=8
    local.tee 4
    i32.load offset=12
    i32.const 3
    i32.add
    i32.const -4
    i32.and
    local.tee 6
    i32.const 12
    i32.add
    local.tee 5
    local.get 4
    i32.load offset=8
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.const 8
      i32.add
      i32.const 36
      i32.const 536870936
      call $fn_604
      local.get 0
      i32.load offset=8
      local.tee 4
      i32.load offset=12
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 6
      i32.const 12
      i32.add
      local.set 5
    end
    local.get 4
    local.get 6
    i32.store offset=16
    local.get 4
    local.get 5
    i32.store offset=12
    local.get 0
    local.get 0
    i32.load offset=44
    i32.const 1
    i32.add
    i32.store offset=44
    local.get 4
    local.get 6
    i32.add
    local.tee 4
    i32.const 4
    i32.add
    local.tee 5
    i32.const 1853300
    i32.store
    local.get 5
    local.set 6
    local.get 4
    local.get 2
    i32.load8_u
    i32.store8
    i32.const 0
    local.set 5
    local.get 0
    i32.load offset=320
    local.tee 8
    local.get 8
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            br_table 3 (;@1;) 2 (;@2;) 0 (;@4;) 1 (;@3;)
          end
          i32.const 1
          local.set 5
          br 2 (;@1;)
        end
        local.get 7
        i32.const 40
        i32.store offset=4
        local.get 7
        i32.const 44463
        i32.store
        i32.const 121941
        local.get 7
        call $fn_231
        unreachable
      end
      local.get 8
      i32.load offset=12
      i32.load8_u offset=73
      local.set 5
    end
    local.get 4
    local.get 5
    i32.const 1
    i32.and
    i32.store8 offset=1
    local.get 7
    i32.const 12
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=320
    i32.const 118
    local.get 1
    i32.const 1
    call $fn_995
    local.get 6
    i32.load
    local.tee 0
    local.get 3
    i32.load
    local.tee 1
    i32.ne
    if  ;; label = @1
      local.get 6
      local.get 1
      i32.store
      local.get 3
      local.get 0
      i32.store
    end
    local.get 3
    call $fn_209
    drop
    i32.const 2
    local.set 0
    local.get 6
    i32.load
    local.set 1
    block  ;; label = @1
      local.get 2
      i32.load offset=4
      local.tee 3
      i32.const 2
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.const 8
        i32.add
        i32.store offset=8
        local.get 4
        i32.const 1
        i32.store offset=8
        i32.const 3
        local.set 0
        local.get 3
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 2
      local.get 1
      i32.const 8
      i32.add
      i32.store offset=12
      local.get 4
      local.get 0
      i32.store offset=8
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 432
  ;; Public source: GrProcessor::operator new(unsigned long, unsigned long) | src/gpu/ganesh/GrProcessor.cpp | match: likely
  (func $fn_432 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    i32.const 1868408
    i32.const 1
    i32.atomic.rmw8.xchg_u
    i32.const 1
    i32.and
    if  ;; label = @1
      i32.const 1868408
      call $fn_435
    end
    block  ;; label = @1
      i32.const 1868416
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868416
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      call $fn_2835
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 12
      i32.add
      call $fn_2834
      i32.const 1868412
      local.get 2
      i32.store
      i32.const 1868416
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1868412
    i32.load
    local.get 0
    i32.const 72
    i32.add
    call $fn_3918
    i32.const 1868408
    i32.const 0
    i32.atomic.store8
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 433
  ;; Public source: RoughlyEqualUlps(float, float) | src/pathops/SkPathOpsTypes.cpp | match: exact
  (func $fn_433 (type 65) (param f32 f32) (result i32)
    (local i32 i32 f32 f32)
    local.get 1
    f32.abs
    local.set 4
    block (result i32)  ;; label = @1
      local.get 0
      f32.abs
      local.tee 5
      f32.const 0x1p-14 (;=6.10352e-05;)
      f32.le
      if  ;; label = @2
        i32.const 1
        local.get 4
        f32.const 0x1p-14 (;=6.10352e-05;)
        f32.le
        br_if 1 (;@1;)
        drop
      end
      i32.const 0
      local.get 5
      i32.reinterpret_f32
      i32.sub
      local.get 0
      i32.reinterpret_f32
      local.tee 2
      local.get 2
      i32.const 0
      i32.lt_s
      select
      local.tee 2
      i32.const 0
      local.get 4
      i32.reinterpret_f32
      i32.sub
      local.get 1
      i32.reinterpret_f32
      local.tee 3
      local.get 3
      i32.const 0
      i32.lt_s
      select
      local.tee 3
      i32.const 256
      i32.add
      i32.lt_s
      local.get 3
      local.get 2
      i32.const 256
      i32.add
      i32.lt_s
      i32.and
    end)
  ;; Function 434
  ;; Public source: icu::UVector32::expandCapacity(int, UErrorCode&) | third_party/externals/icu/source/common/uvectr32.cpp | match: exact
  (func $fn_434 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        drop
        local.get 1
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          br 2 (;@1;)
        end
        i32.const 1
        local.get 0
        i32.load offset=8
        local.tee 4
        local.get 1
        i32.ge_s
        br_if 0 (;@2;)
        drop
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 15
          i32.store
          i32.const 0
          return
        end
        local.get 4
        i32.const 1073741824
        i32.ge_s
        if  ;; label = @3
          br 2 (;@1;)
        end
        local.get 4
        i32.const 1
        i32.shl
        local.tee 4
        local.get 1
        local.get 1
        local.get 4
        i32.lt_s
        select
        local.tee 1
        local.get 3
        local.get 1
        local.get 3
        i32.lt_s
        select
        local.get 1
        local.get 3
        i32.const 0
        i32.gt_s
        select
        local.tee 1
        i32.const 536870912
        i32.ge_s
        if  ;; label = @3
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=16
        local.get 1
        i32.const 2
        i32.shl
        call $fn_491
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 7
          i32.store
          i32.const 0
          return
        end
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 0
        local.get 3
        i32.store offset=16
        i32.const 1
      end
      return
    end
    local.get 2
    i32.const 1
    i32.store
    i32.const 0)
  ;; Function 435
  ;; Public source: SkSpinlock::contendedAcquire() | src/core/SkSpinlock.cpp | match: likely
  (func $fn_435 (type 0) (param i32)
    loop  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw8.xchg_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
    end)
  ;; Function 436
  ;; Public source: SkPaint::setShader(sk_sp<SkShader>) | src/core/SkPaint.cpp | match: likely
  ;; Direct callers in the API: pencil_paint_set_shader
  (func $fn_436 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=4
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end)
  ;; Function 437
  ;; Public source: SkPictureRecord::addDraw(DrawType, unsigned long*) | src/core/SkPictureRecord.cpp | match: likely
  (func $fn_437 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    i32.load offset=2760
    drop
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=2628
      local.tee 3
      if  ;; label = @2
        i32.const 0
        local.get 3
        i32.const 1
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
    end
    i32.eqz
    if  ;; label = @1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      i32.const 144
      i32.store offset=4
      local.get 0
      i32.const 110952
      i32.store offset=8
      local.get 0
      i32.const 56962
      i32.store
      i32.const 125774
      local.get 0
      call $fn_231
      unreachable
    end
    local.get 0
    i32.const 2748
    i32.add
    local.set 3
    local.get 1
    i32.const 24
    i32.shl
    local.set 4
    local.get 0
    i32.load offset=2760
    local.tee 5
    i32.const 4
    i32.add
    local.set 1
    local.get 0
    i32.load offset=2756
    local.set 6
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 8
      i32.const 16777215
      i32.ge_u
      if  ;; label = @2
        local.get 1
        local.get 6
        i32.gt_u
        if  ;; label = @3
          local.get 3
          local.get 1
          call $fn_247
        end
        local.get 0
        local.get 1
        i32.store offset=2760
        local.get 0
        i32.load offset=2752
        local.tee 1
        local.get 5
        i32.add
        local.get 4
        i32.const 16777215
        i32.or
        i32.store
        local.get 2
        local.get 2
        i32.load
        i32.const 1
        i32.add
        local.tee 4
        i32.store
        local.get 0
        i32.load offset=2760
        local.tee 5
        i32.const 4
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=2756
        i32.gt_u
        if  ;; label = @3
          local.get 3
          local.get 2
          call $fn_247
          local.get 0
          i32.load offset=2752
          local.set 1
        end
        local.get 0
        local.get 2
        i32.store offset=2760
        local.get 1
        local.get 5
        i32.add
        local.get 4
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      local.get 6
      i32.gt_u
      if  ;; label = @2
        local.get 3
        local.get 1
        call $fn_247
      end
      local.get 0
      local.get 1
      i32.store offset=2760
      local.get 0
      i32.load offset=2752
      local.get 5
      i32.add
      local.get 4
      local.get 8
      i32.or
      i32.store
    end
    local.get 7
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 438
  ;; Public source: sktext::gpu::BagOfBytes::~BagOfBytes() | src/text/gpu/SubRunAllocator.cpp | match: exact
  (func $fn_438 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.set 1
    local.get 0
    i32.const 0
    i32.store
    local.get 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=4
        local.get 1
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          call $free
        end
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 439
  ;; Public source: OT::MVAR::get_var(unsigned int, int const*, unsigned int) const | third_party/externals/harfbuzz/src/hb-ot-metrics.cc (shared by several files) | match: likely
  (func $fn_439 (type 121) (param i32 i32 i32 i32) (result f32)
    (local i32 i32 i32 i32 i32 i32 i32 f32)
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=8 align=1
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=6 align=1
      local.tee 5
      i32.const 8
      i32.shl
      local.get 5
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.set 8
      local.get 0
      i32.const 12
      i32.add
      local.set 9
      local.get 4
      i32.const 8
      i32.shl
      local.get 4
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.const 1
      i32.sub
      local.set 4
      i32.const 0
      local.set 5
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 9
            local.get 4
            local.get 5
            i32.add
            i32.const 1
            i32.shr_u
            local.tee 7
            local.get 8
            i32.mul
            i32.add
            local.tee 10
            i32.load align=1
            local.tee 6
            i32.const 24
            i32.shl
            local.get 6
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 6
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 6
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            local.tee 6
            local.get 1
            i32.gt_u
            if  ;; label = @5
              local.get 7
              i32.const 1
              i32.sub
              local.set 4
              br 1 (;@4;)
            end
            local.get 1
            local.get 6
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            i32.const 1
            i32.add
            local.set 5
          end
          local.get 4
          local.get 5
          i32.ge_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 0
      i32.load16_u offset=10 align=1
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        i32.const 8
        i32.shl
        local.get 1
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
      else
        i32.const 810032
      end
      local.set 0
      local.get 10
      i32.load offset=4 align=1
      local.tee 4
      i32.const 24
      i32.shl
      local.get 4
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      i32.const 16
      i32.shr_u
      local.tee 1
      local.get 0
      i32.load16_u offset=6 align=1
      local.tee 5
      i32.const 8
      i32.shl
      local.get 5
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.load offset=8 align=1
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        i32.const 24
        i32.shl
        local.get 1
        i32.const 65280
        i32.and
        i32.const 8
        i32.shl
        i32.or
        local.get 1
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 1
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
        i32.add
      else
        i32.const 810032
      end
      local.set 5
      local.get 0
      i32.load offset=2 align=1
      local.tee 1
      if (result i32)  ;; label = @2
        local.get 0
        local.get 1
        i32.const 24
        i32.shl
        local.get 1
        i32.const 65280
        i32.and
        i32.const 8
        i32.shl
        i32.or
        local.get 1
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 1
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
        i32.add
      else
        i32.const 810032
      end
      local.set 0
      local.get 5
      i32.load16_u offset=4 align=1
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 4
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 4
      i32.const 24
      i32.shr_u
      i32.or
      local.get 2
      local.get 3
      local.get 0
      i32.const 0
      call $fn_274
      local.set 11
    end
    local.get 11)
  ;; Function 440
  ;; Public source: hb_set_destroy | third_party/externals/harfbuzz/src/hb-set.cc | match: likely
  (func $fn_440 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const -57005
      i32.atomic.store
      local.get 0
      i32.atomic.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 24
        i32.add
        local.get 1
        call $via_font_collection_clear_caches_258
        local.get 1
        call $free
        local.get 0
        i32.const 0
        i32.atomic.store offset=8
      end
      local.get 0
      call $fn_267
      local.get 0
      i32.load offset=36
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=40
        local.get 0
        i32.load offset=44
        call $free
      end
      local.get 0
      i32.const 0
      i32.store offset=44
      local.get 0
      i64.const 0
      i64.store offset=36 align=4
      local.get 0
      i32.load offset=24
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=28
        local.get 0
        i32.load offset=32
        call $free
      end
      local.get 0
      i32.const 0
      i32.store offset=32
      local.get 0
      i64.const 0
      i64.store offset=24 align=4
      local.get 0
      call $free
    end)
  ;; Function 441
  ;; Public source: SkSL::RP::Builder::discard_stack(int, int) | src/sksl/codegen/SkSLRasterPipelineBuilder.cpp | match: exact
  (func $fn_441 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.set 5
      local.get 0
      i32.load
      local.set 9
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 5
              i32.const 0
              i32.le_s
              br_if 3 (;@2;)
              local.get 9
              local.get 5
              i32.const 5
              i32.shl
              i32.add
              local.tee 10
              i32.const 32
              i32.sub
              local.tee 4
              i32.eqz
              br_if 3 (;@2;)
              local.get 10
              i32.const 4
              i32.sub
              i32.load
              local.get 2
              i32.ne
              br_if 3 (;@2;)
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.load
                          local.tee 4
                          i32.const 534
                          i32.sub
                          i32.const 10
                          i32.lt_u
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 4
                            i32.const 545
                            i32.sub
                            br_table 2 (;@10;) 10 (;@2;) 10 (;@2;) 10 (;@2;) 10 (;@2;) 10 (;@2;) 0 (;@12;) 1 (;@11;) 10 (;@2;) 3 (;@9;) 10 (;@2;) 3 (;@9;) 10 (;@2;) 10 (;@2;) 3 (;@9;) 10 (;@2;)
                          end
                          local.get 10
                          i32.const 20
                          i32.sub
                          local.tee 2
                          i64.load32_s
                          local.get 1
                          i64.extend_i32_u
                          i64.add
                          local.tee 12
                          i64.const 2147483648
                          i64.add
                          i64.const 4294967295
                          i64.gt_u
                          br_if 9 (;@2;)
                          local.get 2
                          local.get 12
                          i64.store32
                          br 10 (;@1;)
                        end
                        local.get 10
                        i32.const 20
                        i32.sub
                        local.tee 4
                        local.get 4
                        i32.load
                        local.tee 6
                        local.get 6
                        local.get 1
                        local.get 1
                        local.get 6
                        i32.gt_s
                        select
                        local.tee 4
                        i32.sub
                        i32.store
                        local.get 1
                        local.get 4
                        i32.sub
                        local.tee 4
                        local.get 1
                        local.get 6
                        i32.ge_s
                        br_if 2 (;@8;)
                        drop
                        br 3 (;@7;)
                      end
                      local.get 10
                      i32.const 20
                      i32.sub
                      local.tee 9
                      i32.load
                      local.tee 2
                      local.get 1
                      i32.eq
                      if (result i32)  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=4
                          local.tee 8
                          i32.const 3
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=20
                          local.tee 6
                          local.get 0
                          i32.load
                          local.get 8
                          i32.const 5
                          i32.shl
                          i32.add
                          local.tee 7
                          i32.const 4
                          i32.sub
                          i32.load
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 32
                          i32.sub
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 36
                          i32.sub
                          i32.load
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const -64
                          i32.add
                          local.tee 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 96
                          i32.sub
                          local.tee 2
                          i32.const 0
                          local.get 7
                          i32.const 68
                          i32.sub
                          i32.load
                          local.get 6
                          i32.eq
                          select
                          local.tee 6
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.load
                          i32.const 545
                          i32.ne
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.load
                              local.tee 5
                              i32.const 367
                              i32.sub
                              br_table 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 2 (;@11;) 1 (;@12;) 0 (;@13;)
                            end
                            local.get 5
                            i32.const 261
                            i32.sub
                            br_table 0 (;@12;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 0 (;@12;) 1 (;@11;)
                          end
                          local.get 7
                          i32.const 52
                          i32.sub
                          i32.load
                          local.tee 4
                          local.get 7
                          i32.const 20
                          i32.sub
                          i32.load
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 5
                          i32.const 261
                          i32.ne
                          local.get 4
                          i32.const 1
                          i32.ne
                          i32.and
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 2
                            i32.load
                            i32.const 538
                            i32.sub
                            br_table 0 (;@12;) 1 (;@11;) 0 (;@12;) 1 (;@11;)
                          end
                          local.get 6
                          i32.load offset=12
                          local.tee 5
                          local.get 4
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 28
                          i32.sub
                          i32.load
                          local.tee 2
                          local.get 4
                          i32.add
                          local.get 7
                          i32.const 92
                          i32.sub
                          i32.load
                          local.get 5
                          i32.add
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 5
                          local.get 4
                          i32.sub
                          i32.store offset=12
                          local.get 7
                          i32.const 60
                          i32.sub
                          local.get 2
                          i32.store
                          local.get 0
                          local.get 8
                          i32.const 1
                          i32.sub
                          i32.store offset=4
                          i32.const 1
                          local.set 11
                        end
                        local.get 11
                        br_if 9 (;@1;)
                        local.get 9
                        i32.load
                      else
                        local.get 2
                      end
                      local.get 1
                      i32.ne
                      br_if 7 (;@2;)
                      local.get 10
                      i32.const 28
                      i32.sub
                      i32.load
                      local.set 2
                      local.get 3
                      local.get 1
                      i32.store offset=12
                      local.get 3
                      local.get 2
                      i32.store offset=8
                      local.get 0
                      i32.load offset=4
                      local.tee 1
                      i32.eqz
                      br_if 3 (;@6;)
                      local.get 0
                      local.get 1
                      i32.const 1
                      i32.sub
                      i32.store offset=4
                      local.get 0
                      local.get 3
                      i32.const 8
                      i32.add
                      call $fn_2538
                      local.get 3
                      i32.load offset=12
                      i32.eqz
                      br_if 8 (;@1;)
                      local.get 3
                      i64.load offset=8
                      local.tee 12
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      local.set 1
                      local.get 12
                      i32.wrap_i64
                      local.set 6
                      local.get 0
                      i32.load offset=4
                      local.tee 2
                      i32.const 0
                      i32.le_s
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=20
                        local.set 5
                        br 6 (;@4;)
                      end
                      local.get 0
                      i32.load
                      local.get 2
                      i32.const 5
                      i32.shl
                      i32.add
                      local.tee 8
                      i32.const 4
                      i32.sub
                      i32.load
                      local.tee 2
                      local.get 0
                      i32.load offset=20
                      local.tee 5
                      i32.ne
                      br_if 5 (;@4;)
                      local.get 8
                      i32.const 32
                      i32.sub
                      i32.load
                      i32.const 545
                      i32.ne
                      if  ;; label = @10
                        local.get 2
                        local.set 5
                        br 6 (;@4;)
                      end
                      local.get 6
                      local.get 8
                      i32.const 20
                      i32.sub
                      local.tee 4
                      i32.load
                      local.tee 9
                      local.get 8
                      i32.const 28
                      i32.sub
                      i32.load
                      i32.add
                      i32.ne
                      if  ;; label = @10
                        local.get 2
                        local.set 5
                        br 6 (;@4;)
                      end
                      local.get 2
                      local.set 5
                      local.get 8
                      i32.const 16
                      i32.sub
                      i32.load
                      local.get 9
                      i32.sub
                      local.get 1
                      i32.ne
                      br_if 5 (;@4;)
                      local.get 4
                      local.get 1
                      local.get 9
                      i32.add
                      i32.store
                      br 6 (;@3;)
                    end
                    local.get 1
                    i32.const 1
                    i32.sub
                  end
                  local.set 4
                  local.get 0
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.tee 5
                  i32.store offset=4
                end
                local.get 4
                local.tee 1
                i32.const 0
                i32.gt_s
                br_if 1 (;@5;)
                br 5 (;@1;)
              end
            end
            unreachable
          end
          local.get 3
          local.get 5
          i32.store offset=44
          local.get 3
          i64.const 0
          i64.store offset=36 align=4
          local.get 3
          local.get 1
          i32.store offset=32
          local.get 3
          local.get 1
          i32.store offset=28
          local.get 3
          i32.const -1
          i32.store offset=24
          local.get 3
          local.get 6
          i32.store offset=20
          local.get 3
          i32.const 545
          i32.store offset=16
          local.get 0
          local.get 3
          i32.const 16
          i32.add
          call $fn_337
          local.get 3
          i32.load offset=12
          local.set 1
        end
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=40
      local.get 3
      i64.const 0
      i64.store offset=32 align=4
      local.get 3
      local.get 1
      i32.store offset=28
      local.get 3
      i32.const -1
      i32.store offset=24
      local.get 3
      i64.const -4294966745
      i64.store offset=16 align=4
      local.get 3
      local.get 0
      i32.load offset=20
      i32.store offset=44
      local.get 0
      local.get 3
      i32.const 16
      i32.add
      call $fn_337
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 442
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>::push_back(char) | match: close
  (func $fn_442 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_s offset=11
          local.tee 2
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            i32.const 10
            local.set 3
            local.get 2
            i32.const 10
            i32.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 2
            i32.const 1
            i32.add
            i32.const 127
            i32.and
            i32.store8 offset=11
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=4
          local.tee 2
          local.get 0
          i32.load offset=8
          i32.const 2147483647
          i32.and
          i32.const 1
          i32.sub
          local.tee 3
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.const 1
        local.get 3
        local.get 3
        call $fn_3645
        local.get 3
        local.set 2
      end
      local.get 0
      local.get 2
      i32.const 1
      i32.add
      i32.store offset=4
      local.get 0
      i32.load
      local.set 0
    end
    local.get 0
    local.get 2
    i32.add
    local.tee 0
    i32.const 0
    i32.store8 offset=1
    local.get 0
    local.get 1
    i32.store8)
  ;; Function 443
  ;; Public source: strcpy | match: close
  (func $fn_443 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 0
        local.tee 3
        i32.xor
        i32.const 3
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load8_u
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.const 3
        i32.and
        if  ;; label = @3
          loop  ;; label = @4
            local.get 3
            local.get 1
            i32.load8_u
            local.tee 2
            i32.store8
            local.get 2
            i32.eqz
            br_if 3 (;@1;)
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            i32.const 3
            i32.and
            br_if 0 (;@4;)
          end
        end
        i32.const 16843008
        local.get 1
        i32.load
        local.tee 2
        i32.sub
        local.get 2
        i32.or
        i32.const -2139062144
        i32.and
        i32.const -2139062144
        i32.ne
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 3
          local.get 2
          i32.store
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          local.get 1
          local.tee 2
          i32.const 4
          i32.add
          local.set 1
          i32.const 16843008
          local.get 2
          i32.load offset=4
          local.tee 2
          i32.sub
          local.get 2
          i32.or
          i32.const -2139062144
          i32.and
          i32.const -2139062144
          i32.eq
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 2
      i32.store8
      local.get 2
      i32.const 255
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        local.get 1
        i32.load8_u offset=1
        local.tee 2
        i32.store8 offset=1
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 2
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 444
  ;; Public source: SkTDStorage::reserve(int) | src/core/SkTDArray.cpp | match: exact
  (func $fn_444 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=8
    local.get 1
    i32.lt_s
    if  ;; label = @1
      i32.const 2147483647
      local.set 2
      local.get 1
      i32.const 2147483647
      i32.xor
      local.tee 4
      i32.const 5
      i32.ge_u
      if  ;; label = @2
        i32.const 2147483647
        local.get 1
        local.get 1
        i32.const 4
        i32.add
        i32.const 2
        i32.shr_s
        i32.const 4
        i32.add
        local.tee 1
        i32.add
        local.get 1
        local.get 4
        i32.ge_s
        select
        local.set 2
      end
      local.get 0
      local.get 2
      i32.const 15
      i32.add
      i32.const -16
      i32.and
      local.get 2
      local.get 0
      i32.load
      local.tee 1
      i32.const 1
      i32.eq
      select
      local.tee 2
      i32.store offset=8
      local.get 1
      i64.extend_i32_u
      local.get 2
      i64.extend_i32_u
      i64.mul
      i64.const 32
      i64.shr_u
      i64.const 0
      i64.ne
      if  ;; label = @2
        call $fn_2176
      end
      local.get 0
      local.get 0
      i32.load offset=4
      local.get 1
      local.get 2
      i32.mul
      call $fn_588
      i32.store offset=4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 445
  ;; Public source: GrOp::GenOpClassID() | src/gpu/ganesh/ops/AAConvexPathRenderer.cpp (shared by several files) | match: likely
  (func $fn_445 (type 19) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    i32.const 1837928
    i32.const 1
    i32.atomic.rmw.add
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 333
      i32.store offset=4
      local.get 0
      i32.const 56592
      i32.store
      i32.const 124136
      local.get 0
      call $fn_231
      unreachable
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 446
  ;; Public source: GrQuad::MakeFromRect(SkRect const&, SkMatrix const&) | src/gpu/ganesh/geometry/GrQuad.cpp | match: close
  (func $fn_446 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 2
    i32.load offset=36
    local.tee 4
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 2
      call $fn_252
      local.tee 4
      i32.store offset=36
    end
    local.get 0
    block (result i32)  ;; label = @1
      local.get 4
      i32.const 12
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 2
          local.get 2
          call $fn_252
          local.tee 4
          i32.store offset=36
        end
        local.get 1
        f32.load offset=12
        local.set 6
        local.get 1
        f32.load offset=8
        local.set 7
        local.get 1
        f32.load offset=4
        local.set 8
        local.get 1
        f32.load
        local.set 9
        block  ;; label = @3
          local.get 4
          i32.const 15
          i32.and
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=20
          local.set 10
          local.get 2
          f32.load offset=8
          local.set 11
          local.get 1
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 6
            local.get 10
            f32.add
            local.set 6
            local.get 7
            local.get 11
            f32.add
            local.set 7
            local.get 8
            local.get 10
            f32.add
            local.set 8
            local.get 9
            local.get 11
            f32.add
            local.set 9
            br 1 (;@3;)
          end
          local.get 10
          local.get 6
          local.get 2
          f32.load offset=16
          local.tee 12
          f32.mul
          f32.add
          local.set 6
          local.get 11
          local.get 7
          local.get 2
          f32.load
          local.tee 13
          f32.mul
          f32.add
          local.set 7
          local.get 10
          local.get 8
          local.get 12
          f32.mul
          f32.add
          local.set 8
          local.get 11
          local.get 9
          local.get 13
          f32.mul
          f32.add
          local.set 9
        end
        local.get 3
        local.get 7
        f32.store offset=44
        local.get 3
        local.get 7
        f32.store offset=40
        local.get 3
        local.get 9
        f32.store offset=36
        local.get 3
        local.get 9
        f32.store offset=32
        local.get 3
        local.get 6
        f32.store offset=28
        local.get 3
        local.get 8
        f32.store offset=24
        local.get 3
        local.get 6
        f32.store offset=20
        local.get 3
        local.get 8
        f32.store offset=16
        local.get 3
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        v128.store
        i32.const 0
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.set 4
      local.get 3
      local.get 1
      i32.load offset=8
      local.tee 5
      i32.store offset=76
      local.get 3
      local.get 5
      i32.store offset=72
      local.get 3
      local.get 4
      i32.store offset=68
      local.get 3
      local.get 4
      i32.store offset=64
      local.get 1
      i32.load offset=4
      local.set 4
      local.get 3
      local.get 1
      i32.load offset=12
      local.tee 1
      i32.store offset=60
      local.get 3
      local.get 4
      i32.store offset=56
      local.get 3
      local.get 1
      i32.store offset=52
      local.get 3
      local.get 4
      i32.store offset=48
      local.get 3
      i32.const -64
      i32.sub
      local.get 3
      i32.const 48
      i32.add
      local.get 2
      local.get 3
      i32.const 32
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 3
      call $fn_6399
      local.get 2
      i32.load offset=36
      local.tee 1
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 2
        call $fn_252
        local.tee 1
        i32.store offset=36
      end
      i32.const 0
      local.get 1
      i32.const 16
      i32.and
      br_if 0 (;@1;)
      drop
      i32.const 1
      local.get 2
      call $fn_2069
      br_if 0 (;@1;)
      drop
      local.get 2
      i32.load offset=36
      local.tee 1
      i32.const 192
      i32.and
      i32.const 128
      i32.eq
      if  ;; label = @2
        local.get 2
        i32.const 15
        i32.const 15
        i32.const 15
        i32.const 192
        local.get 2
        f32.load offset=32
        f32.const 0x1p+0 (;=1;)
        f32.ne
        select
        local.get 2
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.get 2
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        select
        local.tee 1
        i32.store offset=36
      end
      i32.const 3
      i32.const 2
      local.get 1
      i32.const 8
      i32.and
      select
    end
    i32.store offset=48
    local.get 0
    local.get 3
    v128.load offset=32
    v128.store align=4
    local.get 0
    local.get 3
    v128.load offset=16
    v128.store offset=16 align=4
    local.get 0
    local.get 3
    v128.load
    v128.store offset=32 align=4
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 447
  ;; Public source: GrSkSLFP::GrSkSLFP(sk_sp<SkRuntimeEffect>, char const*, GrSkSLFP::OptFlags) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: close
  (func $fn_447 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load
    local.tee 4
    i32.load8_u offset=72
    i32.const 2
    i32.and
    if  ;; label = @1
      local.get 3
      i32.const 4
      i32.or
      local.get 3
      local.get 4
      i32.load offset=52
      local.get 4
      i32.load offset=48
      i32.eq
      select
      local.set 3
    end
    local.get 0
    i32.const 43
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.store8 offset=40
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 0
    local.get 3
    i32.store offset=32
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i64.const 17179869184
    i64.store offset=20 align=4
    local.get 0
    local.get 0
    i32.const 8
    i32.add
    i32.store offset=16
    local.get 0
    i32.const 1837160
    i32.store
    local.get 1
    i32.load
    local.set 3
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.store offset=48
    local.get 0
    local.get 3
    i32.store offset=44
    local.get 3
    call $fn_361
    local.set 1
    local.get 0
    i64.const -1
    i64.store offset=56 align=4
    local.get 0
    local.get 1
    i32.store offset=52
    local.get 0
    i32.const -64
    i32.sub
    i64.const -1
    i64.store align=4
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      local.tee 2
      i32.load offset=40
      local.tee 3
      local.get 2
      i32.load offset=36
      local.tee 4
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.sub
      i32.const 24
      i32.div_s
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.add
      i32.const 72
      i32.add
      i32.const 0
      local.get 3
      memory.fill
    end
    local.get 2
    i32.load offset=72
    local.tee 1
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=32
      i32.const 16
      i32.or
      i32.store offset=32
    end
    local.get 1
    i32.const 8
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=32
      i32.const 32
      i32.or
      i32.store offset=32
    end
    local.get 0)
  ;; Function 448
  ;; Public source: hb_bit_set_t::process_(hb_vector_size_t<unsigned long long, 64u> (*)(hb_vector_size_t<unsigned long long, 64u> const&, hb_vector_size_t<unsigned long long, 64u> const&), bool, bool, hb_bit_set_t const&) | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: exact
  (func $fn_448 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.store offset=4
      local.get 0
      i32.load offset=28
      local.set 5
      local.get 4
      i32.load offset=28
      local.set 10
      local.get 9
      i32.const 0
      i32.store offset=76
      local.get 9
      i64.const 0
      i64.store offset=68 align=4
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.const 0
                local.get 5
                i32.const 0
                i32.gt_s
                select
                local.set 6
                block  ;; label = @7
                  local.get 5
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 1073741823
                  i32.gt_u
                  br_if 2 (;@5;)
                  i32.const 0
                  local.get 6
                  i32.const 2
                  i32.shl
                  local.tee 8
                  call $fn_229
                  local.tee 12
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 9
                  local.get 12
                  i32.store offset=76
                  local.get 9
                  local.get 6
                  i32.store offset=68
                  local.get 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  i32.const 0
                  local.get 8
                  memory.fill
                end
                local.get 9
                local.get 6
                i32.store offset=72
              end
              i32.const 0
              local.set 6
              i32.const 0
              local.set 8
              block  ;; label = @6
                local.get 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                loop  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=20
                    local.tee 14
                    local.get 6
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 15
                    i32.load
                    local.tee 13
                    local.get 4
                    i32.load offset=20
                    local.get 8
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.load
                    local.tee 12
                    i32.eq
                    if  ;; label = @9
                      local.get 2
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        local.get 7
                        i32.gt_u
                        if  ;; label = @11
                          local.get 14
                          local.get 7
                          i32.const 3
                          i32.shl
                          i32.add
                          local.get 15
                          i64.load align=4
                          i64.store align=4
                        end
                        local.get 7
                        i32.const 1
                        i32.add
                        local.set 7
                      end
                      local.get 8
                      i32.const 1
                      i32.add
                      local.set 8
                      local.get 6
                      i32.const 1
                      i32.add
                      local.set 6
                      local.get 11
                      i32.const 1
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 12
                    local.get 13
                    i32.gt_u
                    if  ;; label = @9
                      local.get 6
                      i32.const 1
                      i32.add
                      local.set 6
                      local.get 2
                      local.get 11
                      i32.add
                      br 1 (;@8;)
                    end
                    local.get 8
                    i32.const 1
                    i32.add
                    local.set 8
                    local.get 3
                    local.get 11
                    i32.add
                  end
                  local.set 11
                  local.get 5
                  local.get 6
                  i32.le_u
                  br_if 1 (;@6;)
                  local.get 8
                  local.get 10
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              local.get 6
              i32.sub
              i32.const 0
              local.get 2
              select
              local.get 11
              i32.add
              local.get 10
              local.get 8
              i32.sub
              i32.const 0
              local.get 3
              select
              i32.add
              local.set 12
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 9
                i32.const 68
                i32.add
                local.get 7
                call $fn_4613
                local.get 7
                local.set 5
              end
              local.get 0
              local.get 12
              call $fn_473
              i32.eqz
              br_if 3 (;@2;)
              local.get 10
              i32.const 0
              i32.ne
              local.set 13
              local.get 5
              i32.const 0
              i32.ne
              local.set 11
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
              local.get 10
              i32.eqz
              br_if 1 (;@4;)
              local.get 12
              local.set 6
              local.get 5
              local.set 8
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=20
                  local.tee 14
                  local.get 5
                  i32.const 3
                  i32.shl
                  i32.add
                  i32.const 8
                  i32.sub
                  i32.load
                  local.tee 7
                  local.get 4
                  i32.load offset=20
                  local.tee 13
                  local.get 10
                  i32.const 3
                  i32.shl
                  i32.add
                  i32.const 8
                  i32.sub
                  i32.load
                  local.tee 15
                  i32.eq
                  if  ;; label = @8
                    local.get 14
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.tee 6
                    i32.const 3
                    i32.shl
                    local.tee 13
                    i32.add
                    local.get 14
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.tee 5
                    i32.const 3
                    i32.shl
                    local.tee 7
                    i32.add
                    i64.load align=4
                    i64.store align=4
                    local.get 9
                    local.get 0
                    i32.load offset=32
                    local.get 0
                    i32.load offset=20
                    local.get 7
                    i32.add
                    i32.load offset=4
                    i32.const 72
                    i32.mul
                    i32.add
                    i32.const 8
                    i32.add
                    local.get 4
                    i32.load offset=32
                    local.get 4
                    i32.load offset=20
                    local.get 10
                    i32.const 1
                    i32.sub
                    local.tee 10
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.load offset=4
                    i32.const 72
                    i32.mul
                    i32.add
                    i32.const 8
                    i32.add
                    local.get 1
                    call_indirect (type 4)
                    local.get 0
                    i32.load offset=32
                    local.get 0
                    i32.load offset=20
                    local.get 13
                    i32.add
                    i32.load offset=4
                    i32.const 72
                    i32.mul
                    i32.add
                    local.tee 7
                    local.get 9
                    v128.load align=8
                    v128.store offset=8 align=8
                    local.get 7
                    local.get 9
                    v128.load offset=48 align=8
                    v128.store offset=56 align=8
                    local.get 7
                    local.get 9
                    v128.load offset=32 align=8
                    v128.store offset=40 align=8
                    local.get 7
                    local.get 9
                    v128.load offset=16 align=8
                    v128.store offset=24 align=8
                    local.get 0
                    i32.load offset=32
                    local.get 0
                    i32.load offset=20
                    local.get 13
                    i32.add
                    i32.load offset=4
                    i32.const 72
                    i32.mul
                    i32.add
                    i32.const -1
                    i32.store
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 15
                  i32.gt_u
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.set 5
                    local.get 2
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 14
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.tee 6
                    i32.const 3
                    i32.shl
                    i32.add
                    local.get 14
                    local.get 5
                    i32.const 3
                    i32.shl
                    i32.add
                    i64.load align=4
                    i64.store align=4
                    br 1 (;@7;)
                  end
                  local.get 10
                  i32.const 1
                  i32.sub
                  local.set 10
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 14
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.tee 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 7
                  local.get 8
                  i32.store offset=4
                  local.get 7
                  local.get 15
                  i32.store
                  local.get 0
                  i32.load offset=32
                  local.get 8
                  i32.const 72
                  i32.mul
                  i32.add
                  local.get 4
                  i32.load offset=32
                  local.get 13
                  local.get 10
                  i32.const 3
                  i32.shl
                  i32.add
                  i32.load offset=4
                  i32.const 72
                  i32.mul
                  i32.add
                  i32.const 72
                  memory.copy
                  local.get 8
                  i32.const 1
                  i32.add
                  local.set 8
                end
                local.get 10
                i32.const 0
                i32.ne
                local.set 13
                local.get 5
                i32.const 0
                i32.ne
                local.set 11
                local.get 5
                i32.eqz
                br_if 3 (;@3;)
                local.get 10
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 9
            i32.const -1
            i32.store offset=68
            local.get 0
            i32.const 0
            i32.store8
            br 2 (;@2;)
          end
          local.get 5
          local.set 8
          local.get 12
          local.set 6
        end
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 1
          i32.sub
          local.get 5
          i32.const 3
          i32.and
          local.tee 2
          if  ;; label = @4
            i32.const 0
            local.set 11
            loop  ;; label = @5
              local.get 0
              i32.load offset=20
              local.tee 1
              local.get 6
              i32.const 1
              i32.sub
              local.tee 6
              i32.const 3
              i32.shl
              i32.add
              local.get 1
              local.get 5
              i32.const 1
              i32.sub
              local.tee 5
              i32.const 3
              i32.shl
              i32.add
              i64.load align=4
              i64.store align=4
              local.get 11
              i32.const 1
              i32.add
              local.tee 11
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
          end
          i32.const 3
          i32.lt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 0
            i32.load offset=20
            local.tee 1
            local.get 6
            i32.const 3
            i32.shl
            local.tee 7
            i32.add
            i32.const 8
            i32.sub
            local.get 1
            local.get 5
            i32.const 3
            i32.shl
            local.tee 2
            i32.add
            i32.const 8
            i32.sub
            i64.load align=4
            i64.store align=4
            local.get 0
            i32.load offset=20
            local.tee 1
            local.get 7
            i32.add
            i32.const 16
            i32.sub
            local.get 1
            local.get 2
            i32.add
            i32.const 16
            i32.sub
            i64.load align=4
            i64.store align=4
            local.get 0
            i32.load offset=20
            local.tee 1
            local.get 7
            i32.add
            i32.const 24
            i32.sub
            local.get 1
            local.get 2
            i32.add
            i32.const 24
            i32.sub
            i64.load align=4
            i64.store align=4
            local.get 0
            i32.load offset=20
            local.tee 1
            local.get 6
            i32.const 4
            i32.sub
            local.tee 6
            i32.const 3
            i32.shl
            i32.add
            local.get 1
            local.get 5
            i32.const 4
            i32.sub
            local.tee 5
            i32.const 3
            i32.shl
            i32.add
            i64.load align=4
            i64.store align=4
            local.get 5
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 13
        i32.and
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            i32.load offset=20
            local.get 10
            i32.const 1
            i32.sub
            local.tee 10
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            i32.load
            local.set 2
            local.get 0
            i32.load offset=20
            local.get 6
            i32.const 1
            i32.sub
            local.tee 6
            i32.const 3
            i32.shl
            i32.add
            local.tee 1
            local.get 8
            i32.store offset=4
            local.get 1
            local.get 2
            i32.store
            local.get 0
            i32.load offset=32
            local.get 8
            i32.const 72
            i32.mul
            i32.add
            local.get 4
            i32.load offset=32
            local.get 3
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
            i32.const 72
            memory.copy
            local.get 8
            i32.const 1
            i32.add
            local.set 8
            local.get 10
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 12
        call $fn_473
        drop
      end
      local.get 9
      i32.load offset=68
      i32.const 1
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 9
      i32.const 0
      i32.store offset=72
      local.get 9
      i32.load offset=76
      call $free
    end
    local.get 9
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 449
  ;; Public source: SkRGBA4f<(SkAlphaType)3>::toBytes_RGBA() const | src/core/SkColor.cpp | match: exact
  (func $fn_449 (type 1) (param i32) (result i32)
    (local v128 v128)
    local.get 0
    v128.load align=4
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.pmin
    local.tee 1
    f32x4.extract_lane 3
    i32.trunc_sat_f32_u
    i32.const 24
    i32.shl
    i32.const 0
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.gt
    local.tee 2
    i32x4.extract_lane 3
    i32.const 1
    i32.and
    select
    local.get 1
    f32x4.extract_lane 2
    i32.trunc_sat_f32_u
    i32.const 16
    i32.shl
    i32.const 0
    local.get 2
    i32x4.extract_lane 2
    i32.const 1
    i32.and
    select
    i32.or
    local.get 1
    f32x4.extract_lane 1
    i32.trunc_sat_f32_u
    i32.const 8
    i32.shl
    i32.const 0
    local.get 2
    i32x4.extract_lane 1
    i32.const 1
    i32.and
    select
    local.get 1
    f32x4.extract_lane 0
    i32.trunc_sat_f32_u
    i32.const 0
    local.get 2
    i32x4.extract_lane 0
    i32.const 1
    i32.and
    select
    i32.or
    i32.or)
  ;; Function 450
  ;; Public source: _uhash_create(int (*)(UElement), signed char (*)(UElement, UElement), signed char (*)(UElement, UElement), int, UErrorCode*) | third_party/externals/icu/source/common/uhash.cpp | match: exact
  (func $fn_450 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 4
      i32.load
      i32.const 0
      i32.le_s
      if (result i32)  ;; label = @2
        i32.const 52
        call $fn_228
        local.tee 5
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 7
          i32.store
          i32.const 0
          return
        end
        block  ;; label = @3
          local.get 4
          i32.load
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 5
            i64.const 0
            i64.store offset=16 align=4
            local.get 5
            local.get 2
            i32.store offset=12
            local.get 5
            local.get 1
            i32.store offset=8
            local.get 5
            local.get 0
            i32.store offset=4
            local.get 5
            local.get 3
            i32.store8 offset=48
            local.get 5
            i64.const 1056964608
            i64.store offset=40 align=4
            local.get 5
            local.get 3
            i32.const 2
            i32.shl
            i32.const 536224
            i32.add
            i32.load
            local.tee 1
            i32.store offset=28
            local.get 5
            local.get 1
            i32.const 12
            i32.mul
            local.tee 0
            call $fn_228
            local.tee 6
            i32.store
            local.get 6
            br_if 1 (;@3;)
            local.get 4
            i32.const 7
            i32.store
          end
          local.get 5
          i32.const 1
          i32.store8 offset=49
          br 2 (;@1;)
        end
        local.get 0
        local.get 6
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 6
          i32.const 0
          i32.store offset=8
          local.get 6
          i64.const 2147483649
          i64.store align=4
          local.get 6
          i32.const 12
          i32.add
          local.tee 6
          local.get 0
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 5
        i32.const 0
        i32.store offset=36
        local.get 5
        i32.const 0
        i32.store offset=24
        local.get 5
        local.get 1
        f32.convert_i32_s
        f32.const 0x1p-1 (;=0.5;)
        f32.mul
        i32.trunc_sat_f32_s
        i32.store offset=32
        local.get 4
        i32.load
        local.get 5
        i32.const 1
        i32.store8 offset=49
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        local.get 5
      else
        i32.const 0
      end
      return
    end
    local.get 5
    call $fn_214
    i32.const 0)
  ;; Function 451
  ;; Public source: SkSL::TProgramVisitor<SkSL::ProgramVisitorTypes>::visitStatement(SkSL::Statement const&) | src/sksl/SkSLAnalysis.cpp | match: exact
  ;; Initial table slot: 2176, 2488
  (func $fn_451 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.load offset=8
                              i32.const 12
                              i32.sub
                              br_table 0 (;@13;) 11 (;@2;) 11 (;@2;) 11 (;@2;) 1 (;@12;) 2 (;@11;) 3 (;@10;) 4 (;@9;) 11 (;@2;) 5 (;@8;) 6 (;@7;) 9 (;@4;) 7 (;@6;) 8 (;@5;)
                            end
                            local.get 1
                            i32.load offset=28
                            local.tee 3
                            i32.eqz
                            br_if 10 (;@2;)
                            local.get 1
                            i32.load offset=24
                            local.tee 1
                            local.get 3
                            i32.const 2
                            i32.shl
                            i32.add
                            local.set 3
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.load
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 1
                                local.get 0
                                i32.load
                                i32.load offset=24
                                call_indirect (type 3)
                                i32.eqz
                                br_if 0 (;@14;)
                                br 13 (;@1;)
                              end
                              local.get 1
                              i32.const 4
                              i32.add
                              local.tee 1
                              local.get 3
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            br 10 (;@2;)
                          end
                          local.get 0
                          local.get 1
                          i32.const 16
                          i32.add
                          local.get 0
                          i32.load
                          i32.load offset=20
                          call_indirect (type 3)
                          br_if 10 (;@1;)
                          i32.const 24
                          local.set 2
                          local.get 1
                          i32.const 12
                          i32.add
                          br 8 (;@3;)
                        end
                        i32.const 20
                        local.set 2
                        local.get 1
                        i32.const 12
                        i32.add
                        br 7 (;@3;)
                      end
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=28
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 1
                        i32.const 28
                        i32.add
                        local.get 0
                        i32.load
                        i32.load offset=24
                        call_indirect (type 3)
                        i32.eqz
                        br_if 0 (;@10;)
                        br 9 (;@1;)
                      end
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=32
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 1
                        i32.const 32
                        i32.add
                        local.get 0
                        i32.load
                        i32.load offset=20
                        call_indirect (type 3)
                        i32.eqz
                        br_if 0 (;@10;)
                        br 9 (;@1;)
                      end
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=36
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 1
                        i32.const 36
                        i32.add
                        local.get 0
                        i32.load
                        i32.load offset=20
                        call_indirect (type 3)
                        i32.eqz
                        br_if 0 (;@10;)
                        br 9 (;@1;)
                      end
                      i32.const 24
                      local.set 2
                      local.get 1
                      i32.const 40
                      i32.add
                      br 6 (;@3;)
                    end
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=12
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 1
                      i32.const 12
                      i32.add
                      local.get 0
                      i32.load
                      i32.load offset=20
                      call_indirect (type 3)
                      i32.eqz
                      br_if 0 (;@9;)
                      br 8 (;@1;)
                    end
                    block  ;; label = @9
                      local.get 1
                      i32.load offset=16
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 1
                      i32.const 16
                      i32.add
                      local.get 0
                      i32.load
                      i32.load offset=24
                      call_indirect (type 3)
                      i32.eqz
                      br_if 0 (;@9;)
                      br 8 (;@1;)
                    end
                    local.get 1
                    i32.load offset=20
                    i32.eqz
                    br_if 6 (;@2;)
                    i32.const 24
                    local.set 2
                    local.get 1
                    i32.const 20
                    i32.add
                    br 5 (;@3;)
                  end
                  local.get 1
                  i32.load offset=12
                  i32.eqz
                  br_if 5 (;@2;)
                  i32.const 20
                  local.set 2
                  local.get 1
                  i32.const 12
                  i32.add
                  br 4 (;@3;)
                end
                local.get 0
                local.get 1
                i32.const 12
                i32.add
                local.get 0
                i32.load
                i32.load offset=20
                call_indirect (type 3)
                br_if 5 (;@1;)
                i32.const 24
                local.set 2
                local.get 1
                i32.const 16
                i32.add
                br 3 (;@3;)
              end
              local.get 1
              i32.load offset=24
              i32.eqz
              br_if 3 (;@2;)
              i32.const 20
              local.set 2
              local.get 1
              i32.const 24
              i32.add
              br 2 (;@3;)
            end
            unreachable
          end
          i32.const 24
          local.set 2
          local.get 1
          i32.const 24
          i32.add
        end
        local.get 0
        i32.load
        local.get 2
        i32.add
        i32.load
        call_indirect (type 3)
        local.set 2
      end
      local.get 2
      return
    end
    i32.const 1)
  ;; Function 452
  ;; Public source: png_read_data | third_party/externals/libpng/pngrio.c | match: exact
  (func $fn_452 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    i32.load offset=184
    local.tee 3
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      call_indirect (type 4)
      return
    end
    local.get 0
    i32.const 47544
    call $fn_284
    unreachable)
  ;; Function 453
  ;; Public source: FT_Stream_EnterFrame | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_453 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 4
          if  ;; label = @4
            i32.const 85
            local.set 3
            local.get 1
            local.get 2
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=28
            local.set 3
            block  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 1
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 3
                  local.get 1
                  local.get 3
                  i32.load offset=4
                  call_indirect (type 3)
                  local.tee 2
                  br_if 2 (;@5;)
                  i32.const 64
                  br 1 (;@6;)
                end
                local.get 1
                i32.eqz
                br_if 4 (;@2;)
                i32.const 6
              end
              local.get 0
              i32.const 0
              i32.store
              return
            end
            local.get 0
            i32.load offset=20
            local.set 4
            br 3 (;@1;)
          end
          i32.const 85
          local.set 3
          local.get 2
          local.get 0
          i32.load offset=8
          local.tee 4
          i32.le_u
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.sub
          local.get 1
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 4
          i32.add
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load
          local.get 4
          i32.add
          local.tee 2
          i32.store offset=32
          local.get 0
          local.get 1
          local.get 2
          i32.add
          i32.store offset=36
          i32.const 0
          local.set 3
        end
        local.get 3
        return
      end
      i32.const 0
      local.set 2
    end
    local.get 0
    local.get 2
    i32.store
    local.get 0
    local.get 0
    i32.load offset=8
    local.get 2
    local.get 1
    local.get 4
    call_indirect (type 8)
    local.set 4
    local.get 0
    i32.load
    local.set 2
    local.get 1
    local.get 4
    i32.le_u
    if (result i32)  ;; label = @1
      i32.const 0
    else
      local.get 2
      if  ;; label = @2
        local.get 3
        local.get 2
        local.get 3
        i32.load offset=8
        call_indirect (type 2)
      end
      i32.const 0
      local.set 2
      local.get 0
      i32.const 0
      i32.store
      i32.const 85
    end
    local.get 0
    local.get 2
    i32.store offset=32
    local.get 0
    local.get 1
    local.get 2
    i32.add
    i32.const 0
    local.get 2
    select
    i32.store offset=36
    local.get 0
    local.get 0
    i32.load offset=8
    local.get 4
    i32.add
    i32.store offset=8)
  ;; Function 454
  ;; Public source: skgpu::ganesh::SurfaceDrawContext::addDrawOp(GrClip const*, std::__2::unique_ptr<GrOp, std::__2::default_delete<GrOp>>, std::__2::function<void (GrOp*, unsigned int)> const&) | src/gpu/ganesh/SurfaceDrawContext.cpp | match: likely
  (func $fn_454 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 5
        local.get 5
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        i32.load offset=16
        local.tee 5
        i32.load8_u offset=64
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.const 48
          i32.add
          local.get 4
          i32.const 56
          i32.add
          i32.const 45799
          call $fn_236
          local.tee 5
          call $fn_352
          local.get 5
          call $fn_209
          drop
        end
        local.get 4
        local.get 2
        v128.load offset=20 align=4
        v128.store offset=112
        block  ;; label = @3
          local.get 2
          i32.load16_u offset=14
          local.tee 5
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          f32.load offset=112
          local.set 17
          local.get 5
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.const 112
            i32.add
            i32.const 4
            i32.or
            local.get 17
            f32x4.splat
            v128.load32_lane 1
            local.get 4
            v128.load64_zero offset=120
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            v128.const i32x4 0xbf000000 0xbf000000 0x3f000000 0x3f000000
            f32x4.add
            v128.store offset=112
            br 1 (;@3;)
          end
          local.get 4
          local.get 4
          f32.load offset=124
          local.tee 22
          f32.ceil
          local.tee 18
          f32.store offset=124
          local.get 4
          local.get 4
          f32.load offset=120
          local.tee 23
          f32.ceil
          local.tee 19
          f32.store offset=120
          local.get 4
          local.get 4
          f32.load offset=116
          local.tee 24
          f32.floor
          local.tee 20
          f32.store offset=116
          local.get 4
          local.get 17
          f32.floor
          local.tee 21
          f32.store offset=112
          local.get 17
          local.get 21
          f32.eq
          if  ;; label = @4
            local.get 4
            local.get 21
            f32.const -0x1p+0 (;=-1;)
            f32.add
            f32.store offset=112
          end
          local.get 20
          local.get 24
          f32.eq
          if  ;; label = @4
            local.get 4
            local.get 20
            f32.const -0x1p+0 (;=-1;)
            f32.add
            f32.store offset=116
          end
          local.get 19
          local.get 23
          f32.eq
          if  ;; label = @4
            local.get 4
            local.get 19
            f32.const 0x1p+0 (;=1;)
            f32.add
            f32.store offset=120
          end
          local.get 18
          local.get 22
          f32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 18
          f32.const 0x1p+0 (;=1;)
          f32.add
          f32.store offset=124
        end
        local.get 0
        i32.load offset=8
        local.tee 5
        i64.load offset=120
        local.set 15
        local.get 4
        i32.const 48
        i32.add
        local.get 5
        call $fn_486
        local.get 4
        i32.const 0
        i32.store offset=104
        local.get 4
        i32.const 0
        i32.store offset=84
        local.get 4
        i32.const 0
        i32.store8 offset=80
        local.get 4
        local.get 4
        i64.load offset=48
        local.tee 16
        i64.store offset=56
        local.get 4
        i64.const 0
        i64.store offset=64
        local.get 4
        local.get 16
        i64.store32 offset=72
        local.get 4
        local.get 16
        i64.const 32
        i64.shr_u
        i64.store32 offset=76
        local.get 4
        local.get 15
        i64.const 32
        i64.shr_u
        i64.store32 offset=16
        local.get 4
        local.get 15
        i64.store32 offset=12
        local.get 4
        i64.const 0
        i64.store offset=4 align=4
        local.get 4
        i32.const -64
        i32.sub
        local.tee 5
        local.get 5
        local.get 4
        i32.const 4
        i32.add
        call $fn_248
        i32.eqz
        if  ;; label = @3
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=8
        end
        local.get 4
        i32.const 0
        i32.store offset=108
        local.get 2
        local.get 2
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            if  ;; label = @5
              local.get 1
              local.get 0
              i32.load offset=4
              local.get 0
              local.get 2
              local.get 5
              if (result i32)  ;; label = @6
                i32.const 2
              else
                local.get 2
                i32.load16_u offset=14
                i32.const 1
                i32.and
              end
              local.get 4
              i32.const 56
              i32.add
              local.get 4
              i32.const 112
              i32.add
              local.get 1
              i32.load
              i32.load offset=12
              call_indirect (type 17)
              i32.const 2
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 0
            i32.load offset=8
            i64.load offset=120
            local.set 15
            local.get 4
            i64.const 0
            i64.store offset=4 align=4
            local.get 4
            local.get 15
            i32.wrap_i64
            f32.convert_i32_s
            f32.store offset=12
            local.get 4
            local.get 15
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            f32.convert_i32_s
            f32.store offset=16
            local.get 4
            i32.const 112
            i32.add
            local.get 4
            i32.const 4
            i32.add
            call $fn_329
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=28
          local.tee 1
          i32.const 37
          i32.ge_u
          br_if 2 (;@1;)
          local.get 4
          i32.const 44
          i32.add
          local.get 2
          local.get 0
          i32.load offset=4
          i32.load offset=8
          i32.load offset=120
          local.get 4
          i32.const 56
          i32.add
          local.get 1
          i32.const 2
          i32.shl
          i32.const 864404
          i32.add
          i32.load
          local.get 2
          i32.load
          i32.load offset=40
          call_indirect (type 9)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=44
          call_indirect (type 1)
          local.set 13
          i32.const 1
          local.set 1
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 13
            local.get 0
            i32.load8_u offset=68
            i32.and
            local.set 1
          end
          local.get 2
          i32.const 20
          i32.add
          local.tee 10
          local.get 4
          v128.load offset=112
          v128.store align=4
          local.get 2
          i32.const 0
          i32.store16 offset=14
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=68
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              i32.load offset=8
              i32.load offset=120
              i32.load8_u offset=17
              i32.const 64
              i32.and
              if  ;; label = @6
                local.get 0
                i32.load offset=8
                local.tee 5
                if (result i32)  ;; label = @7
                  local.get 5
                  local.get 5
                  i32.load
                  i32.load offset=12
                  call_indirect (type 1)
                else
                  i32.const 0
                end
                i32.eqz
                local.get 1
                i32.and
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            call $fn_1161
            i32.load8_u offset=104
            br_if 0 (;@4;)
            local.get 0
            call $fn_1161
            i32.load8_u offset=164
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            call $fn_1160
            i32.const 1
            i32.store8 offset=137
          end
          local.get 4
          i32.const 0
          i32.store offset=40
          local.get 4
          i64.const 2305843009750564864
          i64.store offset=32 align=4
          local.get 4
          v128.const i32x4 0x00000000 0x00000000 0xe0000000 0xe0000000
          v128.store offset=16 align=4
          local.get 4
          i32.const 12816
          i32.store16 offset=12
          local.get 4
          i64.const 0
          i64.store offset=4 align=4
          block  ;; label = @4
            local.get 4
            i32.load8_u offset=44
            i32.const 4
            i32.and
            if  ;; label = @5
              local.get 4
              i32.const 4
              i32.add
              local.set 5
              global.get 0
              i32.const 96
              i32.sub
              local.tee 7
              global.set 0
              block  ;; label = @6
                local.get 0
                i32.const 8
                i32.add
                local.tee 8
                i32.load
                local.tee 9
                if (result i32)  ;; label = @7
                  local.get 9
                  local.get 9
                  i32.load
                  i32.load offset=20
                  call_indirect (type 1)
                else
                  i32.const 0
                end
                i32.load8_u offset=6
                local.tee 14
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 0
                  i32.load offset=4
                  i32.load offset=8
                  i32.load offset=120
                  local.get 8
                  i32.load
                  local.tee 9
                  if (result i32)  ;; label = @8
                    local.get 9
                    local.get 9
                    i32.load
                    i32.load offset=20
                    call_indirect (type 1)
                  else
                    i32.const 0
                  end
                  local.get 1
                  local.get 0
                  call $fn_1161
                  i32.load8_u offset=104
                  i32.or
                  i32.const 1
                  i32.and
                  call $fn_3932
                  local.tee 9
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=68
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  call $fn_1161
                  local.get 1
                  br_if 0 (;@7;)
                  i32.load8_u offset=104
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=4
                  i32.load offset=8
                  i32.load offset=120
                  local.get 8
                  i32.load
                  local.tee 6
                  if (result i32)  ;; label = @8
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load offset=20
                    call_indirect (type 1)
                  else
                    i32.const 0
                  end
                  i32.const 0
                  call $fn_3932
                  local.tee 6
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  call $fn_1160
                  i32.const 1
                  i32.store8 offset=137
                  local.get 6
                  local.set 9
                end
                local.get 9
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 8
                  i32.load
                  local.tee 6
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 5
                  i32.load
                  local.set 8
                  local.get 0
                  i32.load16_u offset=16
                  local.set 10
                  local.get 0
                  i32.load offset=12
                  local.set 11
                  local.get 5
                  local.get 6
                  i32.store
                  local.get 8
                  if  ;; label = @8
                    local.get 8
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 8
                      local.get 8
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                    end
                    local.get 5
                    i32.load
                    local.set 6
                  end
                  local.get 5
                  local.get 10
                  i32.store16 offset=8
                  local.get 5
                  local.get 11
                  i32.store offset=4
                  local.get 6
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    v128.const i32x4 0xe0000000 0xe0000000 0x20000000 0x20000000
                    v128.store offset=20 align=4
                  end
                  local.get 5
                  local.get 9
                  i32.store offset=36
                  local.get 5
                  i64.const 0
                  i64.store offset=12 align=4
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=68
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  i32.load
                  local.tee 6
                  if (result i32)  ;; label = @8
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load offset=12
                    call_indirect (type 1)
                  else
                    i32.const 0
                  end
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=4
                  i32.load offset=8
                  i32.load offset=120
                  local.tee 6
                  i32.load8_u offset=17
                  i32.const 64
                  i32.and
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 6
                  i32.load
                  i32.load offset=76
                  call_indirect (type 1)
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  call $fn_1161
                  local.tee 6
                  i32.load offset=1972
                  local.get 6
                  i32.load offset=112
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    call $fn_1160
                    drop
                  end
                  local.get 0
                  call $fn_1161
                  i32.const 1
                  i32.store8 offset=137
                  local.get 0
                  i32.load offset=8
                  local.tee 6
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 7
                  local.get 6
                  i32.store offset=84
                  local.get 7
                  local.get 0
                  i32.load16_u offset=16
                  i32.store16 offset=92
                  local.get 7
                  local.get 0
                  i32.load offset=12
                  i32.store offset=88
                  local.get 7
                  i32.load offset=84
                  local.set 8
                  local.get 7
                  i32.const 0
                  i32.store offset=84
                  local.get 5
                  i32.load
                  local.set 6
                  local.get 5
                  local.get 8
                  i32.store
                  block  ;; label = @8
                    local.get 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 5
                  local.get 7
                  i32.load offset=88
                  i32.store offset=4
                  local.get 5
                  local.get 7
                  i32.load16_u offset=92
                  i32.store16 offset=8
                  local.get 5
                  i32.load
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i64.const 2305843009750564864
                    i64.store offset=28 align=4
                    local.get 5
                    v128.const i32x4 0x00000000 0x00000000 0xe0000000 0xe0000000
                    v128.store offset=12 align=4
                  end
                  block  ;; label = @8
                    local.get 7
                    i32.load offset=84
                    local.tee 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 5
                  local.get 9
                  i32.store offset=36
                  local.get 5
                  i64.const 0
                  i64.store offset=12 align=4
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=28
                local.set 11
                local.get 7
                i32.const 82
                i32.add
                local.get 0
                i32.load offset=4
                i32.load offset=8
                i32.load offset=120
                local.tee 12
                local.get 8
                i32.load
                local.tee 6
                if (result i32)  ;; label = @7
                  local.get 6
                  local.get 6
                  i32.load
                  i32.load offset=20
                  call_indirect (type 1)
                else
                  i32.const 0
                end
                local.get 11
                local.get 12
                i32.load
                i32.load offset=48
                call_indirect (type 6)
                local.get 7
                i32.const 48
                i32.add
                local.tee 6
                local.get 0
                i32.load offset=8
                call $fn_486
                local.get 7
                i64.const 0
                i64.store offset=64
                local.get 7
                local.get 7
                i64.load offset=48 align=4
                i64.store offset=72
                local.get 7
                i32.load8_u offset=83
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                  v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                  local.get 10
                  v128.load64_zero align=4
                  f32x4.floor
                  f32x4.pmin
                  f32x4.pmax
                  i32x4.trunc_sat_f32x4_s
                  v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
                  i32x4.max_s
                  v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                  v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                  local.get 10
                  v128.load64_zero offset=8 align=4
                  f32x4.ceil
                  f32x4.pmin
                  f32x4.pmax
                  i32x4.trunc_sat_f32x4_s
                  v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
                  i32x4.min_s
                  i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                  v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
                  i32x4.add
                  v128.store offset=48
                  local.get 7
                  i32.const -64
                  i32.sub
                  local.tee 8
                  local.get 8
                  local.get 6
                  call $fn_248
                  drop
                  local.get 5
                  local.get 7
                  v128.load offset=64 align=8
                  v128.store offset=20 align=4
                end
                local.get 7
                i64.load offset=64
                local.set 15
                local.get 7
                i32.load8_u offset=82
                local.set 8
                local.get 0
                i32.load offset=4
                local.set 10
                local.get 0
                i32.load offset=8
                local.tee 6
                if  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.atomic.rmw.add offset=4
                  drop
                end
                local.get 7
                local.get 6
                i32.store offset=44
                local.get 0
                i32.load offset=12
                local.set 6
                local.get 7
                local.get 7
                v128.load offset=64 align=8
                v128.store offset=16 align=8
                local.get 7
                i64.const 0
                i64.store offset=36 align=4
                local.get 7
                i64.const 0
                i64.store offset=8
                local.get 7
                i32.const 48
                i32.add
                local.get 10
                local.get 7
                i32.const 44
                i32.add
                local.get 6
                i32.const 0
                local.get 7
                i32.const 16
                i32.add
                local.get 8
                i32.const 1
                local.get 7
                i32.const 8
                i32.add
                local.get 8
                i32.const 0
                call $fn_2738
                block  ;; label = @7
                  local.get 7
                  i32.load offset=44
                  local.tee 6
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 6
                  i32.load
                  i32.load offset=4
                  call_indirect (type 0)
                end
                local.get 7
                i32.load offset=48
                local.set 10
                local.get 7
                i32.const 0
                i32.store offset=48
                local.get 5
                i32.load
                local.set 6
                local.get 0
                i32.load16_u offset=16
                local.set 11
                local.get 0
                i32.load offset=12
                local.set 12
                local.get 5
                local.get 10
                i32.store
                local.get 6
                if  ;; label = @7
                  local.get 6
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 6
                    local.get 6
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 5
                  i32.load
                  local.set 10
                end
                local.get 5
                local.get 11
                i32.store16 offset=8
                local.get 5
                local.get 12
                i32.store offset=4
                local.get 10
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  v128.const i32x4 0xe0000000 0xe0000000 0x20000000 0x20000000
                  v128.store offset=20 align=4
                end
                local.get 5
                local.get 9
                i32.store offset=36
                local.get 5
                i64.const 0
                local.get 15
                local.get 8
                select
                i64.store offset=12 align=4
                local.get 7
                i32.load offset=48
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                local.get 5
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 7
              i32.const 96
              i32.add
              global.set 0
              local.get 14
              i32.const 1
              i32.xor
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            call $fn_1161
            local.set 5
            local.get 3
            i32.load offset=16
            local.tee 3
            if  ;; label = @5
              local.get 5
              i32.load offset=48
              local.set 9
              local.get 4
              local.get 2
              i32.store offset=48
              local.get 4
              local.get 9
              i32.store offset=140
              local.get 3
              local.get 4
              i32.const 48
              i32.add
              local.get 4
              i32.const 140
              i32.add
              local.get 3
              i32.load
              i32.load offset=24
              call_indirect (type 4)
            end
            local.get 13
            if  ;; label = @5
              local.get 0
              call $fn_6314
            end
            local.get 5
            local.get 0
            i32.load offset=4
            local.tee 0
            i32.load offset=36
            local.tee 3
            local.get 2
            local.get 1
            local.get 4
            i32.const 44
            i32.add
            local.get 4
            i32.const 56
            i32.add
            local.get 4
            i32.const 4
            i32.add
            local.get 3
            local.get 0
            i32.load offset=8
            i32.load offset=120
            call $fn_6404
            i32.const 0
            local.set 2
          end
          local.get 4
          i32.load offset=4
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=108
        local.set 0
        local.get 4
        i32.const 0
        i32.store offset=108
        local.get 0
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=84
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=88
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.sub
        local.tee 1
        i32.store
        local.get 1
        br_if 0 (;@2;)
        local.get 0
        call $free
      end
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 4
      i32.const 144
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 455
  ;; Public source: SkPDFDict::insertName(char const*, char const*) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_455 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 6
    i32.store8 offset=12
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 3
    i32.const 6
    i32.store8 offset=4
    local.get 3
    local.get 2
    i32.store
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        call $fn_773
        i32.const 16
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      call $fn_807
    end
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=4
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load
      local.set 0
      local.get 3
      i32.const 0
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=12
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        i32.const 8
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=8
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 456
  ;; Public source: VP8LReadBits | third_party/externals/libwebp/src/utils/bit_reader_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_456 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 24
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=20
        local.tee 3
        local.get 1
        i32.add
        local.tee 2
        i32.store offset=20
        local.get 1
        i32.const 2
        i32.shl
        i32.const 838272
        i32.add
        i32.load
        local.get 0
        i64.load
        local.tee 9
        local.get 3
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shr_u
        i32.wrap_i64
        i32.and
        local.set 5
        local.get 2
        i32.const 8
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=16
        local.tee 4
        local.get 0
        i32.load offset=12
        local.tee 6
        local.get 4
        local.get 6
        i32.gt_u
        select
        local.set 7
        local.get 4
        local.set 1
        loop  ;; label = @3
          local.get 1
          local.get 7
          i32.ne
          if  ;; label = @4
            local.get 0
            local.get 9
            i64.const 8
            i64.shr_u
            local.tee 10
            i64.store
            local.get 0
            i32.load offset=8
            local.get 1
            i32.add
            i64.load8_u
            local.set 9
            local.get 0
            local.get 2
            i32.const 8
            i32.sub
            local.tee 3
            i32.store offset=20
            local.get 0
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            i32.store offset=16
            local.get 0
            local.get 9
            i64.const 56
            i64.shl
            local.get 10
            i64.or
            local.tee 9
            i64.store
            local.get 2
            i32.const 15
            i32.gt_s
            local.get 3
            local.set 2
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 2
        i32.const 65
        i32.lt_u
        br_if 1 (;@1;)
        local.get 4
        local.get 6
        i32.gt_u
        br_if 1 (;@1;)
      end
      local.get 0
      i64.const 4294967296
      i64.store offset=20 align=4
    end
    local.get 5)
  ;; Function 457
  ;; Public source: VP8LoadFinalBytes | third_party/externals/libwebp/src/utils/bit_reader_utils.c | match: exact
  (func $fn_457 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    local.get 0
    i32.load offset=16
    i32.lt_u
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 1
      i32.add
      i32.store offset=12
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const 8
      i32.add
      i32.store offset=8
      local.get 0
      local.get 1
      i32.load8_u
      local.get 0
      i32.load
      i32.const 8
      i32.shl
      i32.or
      i32.store
      return
    end
    local.get 0
    i32.load offset=24
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store offset=24
      local.get 0
      local.get 0
      i32.load
      i32.const 8
      i32.shl
      i32.store
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const 8
      i32.add
      i32.store offset=8
      return
    end
    local.get 0
    i32.const 0
    i32.store offset=8)
  ;; Function 458
  ;; Public source: SkRect::Bounds(SkSpan<SkPoint const, 4294967295ul>) | src/core/SkRect.cpp | match: exact
  (func $fn_458 (type 2) (param i32 i32)
    (local i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128)
    local.get 1
    i32.load offset=4
    local.tee 3
    i32.eqz
    if  ;; label = @1
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const 1
      i32.store8 offset=16
      return
    end
    local.get 1
    i32.load
    local.tee 2
    v128.load64_zero align=1
    local.tee 18
    f32x4.extract_lane 1
    local.set 6
    local.get 18
    f32x4.extract_lane 0
    local.set 7
    block (result i32)  ;; label = @1
      local.get 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.const 8
        i32.add
        local.set 1
        local.get 6
        local.set 4
        local.get 7
        local.set 5
        i32.const -1
        br 1 (;@1;)
      end
      local.get 2
      i32.const 16
      i32.add
      local.set 1
      local.get 2
      f32.load offset=12 align=1
      local.set 4
      local.get 2
      f32.load offset=8 align=1
      local.set 5
      i32.const -2
    end
    local.set 2
    local.get 4
    f32.const 0x0p+0 (;=0;)
    f32.mul
    local.set 14
    local.get 5
    f32.const 0x0p+0 (;=0;)
    f32.mul
    local.set 15
    local.get 18
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.mul
    local.set 18
    block  ;; label = @1
      local.get 2
      local.get 3
      i32.add
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.set 8
        local.get 5
        local.set 9
        local.get 6
        local.set 10
        local.get 7
        local.set 11
        br 1 (;@1;)
      end
      local.get 7
      local.set 11
      local.get 6
      local.set 10
      local.get 5
      local.set 9
      local.get 4
      local.set 8
      loop  ;; label = @2
        local.get 1
        f32.load offset=12 align=1
        local.tee 12
        local.get 8
        local.get 8
        local.get 12
        f32.lt
        select
        local.set 8
        local.get 1
        f32.load offset=8 align=1
        local.tee 13
        local.get 9
        local.get 9
        local.get 13
        f32.lt
        select
        local.set 9
        local.get 12
        local.get 4
        local.get 4
        local.get 12
        f32.gt
        select
        local.set 4
        local.get 13
        local.get 5
        local.get 5
        local.get 13
        f32.gt
        select
        local.set 5
        local.get 1
        v128.load64_zero align=1
        local.tee 19
        f32x4.extract_lane 1
        local.tee 16
        local.get 10
        local.get 10
        local.get 16
        f32.lt
        select
        local.set 10
        local.get 19
        f32x4.extract_lane 0
        local.tee 17
        local.get 11
        local.get 11
        local.get 17
        f32.lt
        select
        local.set 11
        local.get 16
        local.get 6
        local.get 6
        local.get 16
        f32.gt
        select
        local.set 6
        local.get 17
        local.get 7
        local.get 7
        local.get 17
        f32.gt
        select
        local.set 7
        local.get 1
        i32.const 16
        i32.add
        local.set 1
        local.get 14
        local.get 12
        f32.mul
        local.set 14
        local.get 15
        local.get 13
        f32.mul
        local.set 15
        local.get 18
        local.get 19
        f32x4.mul
        local.set 18
        local.get 2
        i32.const 2
        i32.sub
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 18
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      f32x4.mul
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      f32x4.eq
      local.tee 18
      i64x2.extract_lane 0
      local.get 18
      i64x2.extend_low_i32x4_s
      i64x2.extract_lane 1
      i64.and
      i32.wrap_i64
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 15
      f32.const 0x0p+0 (;=0;)
      f32.mul
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 14
      f32.const 0x0p+0 (;=0;)
      f32.mul
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 8
      local.get 10
      local.get 8
      local.get 10
      f32.gt
      select
      f32.store offset=12
      local.get 0
      local.get 9
      local.get 11
      local.get 9
      local.get 11
      f32.gt
      select
      f32.store offset=8
      local.get 0
      local.get 4
      local.get 6
      local.get 4
      local.get 6
      f32.lt
      select
      f32.store offset=4
      local.get 0
      local.get 5
      local.get 7
      local.get 5
      local.get 7
      f32.lt
      select
      f32.store
      local.get 0
      i32.const 1
      i32.store8 offset=16
      return
    end
    local.get 0
    i32.const 0
    i32.store8
    local.get 0
    i32.const 0
    i32.store8 offset=16)
  ;; Function 459
  (func $fn_459 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      call $fn_5095
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=24
      call_indirect (type 1)
      local.get 1
      i32.eq
      if  ;; label = @2
        local.get 2
        return
      end
      local.get 0
      i32.load8_u offset=97
      i32.const 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store8 offset=97
        local.get 0
        local.get 0
        i32.load offset=4
        i32.store
      end
      local.get 2
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    i32.const 0)
  ;; Function 460
  ;; Public source: SkRuntimeEffect::MakeForShader(SkString, SkRuntimeEffect::Options const&) | src/core/SkRuntimeEffect.cpp | match: exact
  ;; Initial table slot: 2754
  ;; Direct callers in the API: pencil_runtime_effect_make_for_shader
  (func $fn_460 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load8_u offset=12
    local.set 4
    local.get 0
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    call $fn_234
    local.tee 0
    local.get 2
    i32.const 9
    i32.const 6
    local.get 4
    select
    call $fn_3366
    local.get 0
    call $fn_209
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 461
  ;; Public source: SkSL::FunctionDeclaration::description() const | src/sksl/ir/SkSLFunctionDeclaration.cpp | match: close
  ;; Initial table slot: 2474
  (func $fn_461 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=48
      local.tee 5
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 40
        i32.add
        local.set 3
        br 1 (;@1;)
      end
      local.get 2
      i32.const 28
      i32.add
      local.tee 3
      local.get 1
      i32.const 48
      i32.add
      call $fn_1533
      local.get 2
      local.get 3
      i32.const 115968
      i32.const 1
      call $fn_212
      local.tee 3
      i32.load offset=8
      i32.store offset=48
      local.get 2
      local.get 3
      i64.load align=4
      i64.store offset=40
    end
    local.get 3
    i64.const 0
    i64.store align=4
    local.get 3
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      local.get 1
      i32.load offset=44
      local.tee 3
      local.get 3
      i32.load
      i32.load offset=100
      call_indirect (type 1)
      i64.load offset=12 align=4
      local.tee 8
      i64.const 9223372002495037440
      i64.ge_u
      br_if 0 (;@1;)
      local.get 8
      i64.const 32
      i64.shr_u
      local.tee 9
      i32.wrap_i64
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 4
            i32.const 7
            i32.or
            local.tee 6
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 3
            local.get 2
            local.get 6
            i32.const 2147483647
            i32.sub
            i32.store offset=24
            local.get 2
            local.get 3
            i32.store offset=16
            local.get 2
            local.get 4
            i32.store offset=20
            br 1 (;@3;)
          end
          local.get 2
          local.get 9
          i64.store8 offset=27
          local.get 2
          i32.const 16
          i32.add
          local.set 3
          local.get 8
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 8
        i32.wrap_i64
        local.get 4
        memory.copy
      end
      local.get 3
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 2
      i32.const -64
      i32.sub
      local.get 2
      i32.const 40
      i32.add
      local.get 2
      i32.load offset=16
      local.get 2
      i32.const 16
      i32.add
      local.get 2
      i32.load8_s offset=27
      local.tee 3
      i32.const 0
      i32.lt_s
      local.tee 4
      select
      local.get 2
      i32.load offset=20
      local.get 3
      local.get 4
      select
      call $fn_212
      local.tee 3
      i32.load offset=8
      i32.store
      local.get 2
      local.get 3
      i64.load align=4
      i64.store offset=56
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 2
      i32.const 56
      i32.add
      i32.const 115968
      i32.const 1
      call $fn_212
      local.tee 3
      i32.load offset=8
      i32.store offset=80
      local.get 2
      local.get 3
      i64.load align=4
      i64.store offset=72
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 1
      i64.load offset=12 align=4
      local.tee 8
      i64.const 9223372002495037440
      i64.ge_u
      br_if 0 (;@1;)
      local.get 8
      i64.const 32
      i64.shr_u
      local.tee 9
      i32.wrap_i64
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 4
            i32.const 7
            i32.or
            local.tee 6
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 3
            local.get 2
            local.get 6
            i32.const 2147483647
            i32.sub
            i32.store offset=12
            local.get 2
            local.get 3
            i32.store offset=4
            local.get 2
            local.get 4
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 2
          local.get 9
          i64.store8 offset=15
          local.get 2
          i32.const 4
          i32.add
          local.set 3
          local.get 8
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 8
        i32.wrap_i64
        local.get 4
        memory.copy
      end
      local.get 3
      local.get 4
      i32.add
      i32.const 0
      i32.store8
      local.get 2
      local.get 2
      i32.const 72
      i32.add
      local.get 2
      i32.load offset=4
      local.get 2
      i32.const 4
      i32.add
      local.get 2
      i32.load8_s offset=15
      local.tee 3
      i32.const 0
      i32.lt_s
      local.tee 4
      select
      local.get 2
      i32.load offset=8
      local.get 3
      local.get 4
      select
      call $fn_212
      local.tee 3
      i32.load offset=8
      i32.store offset=96
      local.get 2
      local.get 3
      i64.load align=4
      i64.store offset=88
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 0
      local.get 2
      i32.const 88
      i32.add
      i32.const 111612
      i32.const 1
      call $fn_212
      local.tee 3
      i64.load align=4
      i64.store align=4
      local.get 0
      local.get 3
      i32.load offset=8
      i32.store offset=8
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.load8_s offset=99
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=96
        drop
        local.get 2
        i32.load offset=88
        call $free
      end
      local.get 2
      i32.load8_s offset=15
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=12
        drop
        local.get 2
        i32.load offset=4
        call $free
      end
      local.get 2
      i32.load8_s offset=83
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=80
        drop
        local.get 2
        i32.load offset=72
        call $free
      end
      local.get 2
      i32.load8_s offset=67
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=64
        drop
        local.get 2
        i32.load offset=56
        call $free
      end
      local.get 2
      i32.load8_s offset=27
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=24
        drop
        local.get 2
        i32.load offset=16
        call $free
      end
      local.get 2
      i32.load8_s offset=51
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.load offset=48
        drop
        local.get 2
        i32.load offset=40
        call $free
      end
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load8_s offset=39
        i32.const 0
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=36
        drop
        local.get 2
        i32.load offset=28
        call $free
      end
      block  ;; label = @2
        i32.const 1853644
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1853644
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 0
        i32.store offset=96
        local.get 2
        i64.const 0
        i64.store offset=88
        local.get 2
        i32.const 100
        i32.add
        i32.const 115773
        call $fn_862
        drop
        local.get 2
        i32.const 88
        i32.add
        local.tee 3
        call $fn_919
        local.get 3
        call $fn_918
        i32.const 1853644
        i32.const 257
        i32.store16 align=1
      end
      local.get 2
      i32.const 1
      i32.store8 offset=72
      block  ;; label = @2
        local.get 1
        i32.load offset=36
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=32
        local.tee 4
        i32.load
        local.set 5
        local.get 0
        i32.const 1853620
        i32.const 1853632
        local.get 2
        i32.load8_u offset=72
        i32.const 1
        i32.and
        local.tee 1
        select
        i32.load
        i32.const 1853620
        i32.const 1853632
        local.get 1
        select
        i32.const 1853631
        i32.const 1853643
        local.get 1
        select
        i32.load8_s
        local.tee 6
        i32.const 0
        i32.lt_s
        local.tee 7
        select
        i32.const 1853624
        i32.const 1853636
        local.get 1
        select
        i32.load
        local.get 6
        local.get 7
        select
        call $fn_212
        drop
        local.get 2
        i32.const 88
        i32.add
        local.tee 1
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 0
        local.get 2
        i32.load offset=88
        local.get 1
        local.get 2
        i32.load8_s offset=99
        local.tee 1
        i32.const 0
        i32.lt_s
        local.tee 5
        select
        local.get 2
        i32.load offset=92
        local.get 1
        local.get 5
        select
        call $fn_212
        drop
        local.get 2
        i32.load8_s offset=99
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.load offset=96
          drop
          local.get 2
          i32.load offset=88
          call $free
        end
        local.get 3
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.set 5
        local.get 4
        i32.const 4
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 3
          i32.load
          local.set 1
          local.get 0
          i32.const 1853632
          i32.load
          i32.const 1853632
          i32.const 1853643
          i32.load8_s
          local.tee 4
          i32.const 0
          i32.lt_s
          local.tee 6
          select
          i32.const 1853636
          i32.load
          local.get 4
          local.get 6
          select
          call $fn_212
          drop
          local.get 2
          i32.const 88
          i32.add
          local.tee 4
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 0
          local.get 2
          i32.load offset=88
          local.get 4
          local.get 2
          i32.load8_s offset=99
          local.tee 1
          i32.const 0
          i32.lt_s
          local.tee 4
          select
          local.get 2
          i32.load offset=92
          local.get 1
          local.get 4
          select
          call $fn_212
          drop
          local.get 2
          i32.load8_s offset=99
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=96
            drop
            local.get 2
            i32.load offset=88
            call $free
          end
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 111313
      i32.const 1
      call $fn_212
      drop
      local.get 2
      i32.const 112
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 462
  ;; Direct callers in the API: pencil_path_make_stroked
  (func $fn_462 (type 31) (param i32 f32 f32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
    v128.store offset=20 align=4
    local.get 0
    local.get 2
    f32.store offset=16
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    f32.store
    local.get 0
    i32.const 16
    i32.const 0
    local.get 2
    f32.const 0x0p+0 (;=0;)
    f32.ne
    select
    i32.const 0
    local.get 1
    f32.const 0x0p+0 (;=0;)
    f32.ne
    select
    local.tee 0
    local.get 0
    i32.const 2
    i32.or
    local.tee 0
    local.get 2
    f32.const 0x1p+0 (;=1;)
    f32.eq
    select
    local.get 0
    local.get 1
    f32.const 0x1p+0 (;=1;)
    f32.eq
    select
    i32.store offset=36)
  ;; Function 463
  ;; Direct callers in the API: pencil_path_builder_move_to, pencil_path_make_as_winding, pencil_path_make_from_svg
  (func $fn_463 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 300
    i32.add
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=304
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load
          local.get 4
          i32.add
          i32.const 1
          i32.sub
          i32.load8_u
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=260
          local.tee 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=256
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i32.const 8
          i32.sub
          local.get 1
          i64.load align=4
          i64.store align=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=260
        i32.store offset=400
        local.get 0
        i32.const 256
        i32.add
        local.get 1
        call $fn_281
        local.get 3
        i32.const 0
        i32.store8 offset=15
        local.get 2
        local.get 3
        i32.const 15
        i32.add
        call $fn_333
        local.get 0
        i32.load8_u offset=404
        i32.const 1
        i32.sub
        i32.const 255
        i32.and
        i32.const 1
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=404
        end
        local.get 0
        i32.const 4
        i32.store offset=392
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 464
  ;; Public source: sscanf | match: exact
  ;; Direct call path from pencil_make_webgl_gr_context
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_464 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 0
    local.get 1
    local.get 2
    call $via_make_webgl_gr_context_6004
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 465
  ;; Public source: GrFragmentProcessor::registerChild(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, SkSL::SampleUsage) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  (func $fn_465 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=12
    block  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.const 16
        i32.add
        local.get 3
        i32.const 8
        i32.add
        call $fn_311
        drop
        local.get 3
        i32.load offset=8
        local.set 0
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.load
      i32.store offset=36
      local.get 1
      local.get 2
      i32.load8_u offset=4
      i32.store8 offset=40
      local.get 1
      i32.load8_u offset=32
      i32.const 64
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=32
        i32.const 64
        i32.or
        i32.store offset=32
      end
      block  ;; label = @2
        local.get 2
        i32.load
        i32.const 1
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u offset=32
        i32.const 24
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=32
        i32.const 8
        i32.or
        i32.store offset=32
      end
      local.get 1
      local.get 0
      i32.store offset=28
      local.get 0
      i32.const 16
      i32.add
      local.get 3
      i32.const 12
      i32.add
      call $fn_311
      drop
      local.get 3
      i32.load offset=12
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 466
  ;; Public source: SkEncodedInfo::~SkEncodedInfo() | src/codec/SkEncodedInfo.cpp | match: likely
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Initial table slot: 4901
  (func $via_image_encode_to_bytes_466 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=136
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=132
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=120
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.tee 2
      local.get 0
      i32.load offset=124
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.const 12
          i32.sub
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 3
            i32.const 8
            i32.sub
            local.get 2
            i32.store
            local.get 3
            i32.const 4
            i32.sub
            i32.load
            drop
            local.get 2
            call $free
          end
          local.get 1
          local.get 3
          i32.const 40
          i32.sub
          local.tee 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=120
        local.set 2
      end
      local.get 0
      local.get 1
      i32.store offset=124
      local.get 0
      i32.load offset=128
      drop
      local.get 2
      call $free
    end
    local.get 0
    i32.load offset=20
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 2
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load offset=964
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 3
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.const 1
            i32.sub
            i32.store offset=8
            local.get 3
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 1
          i32.load
          i32.load offset=16
          call_indirect (type 0)
        end
      end
      block  ;; label = @2
        local.get 2
        i32.load offset=956
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        local.tee 3
        if  ;; label = @3
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=8
          local.get 3
          call_indirect (type 2)
        end
        local.get 1
        call $free
      end
      local.get 2
      call $free
    end
    local.get 0)
  ;; Function 467
  ;; Public source: icu::umtx_initImplPreInit(icu::UInitOnce&) | third_party/externals/icu/source/common/umutex.cpp | match: likely
  (func $fn_467 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    i32.const 1856436
    i32.atomic.load
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.const 3758
      i32.store offset=4
      local.get 1
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=12
      i32.const 1856436
      local.get 1
      i32.const 12
      i32.add
      i32.const 3759
      call $fn_3652
    end
    i32.const 1
    local.set 2
    local.get 1
    i32.const 1
    i32.store8 offset=8
    local.get 1
    i32.const 1856424
    i32.load
    i32.store offset=4
    block  ;; label = @1
      local.get 0
      i32.atomic.load
      local.tee 3
      if  ;; label = @2
        i32.const 0
        local.set 2
        local.get 3
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        loop  ;; label = @3
          i32.const 1856432
          i32.load
          drop
          local.get 1
          i32.load8_u offset=8
          i32.eqz
          if  ;; label = @4
            call $fn_237
            unreachable
          end
          local.get 0
          i32.atomic.load
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.atomic.store
    end
    local.get 1
    i32.load8_u offset=8
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      drop
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 468
  ;; Public source: SkCachedData::internalRef(bool) const | src/core/SkCachedData.cpp | match: close
  (func $fn_468 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.set 4
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=4
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 4
      call $fn_253
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=36
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=37
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=20
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 0
        i32.load offset=16
        local.tee 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 1)
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 2
          local.get 2
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.tee 2
          local.get 0
          i32.load offset=24
          local.tee 3
          i32.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 3
          local.get 2
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 4)
          local.get 0
          local.get 2
          i32.store offset=24
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=24
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.const 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store offset=24
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=24
      local.tee 3
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      local.get 2
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 4)
      local.get 0
      local.get 2
      i32.store offset=24
    end
    local.get 0
    local.get 0
    i32.load offset=32
    i32.const 1
    i32.add
    i32.store offset=32
    local.get 1
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store8 offset=36
    end
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=4
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 4
      i32.const 1
      call $fn_255
    end)
  ;; Function 469
  ;; Public source: SkCanvas::concat(SkMatrix const&) | src/core/SkCanvas.cpp | match: close
  ;; Inferred from instructions and callers
  ;; Direct callers in the API: pencil_canvas_concat_3x3, pencil_canvas_rotate
  (func $canvas_concat_matrix_469 (type 2) (param $canvas i32) (param $matrix i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get $matrix
    i32.load offset=36
    local.tee 3
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get $matrix
      local.get $matrix
      call $fn_252
      local.tee 3
      i32.store offset=36
    end
    local.get 3
    i32.const 15
    i32.and
    if  ;; label = @1
      local.get $matrix
      f32.load
      local.set 5
      local.get $matrix
      f32.load offset=12
      local.set 6
      local.get $matrix
      f32.load offset=24
      local.set 7
      local.get $matrix
      f32.load offset=4
      local.set 8
      local.get $matrix
      f32.load offset=16
      local.set 9
      local.get $matrix
      f32.load offset=28
      local.set 10
      local.get $matrix
      f32.load offset=8
      local.set 11
      local.get $matrix
      f32.load offset=20
      local.set 12
      local.get 2
      local.get $matrix
      f32.load offset=32
      f32.store offset=60
      local.get 2
      i32.const 0
      i32.store offset=56
      local.get 2
      local.get 12
      f32.store offset=52
      local.get 2
      local.get 11
      f32.store offset=48
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x3f800000 0x00000000
      v128.store offset=32 align=4
      local.get 2
      local.get 10
      f32.store offset=28
      local.get 2
      i32.const 0
      i32.store offset=24
      local.get 2
      local.get 9
      f32.store offset=20
      local.get 2
      local.get 8
      f32.store offset=16
      local.get 2
      local.get 7
      f32.store offset=12
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      local.get 6
      f32.store offset=4
      local.get 2
      local.get 5
      f32.store
      local.get $canvas
      i32.load offset=2596
      local.tee $matrix
      i32.load offset=76
      i32.const 0
      i32.gt_s
      if (result i32)  ;; label = @2
        local.get $canvas
        local.get $canvas
        i32.load
        i32.load offset=52
        call_indirect (type 0)
        local.get $canvas
        i32.load offset=2596
        local.tee $matrix
        local.get $matrix
        i32.load offset=76
        i32.const 1
        i32.sub
        i32.store offset=76
        local.get $canvas
        i32.const 2564
        i32.add
        call $fn_670
        local.set $matrix
        local.get $canvas
        i32.load offset=2596
        local.set 3
        local.get $matrix
        i32.const 0
        i32.store
        local.get 3
        i32.load offset=4
        local.set 4
        local.get $matrix
        i32.const 0
        i32.store offset=8
        local.get $matrix
        local.get 4
        i32.store offset=4
        local.get $matrix
        local.get 3
        v128.load offset=12 align=4
        v128.store offset=12 align=4
        local.get $matrix
        local.get 3
        v128.load offset=28 align=4
        v128.store offset=28 align=4
        local.get $matrix
        local.get 3
        v128.load offset=44 align=4
        v128.store offset=44 align=4
        local.get $matrix
        local.get 3
        v128.load offset=60 align=4
        v128.store offset=60 align=4
        local.get $matrix
        i32.const 0
        i32.store offset=76
        local.get $canvas
        local.get $matrix
        i32.store offset=2596
        local.get 4
        local.get 4
        i32.load
        i32.load offset=20
        call_indirect (type 0)
        local.get $canvas
        i32.load offset=2596
      else
        local.get $matrix
      end
      i32.const 12
      i32.add
      local.tee $matrix
      local.get $matrix
      local.get 2
      call $fn_700
      local.get $canvas
      i32.load offset=2596
      local.tee $matrix
      i32.load offset=4
      local.get $matrix
      i32.const 12
      i32.add
      call $fn_1349
      local.get $canvas
      local.get 2
      local.get $canvas
      i32.load
      i32.load offset=72
      call_indirect (type 2)
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 470
  ;; Public source: skia_private::TArray<std::__2::basic_string_view<char, std::__2::char_traits<char>>, true>::push_back_raw(int) | src/effects/imagefilters/SkRuntimeImageFilter.cpp | match: exact
  ;; Direct callers in the API: pencil_path_builder_r_cubic_to
  (func $fn_470 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.shr_u
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.sub
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 4
        br 1 (;@1;)
      end
      i32.const 536870911
      local.get 2
      i32.sub
      local.get 1
      i32.lt_s
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 3
      i64.const 536870911
      i64.store offset=24
      local.get 3
      i32.const 8
      i32.store offset=16
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 1
      local.get 2
      i32.add
      f64.const 0x1.8p+0 (;=1.5;)
      call $fn_220
      local.get 3
      i32.load offset=12
      local.set 5
      local.get 3
      i32.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 3
        i32.shl
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.load
        local.get 2
        memory.copy
      end
      local.get 0
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      local.get 4
      i32.store
      local.get 0
      local.get 5
      i32.const 2
      i32.shr_u
      i32.const 1
      i32.or
      i32.store offset=8
      local.get 0
      i32.load offset=4
      local.set 2
    end
    local.get 0
    local.get 1
    local.get 2
    i32.add
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    local.get 4
    local.get 2
    i32.const 3
    i32.shl
    i32.add)
  ;; Function 471
  ;; Public source: memchr | match: exact
  (func $fn_471 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 2
    i32.const 0
    i32.ne
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.const 3
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 255
          i32.and
          local.set 4
          loop  ;; label = @4
            local.get 0
            i32.load8_u
            local.get 4
            i32.eq
            br_if 2 (;@2;)
            local.get 2
            i32.const 1
            i32.sub
            local.tee 2
            i32.const 0
            i32.ne
            local.set 3
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            i32.const 3
            i32.and
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 1
          i32.const 255
          i32.and
          local.tee 3
          local.get 0
          i32.load8_u
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 3
          i32.const 16843009
          i32.mul
          local.set 3
          loop  ;; label = @4
            i32.const 16843008
            local.get 0
            i32.load
            local.get 3
            i32.xor
            local.tee 4
            i32.sub
            local.get 4
            i32.or
            i32.const -2139062144
            i32.and
            i32.const -2139062144
            i32.ne
            br_if 2 (;@2;)
            local.get 0
            i32.const 4
            i32.add
            local.set 0
            local.get 2
            i32.const 4
            i32.sub
            local.tee 2
            i32.const 3
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 255
      i32.and
      local.set 1
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.load8_u
        i32.eq
        if  ;; label = @3
          local.get 0
          return
        end
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 472
  ;; Public source: hb_vector_t<unsigned char, false>::alloc_exact(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-cff1.cc (shared by several files) | match: likely
  (func $fn_472 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 1
      local.set 4
      local.get 2
      local.get 1
      local.get 0
      i32.load offset=4
      local.tee 3
      local.get 1
      local.get 3
      i32.gt_u
      select
      local.tee 1
      i32.ge_u
      local.get 1
      local.get 2
      i32.const 2
      i32.shr_u
      i32.ge_u
      i32.and
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 3
              local.get 2
              i32.const 1
              i32.sub
              i32.const -3
              i32.gt_u
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=8
              call $free
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
            local.set 3
            block  ;; label = @5
              local.get 2
              if (result i32)  ;; label = @6
                local.get 3
              else
                local.get 3
                br_if 1 (;@5;)
                i32.const 0
              end
              local.get 1
              call $fn_229
              local.tee 3
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 1
            call $malloc
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            i32.load offset=8
            local.get 2
            memory.copy
          end
          local.get 0
          local.get 3
          i32.store offset=8
          i32.const 1
          br 1 (;@2;)
        end
        local.get 1
        local.get 0
        i32.load
        local.tee 2
        i32.le_u
        br_if 1 (;@1;)
        local.get 2
        i32.const -1
        i32.xor
        local.set 1
        i32.const 0
      end
      local.set 4
      local.get 0
      local.get 1
      i32.store
    end
    local.get 4)
  ;; Function 473
  ;; Public source: hb_bit_set_t::resize(unsigned int, bool, bool) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_473 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u
    i32.const 1
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 0
      i32.const 24
      i32.add
      local.tee 5
      local.get 1
      i32.const 0
      local.get 1
      i32.const 0
      i32.gt_s
      select
      local.tee 3
      local.get 1
      local.get 0
      i32.load offset=28
      i32.gt_u
      if  ;; label = @2
        local.get 1
        i32.const 3
        i32.lt_u
        local.get 5
        i32.load
        local.get 1
        i32.lt_u
        i32.and
        local.set 6
      end
      local.get 6
      call $fn_1187
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=28
        local.tee 2
        i32.le_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.set 7
        local.get 3
        local.get 2
        local.tee 1
        i32.sub
        i32.const 3
        i32.and
        local.tee 8
        if  ;; label = @3
          loop  ;; label = @4
            local.get 7
            local.get 1
            i32.const 72
            i32.mul
            i32.add
            local.tee 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=8 align=8
            local.get 4
            i32.const 0
            i32.store
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=56 align=8
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=40 align=8
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=24 align=8
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        local.get 3
        i32.sub
        i32.const -4
        i32.gt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 7
          local.get 1
          i32.const 72
          i32.mul
          i32.add
          local.tee 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=80 align=8
          local.get 2
          i32.const 0
          i32.store offset=72
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=152 align=8
          local.get 2
          i32.const 0
          i32.store offset=144
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=224 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=56 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=40 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=24 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=96 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=112 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=128 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=168 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=184 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=200 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=272 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=256 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=240 align=8
          local.get 2
          i32.const 0
          i32.store offset=216
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 3
      i32.store offset=28
      local.get 0
      i32.const 12
      i32.add
      local.get 3
      i32.const 0
      call $fn_388
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=16
        local.tee 1
        i32.le_u
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.sub
        i32.const 3
        i32.shl
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=20
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        i32.const 0
        local.get 5
        memory.fill
      end
      local.get 0
      local.get 3
      i32.store offset=16
      i32.const 1
      return
    end
    i32.const 0
    local.set 7
    local.get 5
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.tee 3
    local.get 6
    call $fn_1187
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        local.get 5
        i32.load offset=4
        local.tee 2
        i32.le_u
        br_if 0 (;@2;)
        local.get 5
        i32.load offset=8
        local.set 6
        local.get 3
        local.get 2
        local.tee 1
        i32.sub
        i32.const 3
        i32.and
        local.tee 8
        if  ;; label = @3
          loop  ;; label = @4
            local.get 6
            local.get 1
            i32.const 72
            i32.mul
            i32.add
            local.tee 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=8 align=8
            local.get 4
            i32.const 0
            i32.store
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=56 align=8
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=40 align=8
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=24 align=8
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        local.get 3
        i32.sub
        i32.const -4
        i32.gt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.const 72
          i32.mul
          i32.add
          local.tee 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=8 align=8
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=80 align=8
          local.get 2
          i32.const 0
          i32.store offset=72
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=152 align=8
          local.get 2
          i32.const 0
          i32.store offset=144
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=224 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=56 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=40 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=24 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=96 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=112 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=128 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=168 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=184 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=200 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=272 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=256 align=8
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=240 align=8
          local.get 2
          i32.const 0
          i32.store offset=216
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 3
      i32.store offset=4
    end
    local.get 0
    i32.const 0
    i32.store8
    i32.const 0)
  ;; Function 474
  ;; Public source: hb_bit_set_t::add_range(unsigned int, unsigned int) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: exact
  (func $fn_474 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load8_u
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      i32.const 0
      local.set 4
      local.get 2
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.store offset=4
      local.get 0
      local.get 1
      call $fn_243
      local.set 3
      block  ;; label = @2
        local.get 1
        i32.const 9
        i32.shr_u
        local.tee 7
        local.get 2
        i32.const 9
        i32.shr_u
        local.tee 5
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i32.const 8
          i32.add
          local.tee 4
          local.get 1
          i32.const 6
          i32.shr_u
          i32.const 7
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.add
          local.set 0
          local.get 5
          local.get 2
          i32.const 6
          i32.shr_u
          i32.const 7
          i32.and
          local.tee 5
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 0
            i64.load
            i64.const 2
            local.get 2
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            i64.const -1
            local.get 1
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            i64.add
            i64.or
            i64.store
            br 2 (;@2;)
          end
          local.get 0
          local.get 0
          i64.load
          i64.const -1
          local.get 1
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shl
          i64.or
          i64.store
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            local.tee 1
            local.get 0
            i32.const 8
            i32.add
            local.tee 0
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.sub
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const 255
            local.get 4
            memory.fill
          end
          local.get 1
          local.get 1
          i64.load
          i64.const 2
          local.get 2
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shl
          i64.const 1
          i64.sub
          i64.or
          i64.store
          br 1 (;@2;)
        end
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        local.get 1
        i32.const 6
        i32.shr_u
        i32.const 7
        i32.and
        local.tee 8
        i32.const 3
        i32.shl
        local.tee 6
        i32.add
        local.tee 9
        local.get 9
        i64.load offset=8
        i64.const -1
        local.get 1
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shl
        i64.or
        i64.store offset=8
        local.get 8
        i32.const 7
        i32.ne
        if  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.const 16
            i32.add
            local.tee 1
            i32.const 64
            i32.eq
            br_if 0 (;@4;)
            i32.const 48
            local.get 6
            i32.sub
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 3
            i32.add
            i32.const 255
            local.get 6
            memory.fill
          end
          local.get 3
          i64.const -1
          i64.store offset=64
        end
        local.get 3
        i32.const -1
        i32.store
        local.get 5
        local.get 7
        i32.const 1
        i32.add
        local.tee 3
        i32.gt_u
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            local.get 3
            i32.const 9
            i32.shl
            call $fn_243
            local.tee 1
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i64.const -1
            i64.store offset=8
            local.get 1
            i32.const 512
            i32.store
            local.get 1
            i32.const -64
            i32.sub
            i64.const -1
            i64.store
            local.get 1
            i64.const -1
            i64.store offset=56
            local.get 1
            i64.const -1
            i64.store offset=48
            local.get 1
            i64.const -1
            i64.store offset=40
            local.get 1
            i64.const -1
            i64.store offset=32
            local.get 1
            i64.const -1
            i64.store offset=24
            local.get 1
            i64.const -1
            i64.store offset=16
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 2
        call $fn_243
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 6
        i32.shr_u
        i32.const 7
        i32.and
        local.tee 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 3
          i64.load offset=8
          i64.const 2
          local.get 2
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shl
          i64.const 1
          i64.sub
          i64.or
          i64.store offset=8
          br 1 (;@2;)
        end
        local.get 3
        local.get 0
        i32.const 3
        i32.shl
        local.tee 1
        i32.const 8
        i32.add
        local.tee 4
        i32.add
        local.set 0
        local.get 3
        i64.const -1
        i64.store offset=8
        block  ;; label = @3
          local.get 4
          i32.const 16
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 16
          i32.add
          i32.const 255
          local.get 1
          memory.fill
        end
        local.get 0
        local.get 0
        i64.load
        i64.const 2
        local.get 2
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shl
        i64.const 1
        i64.sub
        i64.or
        i64.store
      end
      local.get 3
      i32.const -1
      i32.store
      i32.const 1
      local.set 4
    end
    local.get 4)
  ;; Function 475
  ;; Public source: decltype(fp.sanitize(this)) hb_sanitize_context_t::_dispatch<OT::Layout::Common::Coverage>(OT::Layout::Common::Coverage const&, hb_priority<1u>) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_475 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 1
      local.get 0
      i32.load offset=4
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 1
      i32.sub
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      i32.const 1
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load16_u align=1
              local.tee 2
              i32.const 8
              i32.shl
              local.get 2
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 3 (;@2;)
            end
            local.get 0
            i32.load offset=12
            local.get 1
            i32.const 2
            i32.add
            local.tee 2
            local.get 0
            i32.load offset=4
            i32.sub
            i32.lt_u
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=8
            local.get 2
            i32.sub
            i32.const 2
            i32.lt_u
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=12
            local.get 1
            i32.const 4
            i32.add
            local.tee 4
            local.get 0
            i32.load offset=4
            i32.sub
            i32.lt_u
            br_if 3 (;@1;)
            i32.const 0
            local.set 3
            local.get 2
            i32.load16_u align=1
            local.tee 1
            i32.const 8
            i32.shl
            local.get 1
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 1
            i32.shl
            local.tee 1
            local.get 0
            i32.load offset=8
            local.get 4
            i32.sub
            i32.le_u
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=12
          local.get 1
          i32.const 2
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=4
          i32.sub
          i32.lt_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=8
          local.get 2
          i32.sub
          i32.const 2
          i32.lt_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=12
          local.get 1
          i32.const 4
          i32.add
          local.tee 4
          local.get 0
          i32.load offset=4
          i32.sub
          i32.lt_u
          br_if 2 (;@1;)
          i32.const 0
          local.set 3
          local.get 2
          i32.load16_u align=1
          local.tee 1
          i32.const 8
          i32.shl
          local.get 1
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.const 6
          i32.mul
          local.tee 1
          local.get 0
          i32.load offset=8
          local.get 4
          i32.sub
          i32.gt_u
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=16
        local.get 1
        i32.sub
        local.tee 0
        i32.store offset=16
        local.get 0
        i32.const 0
        i32.gt_s
        local.set 3
      end
      local.get 3
      return
    end
    i32.const 0)
  ;; Function 476
  ;; Public source: skia::textlayout::TextStyle::TextStyle(skia::textlayout::TextStyle const&) | modules/skparagraph/src/Decorations.cpp (shared by several files) | match: likely
  ;; Direct callers in the API: pencil_paragraph_builder_push_paint_style, pencil_text_style_copy
  (func $fn_476 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 1
    i64.load offset=16 align=4
    local.set 7
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    local.get 7
    i64.store offset=16 align=4
    block  ;; label = @1
      local.get 1
      i32.load offset=28
      local.tee 6
      local.get 1
      i32.load offset=24
      local.tee 3
      i32.ne
      if  ;; label = @2
        local.get 6
        local.get 3
        i32.sub
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        call $allocate_or_abort_207
        local.tee 2
        i32.store offset=28
        local.get 0
        local.get 2
        i32.store offset=24
        local.get 0
        local.get 2
        local.get 4
        i32.add
        i32.store offset=32
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          local.get 4
          i32.store
          local.get 2
          i32.const 4
          i32.add
          local.set 2
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 2
        i32.store offset=28
      end
      local.get 0
      local.get 1
      v128.load offset=36 align=4
      v128.store offset=36 align=4
      local.get 0
      local.get 1
      i64.load offset=57 align=1
      i64.store offset=57 align=1
      local.get 0
      local.get 1
      i64.load offset=52 align=4
      i64.store offset=52 align=4
      local.get 0
      i32.const 68
      i32.add
      block  ;; label = @2
        local.get 1
        i32.load offset=68
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 2
      i32.store
      local.get 1
      i32.load8_u offset=88
      local.set 2
      local.get 1
      v128.load offset=72 align=4
      local.set 8
      local.get 0
      i32.const 255
      i32.store8 offset=144
      local.get 0
      i32.const 0
      i32.store8 offset=92
      local.get 0
      local.get 2
      i32.store8 offset=88
      local.get 0
      local.get 8
      v128.store offset=72 align=4
      local.get 1
      i32.load8_u offset=144
      local.tee 2
      i32.const 255
      i32.ne
      if  ;; label = @2
        local.get 5
        local.get 0
        i32.const 92
        i32.add
        i32.store offset=4
        local.get 5
        i32.const 943448
        i64.load
        i64.store offset=8
        local.get 5
        i32.const 4
        i32.add
        local.get 1
        i32.const 92
        i32.add
        local.get 5
        i32.const 8
        i32.add
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call_indirect (type 2)
        local.get 0
        local.get 2
        i32.store8 offset=144
      end
      local.get 1
      i32.load8_u offset=148
      local.set 2
      local.get 0
      i32.const 255
      i32.store8 offset=204
      local.get 0
      i32.const 0
      i32.store8 offset=152
      local.get 0
      local.get 2
      i32.store8 offset=148
      local.get 1
      i32.load8_u offset=204
      local.tee 2
      i32.const 255
      i32.ne
      if  ;; label = @2
        local.get 5
        local.get 0
        i32.const 152
        i32.add
        i32.store offset=4
        local.get 5
        i32.const 943448
        i64.load
        i64.store offset=8
        local.get 5
        i32.const 4
        i32.add
        local.get 1
        i32.const 152
        i32.add
        local.get 5
        i32.const 8
        i32.add
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call_indirect (type 2)
        local.get 0
        local.get 2
        i32.store8 offset=204
      end
      local.get 0
      i32.const 0
      i32.store offset=216
      local.get 0
      i64.const 0
      i64.store offset=208 align=4
      local.get 1
      i32.load offset=212
      local.tee 2
      local.get 1
      i32.load offset=208
      local.tee 4
      i32.ne
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.sub
        local.tee 2
        i32.const 24
        i32.div_s
        i32.const 178956971
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        call $allocate_or_abort_207
        local.tee 3
        i32.store offset=212
        local.get 0
        local.get 3
        i32.store offset=208
        local.get 0
        local.get 2
        local.get 3
        i32.add
        local.tee 6
        i32.store offset=216
        local.get 2
        if  ;; label = @3
          local.get 3
          local.get 4
          local.get 2
          memory.copy
        end
        local.get 0
        local.get 6
        i32.store offset=212
      end
      local.get 1
      i32.load offset=220
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      local.get 2
      i32.store offset=220
      local.get 1
      i32.load8_u offset=224
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=236
      local.get 0
      i64.const 0
      i64.store offset=228 align=4
      local.get 0
      local.get 2
      i32.store8 offset=224
      local.get 1
      i32.load offset=232
      local.tee 6
      local.get 1
      i32.load offset=228
      local.tee 3
      i32.ne
      if  ;; label = @2
        local.get 6
        local.get 3
        i32.sub
        local.tee 4
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        call $allocate_or_abort_207
        local.tee 2
        i32.store offset=232
        local.get 0
        local.get 2
        i32.store offset=228
        local.get 0
        local.get 2
        local.get 4
        i32.add
        i32.store offset=236
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 2
          local.get 4
          i32.store
          local.get 2
          local.get 3
          i32.load offset=4
          i32.store offset=4
          local.get 2
          i32.const 8
          i32.add
          local.set 2
          local.get 3
          i32.const 8
          i32.add
          local.tee 3
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 2
        i32.store offset=232
      end
      local.get 0
      i32.const 0
      i32.store8 offset=272
      local.get 0
      i32.const 0
      i32.store8 offset=240
      local.get 1
      i32.load8_u offset=272
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 240
        i32.add
        local.get 1
        i32.const 240
        i32.add
        call $fn_5076
        local.get 0
        i32.const 1
        i32.store8 offset=272
      end
      local.get 5
      i32.const 16
      i32.add
      global.set 0
      local.get 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 477
  ;; Public source: SkSL::evaluate_n_way_intrinsic(SkSL::Context const&, SkSL::Expression const*, SkSL::Expression const*, SkSL::Expression const*, SkSL::Type const&, double (*)(double, double, double)) | src/sksl/ir/SkSLFunctionCall.cpp | match: exact
  (func $fn_477 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 f64 f64)
    global.get 0
    i32.const 176
    i32.sub
    local.tee 6
    global.set 0
    local.get 4
    local.get 4
    i32.load
    i32.load offset=40
    call_indirect (type 1)
    local.tee 7
    local.get 7
    i32.load
    i32.load offset=56
    call_indirect (type 28)
    local.set 16
    local.get 4
    local.get 4
    i32.load
    i32.load offset=40
    call_indirect (type 1)
    local.tee 7
    local.get 7
    i32.load
    i32.load offset=60
    call_indirect (type 28)
    local.set 17
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.get 4
          i32.load
          i32.load offset=64
          call_indirect (type 1)
          local.tee 12
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            local.get 3
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 6
                i32.const 32
                i32.add
                local.get 1
                local.get 3
                local.get 1
                i32.load
                i32.load offset=20
                call_indirect (type 4)
                local.get 1
                i32.load offset=12
                local.tee 7
                local.get 7
                i32.load
                i32.load offset=92
                call_indirect (type 1)
                local.set 7
                local.get 6
                i32.const 48
                i32.add
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.get 6
                f64.load offset=32
                f64.const 0x0p+0 (;=0;)
                f64.const 0x0p+0 (;=0;)
                local.get 5
                call_indirect (type 26)
                local.tee 15
                f64.store
                local.get 15
                local.get 16
                f64.ge
                i32.eqz
                br_if 4 (;@2;)
                local.get 15
                local.get 17
                f64.le
                i32.eqz
                br_if 4 (;@2;)
                local.get 3
                local.get 7
                i32.const 1
                i32.xor
                i32.add
                local.set 3
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 6
              i32.const 32
              i32.add
              local.get 1
              local.get 7
              local.get 1
              i32.load
              i32.load offset=20
              call_indirect (type 4)
              local.get 1
              i32.load offset=12
              local.tee 8
              local.get 8
              i32.load
              i32.load offset=92
              call_indirect (type 1)
              local.set 8
              local.get 6
              i32.const 16
              i32.add
              local.get 3
              local.get 10
              local.get 3
              i32.load
              i32.load offset=20
              call_indirect (type 4)
              local.get 6
              f64.load offset=16
              local.set 15
              local.get 3
              i32.load offset=12
              local.tee 9
              local.get 9
              i32.load
              i32.load offset=92
              call_indirect (type 1)
              local.set 9
              local.get 6
              i32.const 48
              i32.add
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.get 6
              f64.load offset=32
              f64.const 0x0p+0 (;=0;)
              local.get 15
              local.get 5
              call_indirect (type 26)
              local.tee 15
              f64.store
              local.get 15
              local.get 16
              f64.ge
              i32.eqz
              br_if 3 (;@2;)
              local.get 15
              local.get 17
              f64.le
              i32.eqz
              br_if 3 (;@2;)
              local.get 7
              local.get 8
              i32.const 1
              i32.xor
              i32.add
              local.set 7
              local.get 10
              local.get 9
              i32.const 1
              i32.xor
              i32.add
              local.set 10
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 3
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 6
              i32.const 32
              i32.add
              local.get 1
              local.get 7
              local.get 1
              i32.load
              i32.load offset=20
              call_indirect (type 4)
              local.get 1
              i32.load offset=12
              local.tee 8
              local.get 8
              i32.load
              i32.load offset=92
              call_indirect (type 1)
              local.set 8
              local.get 6
              i32.const 16
              i32.add
              local.get 2
              local.get 3
              local.get 2
              i32.load
              i32.load offset=20
              call_indirect (type 4)
              local.get 6
              f64.load offset=16
              local.set 15
              local.get 2
              i32.load offset=12
              local.tee 9
              local.get 9
              i32.load
              i32.load offset=92
              call_indirect (type 1)
              local.set 9
              local.get 6
              i32.const 48
              i32.add
              local.get 10
              i32.const 3
              i32.shl
              i32.add
              local.get 6
              f64.load offset=32
              local.get 15
              f64.const 0x0p+0 (;=0;)
              local.get 5
              call_indirect (type 26)
              local.tee 15
              f64.store
              local.get 15
              local.get 16
              f64.ge
              i32.eqz
              br_if 3 (;@2;)
              local.get 15
              local.get 17
              f64.le
              i32.eqz
              br_if 3 (;@2;)
              local.get 7
              local.get 8
              i32.const 1
              i32.xor
              i32.add
              local.set 7
              local.get 3
              local.get 9
              i32.const 1
              i32.xor
              i32.add
              local.set 3
              local.get 10
              i32.const 1
              i32.add
              local.tee 10
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 6
            i32.const 32
            i32.add
            local.get 1
            local.get 9
            local.get 1
            i32.load
            i32.load offset=20
            call_indirect (type 4)
            local.get 1
            i32.load offset=12
            local.tee 13
            local.get 13
            i32.load
            i32.load offset=92
            call_indirect (type 1)
            local.set 13
            local.get 6
            i32.const 16
            i32.add
            local.tee 11
            local.get 2
            local.get 8
            local.get 2
            i32.load
            i32.load offset=20
            call_indirect (type 4)
            local.get 6
            f64.load offset=16
            local.set 15
            local.get 2
            i32.load offset=12
            local.tee 14
            local.get 14
            i32.load
            i32.load offset=92
            call_indirect (type 1)
            local.set 14
            local.get 11
            local.get 3
            local.get 7
            local.get 3
            i32.load
            i32.load offset=20
            call_indirect (type 4)
            local.get 6
            f64.load offset=16
            local.set 18
            local.get 3
            i32.load offset=12
            local.tee 11
            local.get 11
            i32.load
            i32.load offset=92
            call_indirect (type 1)
            local.set 11
            local.get 6
            i32.const 48
            i32.add
            local.get 10
            i32.const 3
            i32.shl
            i32.add
            local.get 6
            f64.load offset=32
            local.get 15
            local.get 18
            local.get 5
            call_indirect (type 26)
            local.tee 15
            f64.store
            local.get 15
            local.get 16
            f64.ge
            i32.eqz
            br_if 2 (;@2;)
            local.get 15
            local.get 17
            f64.le
            i32.eqz
            br_if 2 (;@2;)
            local.get 9
            local.get 13
            i32.const 1
            i32.xor
            i32.add
            local.set 9
            local.get 8
            local.get 14
            i32.const 1
            i32.xor
            i32.add
            local.set 8
            local.get 7
            local.get 11
            i32.const 1
            i32.xor
            i32.add
            local.set 7
            local.get 10
            i32.const 1
            i32.add
            local.tee 10
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        local.get 1
        i32.load offset=4
        local.tee 1
        i32.store offset=8
        local.get 6
        local.get 1
        i32.store offset=12
        local.get 0
        local.get 6
        i32.const 8
        i32.add
        local.get 4
        local.get 6
        i32.const 48
        i32.add
        call $fn_523
        br 1 (;@1;)
      end
      i32.const 0
    end
    local.get 6
    i32.const 176
    i32.add
    global.set 0)
  ;; Function 478
  ;; Public source: std::__2::__cloc() | match: likely
  (func $fn_478 (type 19) (result i32)
    (local i32)
    i32.const 1871924
    i32.load8_u
    if  ;; label = @1
      i32.const 1871920
      i32.load
      return
    end
    call $fn_6009
    local.set 0
    i32.const 1871924
    i32.const 1
    i32.store8
    i32.const 1871920
    local.get 0
    i32.store
    local.get 0)
  ;; Function 479
  ;; Direct callers in the API: pencil_color_filter_make_compose, pencil_color_filter_make_lerp, pencil_font_collection_set_default_font_manager, pencil_font_collection_set_dynamic_font_manager, pencil_font_copy, pencil_font_make, pencil_font_set_typeface, pencil_image_filter_make_blend ...
  (func $fn_479 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 106760
    i32.store offset=8
    local.get 0
    i32.const 63
    i32.store offset=4
    local.get 0
    i32.const 56233
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 480
  ;; Public source: __multf3 | match: close
  (func $fn_480 (type 73) (param i32 i64 i64 i64 i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    i64.const 281474976710655
    i64.and
    local.set 10
    local.get 2
    local.get 4
    i64.xor
    i64.const -9223372036854775808
    i64.and
    local.set 11
    local.get 2
    i64.const 281474976710655
    i64.and
    local.tee 12
    i64.const 32
    i64.shr_u
    local.set 15
    local.get 4
    i64.const 48
    i64.shr_u
    i32.wrap_i64
    i32.const 32767
    i32.and
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        i32.const 32767
        i32.and
        local.tee 9
        i32.const 32767
        i32.sub
        i32.const -32766
        i32.ge_u
        if  ;; label = @3
          local.get 7
          i32.const 32767
          i32.sub
          i32.const -32767
          i32.gt_u
          br_if 1 (;@2;)
        end
        local.get 1
        i64.eqz
        local.get 2
        i64.const 9223372036854775807
        i64.and
        local.tee 13
        i64.const 9223090561878065152
        i64.lt_u
        local.get 13
        i64.const 9223090561878065152
        i64.eq
        select
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.const 140737488355328
          i64.or
          local.set 11
          br 2 (;@1;)
        end
        local.get 3
        i64.eqz
        local.get 4
        i64.const 9223372036854775807
        i64.and
        local.tee 2
        i64.const 9223090561878065152
        i64.lt_u
        local.get 2
        i64.const 9223090561878065152
        i64.eq
        select
        i32.eqz
        if  ;; label = @3
          local.get 4
          i64.const 140737488355328
          i64.or
          local.set 11
          local.get 3
          local.set 1
          br 2 (;@1;)
        end
        local.get 1
        local.get 13
        i64.const 9223090561878065152
        i64.xor
        i64.or
        i64.eqz
        if  ;; label = @3
          local.get 2
          local.get 3
          i64.or
          i64.eqz
          if  ;; label = @4
            i64.const 9223231299366420480
            local.set 11
            i64.const 0
            local.set 1
            br 3 (;@1;)
          end
          local.get 11
          i64.const 9223090561878065152
          i64.or
          local.set 11
          i64.const 0
          local.set 1
          br 2 (;@1;)
        end
        local.get 3
        local.get 2
        i64.const 9223090561878065152
        i64.xor
        i64.or
        i64.eqz
        if  ;; label = @3
          local.get 1
          local.get 13
          i64.or
          i64.const 0
          local.set 1
          i64.eqz
          if  ;; label = @4
            i64.const 9223231299366420480
            local.set 11
            br 3 (;@1;)
          end
          local.get 11
          i64.const 9223090561878065152
          i64.or
          local.set 11
          br 2 (;@1;)
        end
        local.get 1
        local.get 13
        i64.or
        i64.eqz
        if  ;; label = @3
          i64.const 0
          local.set 1
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        i64.or
        i64.eqz
        if  ;; label = @3
          i64.const 0
          local.set 1
          br 2 (;@1;)
        end
        local.get 13
        i64.const 281474976710655
        i64.le_u
        if  ;; label = @3
          local.get 5
          i32.const 80
          i32.add
          local.get 1
          local.get 12
          local.get 1
          local.get 12
          local.get 12
          i64.eqz
          local.tee 6
          select
          i64.clz
          i64.const 64
          i64.const 0
          local.get 6
          select
          i64.add
          i32.wrap_i64
          local.tee 6
          i32.const 15
          i32.sub
          call $fn_739
          i32.const 16
          local.get 6
          i32.sub
          local.set 6
          local.get 5
          i64.load offset=88
          local.tee 12
          i64.const 32
          i64.shr_u
          local.set 15
          local.get 5
          i64.load offset=80
          local.set 1
        end
        local.get 2
        i64.const 281474976710655
        i64.gt_u
        br_if 0 (;@2;)
        local.get 5
        i32.const -64
        i32.sub
        local.get 3
        local.get 10
        local.get 3
        local.get 10
        local.get 10
        i64.eqz
        local.tee 8
        select
        i64.clz
        i64.const 64
        i64.const 0
        local.get 8
        select
        i64.add
        i32.wrap_i64
        local.tee 8
        i32.const 15
        i32.sub
        call $fn_739
        local.get 6
        local.get 8
        i32.sub
        i32.const 16
        i32.add
        local.set 6
        local.get 5
        i64.load offset=72
        local.set 10
        local.get 5
        i64.load offset=64
        local.set 3
      end
      local.get 7
      local.get 9
      i32.add
      local.get 6
      i32.add
      i32.const 16383
      i32.sub
      local.set 6
      block  ;; label = @2
        local.get 10
        i64.const 15
        i64.shl
        local.tee 14
        i64.const 32
        i64.shr_u
        i64.const 2147483648
        i64.or
        local.tee 2
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 4
        i64.mul
        local.tee 16
        local.get 3
        i64.const 15
        i64.shl
        local.tee 17
        i64.const 32
        i64.shr_u
        local.tee 10
        local.get 15
        i64.const 65536
        i64.or
        local.tee 13
        i64.mul
        i64.add
        local.tee 15
        local.get 16
        i64.lt_u
        i64.extend_i32_u
        local.get 15
        local.get 3
        i64.const 49
        i64.shr_u
        local.get 14
        i64.or
        i64.const 4294967295
        i64.and
        local.tee 3
        local.get 12
        i64.const 4294967295
        i64.and
        local.tee 12
        i64.mul
        i64.add
        local.tee 14
        local.get 15
        i64.lt_u
        i64.extend_i32_u
        i64.add
        local.get 2
        local.get 13
        i64.mul
        i64.add
        local.get 14
        local.get 14
        local.get 17
        i64.const 4294934528
        i64.and
        local.tee 15
        local.get 12
        i64.mul
        local.tee 17
        local.get 4
        local.get 10
        i64.mul
        i64.add
        local.tee 16
        local.get 17
        i64.lt_u
        i64.extend_i32_u
        local.get 16
        local.get 16
        local.get 3
        local.get 1
        i64.const 4294967295
        i64.and
        local.tee 1
        i64.mul
        i64.add
        local.tee 16
        i64.gt_u
        i64.extend_i32_u
        i64.add
        i64.add
        local.tee 14
        i64.gt_u
        i64.extend_i32_u
        i64.add
        local.get 3
        local.get 13
        i64.mul
        local.tee 18
        local.get 2
        local.get 12
        i64.mul
        i64.add
        local.tee 17
        local.get 18
        i64.lt_u
        i64.extend_i32_u
        i64.const 32
        i64.shl
        local.get 17
        i64.const 32
        i64.shr_u
        i64.or
        i64.add
        local.get 14
        local.get 14
        local.get 17
        i64.const 32
        i64.shl
        i64.add
        local.tee 14
        i64.gt_u
        i64.extend_i32_u
        i64.add
        local.get 14
        local.get 13
        local.get 15
        i64.mul
        local.tee 13
        local.get 10
        local.get 12
        i64.mul
        i64.add
        local.tee 12
        local.get 1
        local.get 2
        i64.mul
        i64.add
        local.tee 2
        local.get 3
        local.get 4
        i64.mul
        i64.add
        local.tee 3
        i64.const 32
        i64.shr_u
        local.get 2
        local.get 3
        i64.gt_u
        i64.extend_i32_u
        local.get 12
        local.get 13
        i64.lt_u
        i64.extend_i32_u
        local.get 2
        local.get 12
        i64.lt_u
        i64.extend_i32_u
        i64.add
        i64.add
        i64.const 32
        i64.shl
        i64.or
        i64.add
        local.tee 2
        local.get 14
        i64.lt_u
        i64.extend_i32_u
        i64.add
        local.get 2
        local.get 16
        local.get 4
        local.get 15
        i64.mul
        local.tee 12
        local.get 1
        local.get 10
        i64.mul
        i64.add
        local.tee 4
        i64.const 32
        i64.shr_u
        local.get 4
        local.get 12
        i64.lt_u
        i64.extend_i32_u
        i64.const 32
        i64.shl
        i64.or
        i64.add
        local.tee 10
        local.get 16
        i64.lt_u
        i64.extend_i32_u
        local.get 10
        local.get 3
        i64.const 32
        i64.shl
        i64.add
        local.tee 3
        local.get 10
        i64.lt_u
        i64.extend_i32_u
        i64.add
        i64.add
        local.tee 10
        local.get 2
        i64.lt_u
        i64.extend_i32_u
        i64.add
        local.get 10
        local.get 3
        local.get 4
        i64.const 32
        i64.shl
        local.tee 2
        local.get 1
        local.get 15
        i64.mul
        i64.add
        local.tee 1
        local.get 2
        i64.lt_u
        i64.extend_i32_u
        i64.add
        local.tee 2
        local.get 3
        i64.lt_u
        i64.extend_i32_u
        i64.add
        local.tee 4
        local.get 10
        i64.lt_u
        i64.extend_i32_u
        i64.add
        local.tee 3
        i64.const 281474976710656
        i64.and
        i64.const 0
        i64.ne
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          br 1 (;@2;)
        end
        local.get 1
        i64.const 63
        i64.shr_u
        local.get 3
        i64.const 1
        i64.shl
        local.get 4
        i64.const 63
        i64.shr_u
        i64.or
        local.set 3
        local.get 4
        i64.const 1
        i64.shl
        local.get 2
        i64.const 63
        i64.shr_u
        i64.or
        local.set 4
        local.get 1
        i64.const 1
        i64.shl
        local.set 1
        local.get 2
        i64.const 1
        i64.shl
        i64.or
        local.set 2
      end
      local.get 6
      i32.const 32767
      i32.ge_s
      if  ;; label = @2
        local.get 11
        i64.const 9223090561878065152
        i64.or
        local.set 11
        i64.const 0
        local.set 1
        br 1 (;@1;)
      end
      block (result i64)  ;; label = @2
        local.get 6
        i32.const 0
        i32.le_s
        if  ;; label = @3
          i32.const 1
          local.get 6
          i32.sub
          local.tee 7
          i32.const 127
          i32.le_u
          if  ;; label = @4
            local.get 5
            i32.const 48
            i32.add
            local.get 1
            local.get 2
            local.get 6
            i32.const 127
            i32.add
            local.tee 6
            call $fn_739
            local.get 5
            i32.const 32
            i32.add
            local.get 4
            local.get 3
            local.get 6
            call $fn_739
            local.get 5
            i32.const 16
            i32.add
            local.get 1
            local.get 2
            local.get 7
            call $fn_1578
            local.get 5
            local.get 4
            local.get 3
            local.get 7
            call $fn_1578
            local.get 5
            i64.load offset=48
            local.get 5
            i64.load offset=56
            i64.or
            i64.const 0
            i64.ne
            i64.extend_i32_u
            local.get 5
            i64.load offset=32
            local.get 5
            i64.load offset=16
            i64.or
            i64.or
            local.set 1
            local.get 5
            i64.load offset=40
            local.get 5
            i64.load offset=24
            i64.or
            local.set 2
            local.get 5
            i64.load
            local.set 4
            local.get 5
            i64.load offset=8
            br 2 (;@2;)
          end
          i64.const 0
          local.set 1
          br 2 (;@1;)
        end
        local.get 3
        i64.const 281474976710655
        i64.and
        local.get 6
        i64.extend_i32_u
        i64.const 48
        i64.shl
        i64.or
      end
      local.get 11
      i64.or
      local.set 11
      local.get 1
      i64.eqz
      local.get 2
      i64.const 0
      i64.ge_s
      local.get 2
      i64.const -9223372036854775808
      i64.eq
      select
      i32.eqz
      if  ;; label = @2
        local.get 11
        local.get 4
        i64.const 1
        i64.add
        local.tee 1
        i64.eqz
        i64.extend_i32_u
        i64.add
        local.set 11
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i64.const -9223372036854775808
      i64.xor
      i64.or
      i64.const 0
      i64.ne
      if  ;; label = @2
        local.get 4
        local.set 1
        br 1 (;@1;)
      end
      local.get 11
      local.get 4
      local.get 4
      i64.const 1
      i64.and
      i64.add
      local.tee 1
      local.get 4
      i64.lt_u
      i64.extend_i32_u
      i64.add
      local.set 11
    end
    local.get 0
    local.get 1
    i64.store
    local.get 0
    local.get 11
    i64.store offset=8
    local.get 5
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 481
  ;; Public source: GrOpsRenderPass::bindPipeline(GrProgramInfo const&, SkRect const&) | src/gpu/ganesh/GrOpsRenderPass.cpp | match: exact
  (func $fn_481 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 3
    if  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=20
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 3
    if  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=16
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 3
    if  ;; label = @1
      local.get 3
      local.get 3
      i32.load
      i32.load offset=12
      call_indirect (type 0)
    end
    local.get 1
    i32.load offset=132
    i32.load offset=16
    local.get 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    i32.load offset=8
    i32.load offset=48
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.const 2
      i32.store offset=24
      return
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 5)
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 2
      i32.store offset=24
      return
    end
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 1
    i32.load offset=124
    local.set 1
    local.get 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    i32.load offset=8
    local.set 2
    local.get 0
    local.get 1
    i32.load8_u offset=36
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 1
      i32.load offset=68
      local.tee 0
      i32.eqz
      if  ;; label = @2
        call $fn_1424
        local.set 0
      end
      local.get 0
      local.get 2
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 3)
    end
    i32.store offset=28)
  ;; Function 482
  (func $fn_482 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 0
    i32.store8 offset=4
    local.get 0
    i32.const 1809768
    i32.store
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.const 0
        call $fn_540
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.const 0
      i32.store offset=76
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store offset=72
          local.get 3
          i32.const 40
          i32.store offset=24
          local.get 3
          i32.const 0
          i32.store16 offset=28
          local.get 3
          local.get 3
          i32.const 29
          i32.add
          i32.store offset=20
          local.get 3
          i32.const 20
          i32.add
          i32.const 0
          i32.const 0
          local.get 3
          i32.const 76
          i32.add
          call $fn_278
          drop
          br 1 (;@2;)
        end
        local.get 1
        call $fn_218
        local.tee 4
        i32.const 357913941
        i32.gt_u
        br_if 1 (;@1;)
        local.get 3
        i32.const 0
        i32.store offset=72
        local.get 3
        i32.const 40
        i32.store offset=24
        local.get 3
        i32.const 0
        i32.store16 offset=28
        local.get 3
        local.get 3
        i32.const 29
        i32.add
        i32.store offset=20
        local.get 3
        i32.const 20
        i32.add
        local.get 1
        local.get 4
        local.get 3
        i32.const 76
        i32.add
        call $fn_278
        drop
      end
      i32.const 0
      local.set 1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 2
          call $fn_218
          local.tee 5
          i32.const 357913941
          i32.gt_u
          br_if 1 (;@2;)
        end
        i32.const 0
        local.tee 4
        local.get 5
        i32.or
        if  ;; label = @3
          local.get 3
          i32.const 20
          i32.add
          i32.const 95
          local.get 3
          i32.const 76
          i32.add
          call $fn_376
          drop
        end
        local.get 5
        if  ;; label = @3
          local.get 3
          i32.const 20
          i32.add
          local.get 3
          i32.const 12
          i32.add
          local.get 2
          call $fn_283
          local.tee 2
          i32.load
          local.get 2
          i32.load offset=4
          local.get 3
          i32.const 76
          i32.add
          call $fn_278
          drop
        end
        local.get 3
        i32.load offset=76
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.load offset=20
        i32.const 0
        call $fn_540
        drop
      end
      local.get 3
      i32.load8_u offset=28
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=20
      call $fn_214
    end
    local.get 3
    i32.const 80
    i32.add
    global.set 0
    local.get 0)
  ;; Function 483
  ;; Public source: uhash_get | third_party/externals/icu/source/common/uhash.cpp | match: exact
  (func $fn_483 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=4
    local.set 2
    local.get 3
    local.get 1
    i32.store offset=16
    local.get 3
    local.get 1
    i32.store offset=20
    local.get 3
    i32.const 16
    i32.add
    local.get 2
    call_indirect (type 1)
    local.get 0
    i32.load
    local.set 9
    i32.const 2147483647
    i32.and
    local.tee 10
    i32.const 67108864
    i32.xor
    local.get 0
    i32.load offset=28
    local.tee 4
    i32.rem_s
    local.tee 11
    local.set 5
    i32.const -1
    local.set 2
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 10
          local.get 9
          local.get 5
          i32.const 12
          i32.mul
          i32.add
          local.tee 7
          i32.load
          local.tee 8
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=8
            local.set 4
            local.get 3
            local.get 1
            i32.store offset=28
            local.get 3
            local.get 7
            i32.load offset=8
            local.tee 7
            i32.store offset=24
            local.get 3
            local.get 1
            i32.store offset=12
            local.get 3
            local.get 7
            i32.store offset=8
            local.get 3
            i32.const 12
            i32.add
            local.get 3
            i32.const 8
            i32.add
            local.get 4
            call_indirect (type 3)
            if  ;; label = @5
              local.get 5
              local.set 2
              br 4 (;@1;)
            end
            local.get 0
            i32.load offset=28
            local.set 4
            br 1 (;@3;)
          end
          local.get 8
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          local.get 2
          i32.const 0
          i32.lt_s
          select
          local.set 2
          local.get 8
          i32.const -2147483647
          i32.eq
          br_if 2 (;@1;)
        end
        local.get 6
        i32.eqz
        if  ;; label = @3
          local.get 10
          local.get 4
          i32.const 1
          i32.sub
          i32.rem_s
          i32.const 1
          i32.add
          local.set 6
        end
        local.get 5
        local.get 6
        i32.add
        local.get 4
        i32.rem_s
        local.tee 5
        local.get 11
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 2
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 11
      local.set 2
      local.get 8
      i32.const -2147483647
      i32.eq
      br_if 0 (;@1;)
      call $fn_225
      unreachable
    end
    local.get 9
    local.get 2
    i32.const 12
    i32.mul
    i32.add
    i32.load offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 484
  ;; Public source: emscripten_longjmp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Initial table slot: 1735
  (func $via_image_encode_to_bytes_484 (type 2) (param i32 i32)
    i32.const 1871220
    i32.load
    i32.eqz
    if  ;; label = @1
      i32.const 1871224
      i32.const 1
      local.get 1
      local.get 1
      i32.const 1
      i32.le_u
      select
      i32.store
      i32.const 1871220
      local.get 0
      i32.store
    end
    call $host_Sa)
  ;; Function 485
  ;; Public source: GrBackendFormats::AsGLFormat(GrBackendFormat const&) | src/gpu/ganesh/gl/GrGLBackendSurface.cpp | match: exact
  (func $fn_485 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=96
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=88
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      call $fn_1153
      local.set 1
    end
    local.get 1)
  ;; Function 486
  ;; Public source: GrSurfaceProxy::backingStoreDimensions() const | src/gpu/ganesh/GrSurfaceProxy.cpp | match: exact
  (func $fn_486 (type 2) (param i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      local.tee 3
      if  ;; label = @2
        local.get 0
        local.get 3
        i64.load offset=140 align=4
        i64.store align=4
        br 1 (;@1;)
      end
      local.get 1
      i64.load offset=120
      local.set 4
      local.get 1
      i32.load offset=128
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 4
        i64.store align=4
        br 1 (;@1;)
      end
      local.get 2
      local.get 4
      i64.store
      local.get 2
      local.get 4
      i64.store offset=8
      local.get 0
      local.get 2
      call $fn_1427
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 487
  ;; Public source: GrSimpleMeshDrawOpHelper::~GrSimpleMeshDrawOpHelper() | src/gpu/ganesh/ops/GrSimpleMeshDrawOpHelper.cpp | match: exact
  (func $fn_487 (type 0) (param i32)
    local.get 0
    i32.load
    local.tee 0
    if  ;; label = @1
      local.get 0
      call $fn_633
    end)
  ;; Function 488
  ;; Public source: GrProcessorSet::GrProcessorSet(GrPaint&&) | src/gpu/ganesh/GrProcessorSet.cpp | match: exact
  (func $fn_488 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 1
    i32.load
    local.set 2
    local.get 0
    i32.const 0
    i32.store8 offset=12
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 1
    i32.load offset=4
    local.set 3
    local.get 1
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.load
    local.set 2
    local.get 0
    local.get 3
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 1
    i32.load offset=8
    local.set 2
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 489
  (func $fn_489 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=20
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=4
      i32.sub
      local.tee 3
      i32.const 9
      i32.shr_u
      local.set 4
      local.get 0
      i32.load offset=40
      local.set 5
      block (result i32)  ;; label = @2
        i32.const 0
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=36
            local.tee 1
            local.get 0
            i32.atomic.load offset=28
            local.tee 2
            i32.le_u
            br_if 0 (;@4;)
            local.get 5
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 2
            i32.load
            local.get 4
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=52
            local.get 2
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
            br 1 (;@3;)
          end
          i32.const 0
          local.get 1
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          drop
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 5
                local.get 1
                local.get 6
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 2
                i32.const 3
                i32.shl
                i32.add
                i32.load
                local.tee 8
                local.get 4
                i32.gt_s
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.sub
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 4
                local.get 8
                i32.eq
                br_if 2 (;@4;)
                local.get 2
                i32.const 1
                i32.add
                local.set 6
              end
              local.get 1
              local.get 6
              i32.ge_s
              br_if 0 (;@5;)
            end
            i32.const 0
            br 2 (;@2;)
          end
          local.get 0
          local.get 2
          i32.atomic.store offset=28
          local.get 0
          i32.load offset=52
          local.get 5
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          i32.load offset=4
          i32.const 72
          i32.mul
          i32.add
        end
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 1
        local.get 3
        i32.const 3
        i32.shr_u
        i32.const 56
        i32.and
        i32.add
        i64.load offset=8
        local.get 3
        i32.const 63
        i32.and
        i64.extend_i32_u
        i64.shr_u
        i32.wrap_i64
        i32.const 1
        i32.and
      end
      local.get 0
      i32.load8_u offset=56
      local.tee 2
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 20
      i32.add
      local.set 1
      local.get 2
      if  ;; label = @2
        local.get 1
        local.get 3
        call $fn_265
        i32.const 0
        return
      end
      i32.const 0
      local.set 7
      local.get 3
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.store offset=24
      local.get 1
      local.get 3
      call $fn_243
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.const 3
      i32.shr_u
      i32.const 56
      i32.and
      i32.add
      local.tee 1
      local.get 1
      i64.load offset=8
      i64.const 1
      local.get 3
      i32.const 63
      i32.and
      i64.extend_i32_u
      i64.shl
      i64.or
      i64.store offset=8
      local.get 0
      i32.const -1
      i32.store
    end
    local.get 7)
  ;; Function 490
  ;; Public source: ucln_common_registerCleanup | third_party/externals/icu/source/common/ucln_cmn.cpp | match: close
  (func $fn_490 (type 2) (param i32 i32)
    local.get 0
    i32.const 28
    i32.eq
    if  ;; label = @1
      i32.const 1856656
      local.get 1
      i32.store
      return
    end
    local.get 0
    i32.const 28
    i32.le_u
    if  ;; label = @1
      i32.const 0
      call $fn_409
      local.get 0
      i32.const 2
      i32.shl
      i32.const 1856544
      i32.add
      local.get 1
      i32.store
      i32.const 1856536
      i32.atomic.load
      drop
    end)
  ;; Function 491
  ;; Public source: uprv_realloc | third_party/externals/icu/source/common/cmemory.cpp | match: exact
  (func $fn_491 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 363968
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 363968
        return
      end
      i32.const 1856408
      i32.load
      local.tee 0
      if  ;; label = @2
        i32.const 1856412
        i32.load
        local.get 1
        local.get 0
        call_indirect (type 3)
        return
      end
      local.get 1
      call $malloc
      return
    end
    local.get 1
    i32.eqz
    if  ;; label = @1
      i32.const 1856416
      i32.load
      local.tee 1
      if  ;; label = @2
        i32.const 1856412
        i32.load
        local.get 0
        local.get 1
        call_indirect (type 2)
        i32.const 363968
        return
      end
      local.get 0
      call $free
      i32.const 363968
      return
    end
    i32.const 1856420
    i32.load
    local.tee 2
    if  ;; label = @1
      i32.const 1856412
      i32.load
      local.get 0
      local.get 1
      local.get 2
      call_indirect (type 5)
      return
    end
    local.get 0
    local.get 1
    call $fn_229)
  ;; Function 492
  ;; Initial table slot: 4900
  ;; Direct callers in the API: pencil_image_encode_to_bytes, pencil_picture_serialize
  (func $fn_492 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      call $fn_717
      return
    end
    local.get 0
    i32.const 0
    local.get 2
    call $fn_395
    local.get 1
    i32.load offset=4
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load
      i32.load offset=12
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 2
          i32.load
          local.get 2
          call $free_if_nonzero_208
          local.tee 2
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        i32.load offset=4
        local.get 2
        i32.const 12
        i32.add
        local.tee 0
        i32.sub
        local.tee 4
        if  ;; label = @3
          local.get 3
          local.get 0
          local.get 4
          memory.copy
        end
        local.get 2
        i32.load
        local.get 2
        call $free_if_nonzero_208
        local.get 3
        local.get 4
        i32.add
        local.set 3
        local.tee 2
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.const 0
    i32.store offset=12
    local.get 1
    i64.const 0
    i64.store offset=4 align=4)
  ;; Function 493
  ;; Public source: SkSL::Inliner::inlineExpression(SkSL::Position, skia_private::THashMap<SkSL::Variable const*, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>, SkGoodHash>*, SkSL::SymbolTable*, SkSL::Expression const&) | src/sksl/SkSLInliner.cpp | match: exact
  (func $fn_493 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 432
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 4
                                                        i32.load offset=8
                                                        i32.const 25
                                                        i32.sub
                                                        br_table 0 (;@26;) 3 (;@23;) 4 (;@22;) 5 (;@21;) 6 (;@20;) 7 (;@19;) 8 (;@18;) 9 (;@17;) 10 (;@16;) 11 (;@15;) 12 (;@14;) 1 (;@25;) 13 (;@13;) 15 (;@11;) 14 (;@12;) 16 (;@10;) 2 (;@24;) 17 (;@9;) 25 (;@1;) 19 (;@7;) 18 (;@8;) 20 (;@6;) 21 (;@5;) 22 (;@4;) 23 (;@3;) 24 (;@2;) 25 (;@1;)
                                                      end
                                                      local.get 0
                                                      i32.load
                                                      local.get 5
                                                      local.get 1
                                                      i32.load
                                                      local.tee 7
                                                      i32.store offset=404
                                                      i32.const 0
                                                      local.set 1
                                                      local.get 4
                                                      i32.load offset=16
                                                      local.tee 8
                                                      if  ;; label = @26
                                                        local.get 5
                                                        local.get 7
                                                        i32.store offset=16
                                                        local.get 5
                                                        local.get 7
                                                        i32.store offset=416
                                                        local.get 0
                                                        local.get 5
                                                        i32.const 16
                                                        i32.add
                                                        local.get 2
                                                        local.get 3
                                                        local.get 8
                                                        call $fn_493
                                                        local.set 6
                                                      end
                                                      local.get 4
                                                      i32.load8_u offset=20
                                                      local.set 8
                                                      local.get 4
                                                      i32.load offset=24
                                                      local.tee 4
                                                      if  ;; label = @26
                                                        local.get 5
                                                        local.get 7
                                                        i32.store offset=12
                                                        local.get 5
                                                        local.get 7
                                                        i32.store offset=416
                                                        local.get 0
                                                        local.get 5
                                                        i32.const 12
                                                        i32.add
                                                        local.get 2
                                                        local.get 3
                                                        local.get 4
                                                        call $fn_493
                                                        local.set 1
                                                      end
                                                      local.get 5
                                                      local.get 5
                                                      i32.load offset=404
                                                      i32.store offset=8
                                                      local.get 5
                                                      i32.const 8
                                                      i32.add
                                                      local.get 6
                                                      local.get 8
                                                      local.get 1
                                                      call $fn_828
                                                      local.set 6
                                                      br 24 (;@1;)
                                                    end
                                                    local.get 5
                                                    local.get 1
                                                    i32.load
                                                    local.tee 0
                                                    i32.store offset=400
                                                    local.get 4
                                                    i32.load
                                                    i32.load offset=24
                                                    local.set 1
                                                    local.get 5
                                                    local.get 0
                                                    i32.store offset=20
                                                    local.get 4
                                                    local.get 5
                                                    i32.const 20
                                                    i32.add
                                                    local.get 1
                                                    call_indirect (type 3)
                                                    local.set 6
                                                    br 23 (;@1;)
                                                  end
                                                  local.get 5
                                                  local.get 1
                                                  i32.load
                                                  local.tee 0
                                                  i32.store offset=396
                                                  local.get 4
                                                  i32.load
                                                  i32.load offset=24
                                                  local.set 1
                                                  local.get 5
                                                  local.get 0
                                                  i32.store offset=24
                                                  local.get 4
                                                  local.get 5
                                                  i32.const 24
                                                  i32.add
                                                  local.get 1
                                                  call_indirect (type 3)
                                                  local.set 6
                                                  br 22 (;@1;)
                                                end
                                                local.get 0
                                                i32.load
                                                local.set 6
                                                local.get 5
                                                local.get 1
                                                i32.load
                                                local.tee 9
                                                i32.store offset=392
                                                local.get 4
                                                i32.load offset=12
                                                local.get 6
                                                local.get 3
                                                call $fn_922
                                                local.set 10
                                                local.get 4
                                                i32.load offset=16
                                                local.set 7
                                                block  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=4
                                                  local.tee 1
                                                  i32.const 0
                                                  i32.le_s
                                                  br_if 0 (;@23;)
                                                  i32.const 1
                                                  local.get 7
                                                  i32.const 16
                                                  i32.shr_u
                                                  local.get 7
                                                  i32.xor
                                                  i32.const -2048144789
                                                  i32.mul
                                                  local.tee 6
                                                  i32.const 13
                                                  i32.shr_u
                                                  local.get 6
                                                  i32.xor
                                                  i32.const -1028477387
                                                  i32.mul
                                                  local.tee 6
                                                  i32.const 16
                                                  i32.shr_u
                                                  local.get 6
                                                  i32.xor
                                                  local.tee 6
                                                  local.get 6
                                                  i32.const 1
                                                  i32.le_u
                                                  select
                                                  local.tee 11
                                                  local.get 1
                                                  i32.const 1
                                                  i32.sub
                                                  i32.and
                                                  local.set 6
                                                  local.get 2
                                                  i32.load offset=8
                                                  local.set 12
                                                  loop  ;; label = @24
                                                    local.get 12
                                                    local.get 6
                                                    i32.const 12
                                                    i32.mul
                                                    i32.add
                                                    local.tee 8
                                                    i32.load
                                                    local.tee 13
                                                    i32.eqz
                                                    br_if 1 (;@23;)
                                                    block  ;; label = @25
                                                      local.get 11
                                                      local.get 13
                                                      i32.eq
                                                      if  ;; label = @26
                                                        local.get 8
                                                        i32.load offset=4
                                                        local.get 7
                                                        i32.eq
                                                        br_if 1 (;@25;)
                                                      end
                                                      local.get 6
                                                      local.get 1
                                                      i32.const 0
                                                      local.get 6
                                                      i32.const 0
                                                      i32.le_s
                                                      select
                                                      i32.add
                                                      i32.const 1
                                                      i32.sub
                                                      local.set 6
                                                      local.get 14
                                                      i32.const 1
                                                      i32.add
                                                      local.tee 14
                                                      local.get 1
                                                      i32.ne
                                                      br_if 1 (;@24;)
                                                      br 2 (;@23;)
                                                    end
                                                  end
                                                  local.get 8
                                                  i32.load offset=8
                                                  local.tee 1
                                                  i32.load offset=8
                                                  i32.const 50
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 1
                                                  i32.load offset=16
                                                  local.set 7
                                                end
                                                local.get 5
                                                i64.const 17179869184
                                                i64.store offset=384 align=4
                                                local.get 5
                                                local.get 5
                                                i32.const 372
                                                i32.add
                                                i32.store offset=380
                                                block  ;; label = @23
                                                  local.get 4
                                                  i32.load offset=32
                                                  local.tee 1
                                                  i32.const 0
                                                  i32.le_s
                                                  br_if 0 (;@23;)
                                                  local.get 1
                                                  i32.const 3
                                                  i32.lt_u
                                                  br_if 0 (;@23;)
                                                  i32.const 0
                                                  local.set 6
                                                  local.get 1
                                                  i32.const 1073741824
                                                  i32.ge_u
                                                  if  ;; label = @24
                                                    call $fn_230
                                                    local.get 5
                                                    i32.load offset=384
                                                    local.set 6
                                                  end
                                                  local.get 5
                                                  i64.const 1073741823
                                                  i64.store offset=424
                                                  local.get 5
                                                  i32.const 4
                                                  i32.store offset=416
                                                  local.get 5
                                                  i32.const 408
                                                  i32.add
                                                  local.get 5
                                                  i32.const 416
                                                  i32.add
                                                  local.get 1
                                                  local.get 6
                                                  i32.add
                                                  f64.const 0x1p+0 (;=1;)
                                                  call $fn_220
                                                  local.get 5
                                                  i32.load offset=412
                                                  local.set 8
                                                  local.get 5
                                                  i32.load offset=408
                                                  local.set 1
                                                  block  ;; label = @24
                                                    local.get 5
                                                    i32.load offset=384
                                                    i32.const 2
                                                    i32.shl
                                                    local.tee 6
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 6
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 1
                                                    local.get 5
                                                    i32.load offset=380
                                                    local.get 6
                                                    memory.copy
                                                  end
                                                  local.get 5
                                                  i32.load8_u offset=388
                                                  i32.const 1
                                                  i32.and
                                                  if  ;; label = @24
                                                    local.get 5
                                                    i32.load offset=380
                                                    call $free_if_nonzero_208
                                                  end
                                                  local.get 5
                                                  local.get 1
                                                  i32.store offset=380
                                                  local.get 5
                                                  local.get 8
                                                  i32.const 1
                                                  i32.shr_u
                                                  i32.const 1
                                                  i32.or
                                                  i32.store offset=388
                                                  local.get 4
                                                  i32.load offset=32
                                                  local.set 1
                                                end
                                                local.get 1
                                                if  ;; label = @23
                                                  local.get 4
                                                  i32.load offset=28
                                                  local.tee 6
                                                  local.get 1
                                                  i32.const 2
                                                  i32.shl
                                                  i32.add
                                                  local.set 8
                                                  loop  ;; label = @24
                                                    local.get 6
                                                    i32.load
                                                    local.tee 1
                                                    if (result i32)  ;; label = @25
                                                      local.get 5
                                                      local.get 9
                                                      i32.store offset=32
                                                      local.get 5
                                                      local.get 9
                                                      i32.store offset=416
                                                      local.get 0
                                                      local.get 5
                                                      i32.const 32
                                                      i32.add
                                                      local.get 2
                                                      local.get 3
                                                      local.get 1
                                                      call $fn_493
                                                    else
                                                      i32.const 0
                                                    end
                                                    local.set 1
                                                    block  ;; label = @25
                                                      local.get 5
                                                      i32.load offset=384
                                                      local.tee 4
                                                      local.get 5
                                                      i32.load offset=388
                                                      i32.const 1
                                                      i32.shr_u
                                                      i32.lt_s
                                                      if  ;; label = @26
                                                        local.get 5
                                                        i32.load offset=380
                                                        local.get 4
                                                        i32.const 2
                                                        i32.shl
                                                        i32.add
                                                        local.get 1
                                                        i32.store
                                                        br 1 (;@25;)
                                                      end
                                                      local.get 4
                                                      i32.const 1073741823
                                                      i32.ge_u
                                                      if  ;; label = @26
                                                        call $fn_230
                                                        local.get 5
                                                        i32.load offset=384
                                                        local.set 4
                                                      end
                                                      local.get 5
                                                      i64.const 1073741823
                                                      i64.store offset=424
                                                      local.get 5
                                                      i32.const 4
                                                      i32.store offset=416
                                                      local.get 5
                                                      i32.const 408
                                                      i32.add
                                                      local.get 5
                                                      i32.const 416
                                                      i32.add
                                                      local.get 4
                                                      i32.const 1
                                                      i32.add
                                                      f64.const 0x1.8p+0 (;=1.5;)
                                                      call $fn_220
                                                      local.get 5
                                                      i32.load offset=384
                                                      i32.const 2
                                                      i32.shl
                                                      local.tee 4
                                                      local.get 5
                                                      i32.load offset=408
                                                      i32.add
                                                      local.get 1
                                                      i32.store
                                                      local.get 5
                                                      i64.load offset=408
                                                      local.set 15
                                                      block  ;; label = @26
                                                        local.get 4
                                                        i32.eqz
                                                        local.tee 1
                                                        br_if 0 (;@26;)
                                                        local.get 1
                                                        br_if 0 (;@26;)
                                                        local.get 15
                                                        i32.wrap_i64
                                                        local.get 5
                                                        i32.load offset=380
                                                        local.get 4
                                                        memory.copy
                                                      end
                                                      local.get 5
                                                      i32.load8_u offset=388
                                                      i32.const 1
                                                      i32.and
                                                      if  ;; label = @26
                                                        local.get 5
                                                        i32.load offset=380
                                                        call $free_if_nonzero_208
                                                      end
                                                      local.get 5
                                                      local.get 15
                                                      i64.store32 offset=380
                                                      local.get 5
                                                      local.get 15
                                                      i64.const 33
                                                      i64.shr_u
                                                      i32.wrap_i64
                                                      i32.const 1
                                                      i32.or
                                                      i32.store offset=388
                                                      local.get 5
                                                      i32.load offset=384
                                                      local.set 4
                                                    end
                                                    local.get 5
                                                    local.get 4
                                                    i32.const 1
                                                    i32.add
                                                    i32.store offset=384
                                                    local.get 6
                                                    i32.const 4
                                                    i32.add
                                                    local.tee 6
                                                    local.get 8
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 5
                                                local.get 5
                                                i32.load offset=392
                                                i32.store offset=28
                                                local.get 5
                                                i32.const 28
                                                i32.add
                                                local.get 10
                                                local.get 7
                                                local.get 5
                                                i32.const 372
                                                i32.add
                                                call $fn_5394
                                                local.set 6
                                                local.get 5
                                                i32.load offset=384
                                                local.tee 1
                                                if  ;; label = @23
                                                  local.get 5
                                                  i32.load offset=380
                                                  local.tee 0
                                                  local.get 1
                                                  i32.const 2
                                                  i32.shl
                                                  i32.add
                                                  local.set 2
                                                  loop  ;; label = @24
                                                    local.get 0
                                                    i32.load
                                                    local.set 1
                                                    local.get 0
                                                    i32.const 0
                                                    i32.store
                                                    local.get 1
                                                    if  ;; label = @25
                                                      local.get 1
                                                      local.get 1
                                                      i32.load
                                                      i32.load offset=4
                                                      call_indirect (type 0)
                                                    end
                                                    local.get 0
                                                    i32.const 4
                                                    i32.add
                                                    local.tee 0
                                                    local.get 2
                                                    i32.lt_u
                                                    br_if 0 (;@24;)
                                                  end
                                                end
                                                local.get 5
                                                i32.load8_u offset=388
                                                i32.const 1
                                                i32.and
                                                i32.eqz
                                                br_if 21 (;@1;)
                                                local.get 5
                                                i32.load offset=380
                                                call $free_if_nonzero_208
                                                br 21 (;@1;)
                                              end
                                              local.get 0
                                              i32.load
                                              local.set 9
                                              local.get 5
                                              local.get 1
                                              i32.load
                                              local.tee 7
                                              i32.store offset=368
                                              local.get 4
                                              i32.load offset=12
                                              local.get 9
                                              local.get 3
                                              call $fn_922
                                              local.set 9
                                              local.get 5
                                              i64.const 17179869184
                                              i64.store offset=360 align=4
                                              local.get 5
                                              local.get 5
                                              i32.const 348
                                              i32.add
                                              i32.store offset=356
                                              block  ;; label = @22
                                                local.get 4
                                                i32.load offset=28
                                                local.tee 1
                                                i32.const 0
                                                i32.le_s
                                                br_if 0 (;@22;)
                                                local.get 1
                                                i32.const 3
                                                i32.lt_u
                                                br_if 0 (;@22;)
                                                local.get 1
                                                i32.const 1073741824
                                                i32.ge_u
                                                if  ;; label = @23
                                                  call $fn_230
                                                  local.get 5
                                                  i32.load offset=360
                                                  local.set 6
                                                end
                                                local.get 5
                                                i64.const 1073741823
                                                i64.store offset=424
                                                local.get 5
                                                i32.const 4
                                                i32.store offset=416
                                                local.get 5
                                                i32.const 408
                                                i32.add
                                                local.get 5
                                                i32.const 416
                                                i32.add
                                                local.get 1
                                                local.get 6
                                                i32.add
                                                f64.const 0x1p+0 (;=1;)
                                                call $fn_220
                                                local.get 5
                                                i32.load offset=412
                                                local.set 8
                                                local.get 5
                                                i32.load offset=408
                                                local.set 1
                                                block  ;; label = @23
                                                  local.get 5
                                                  i32.load offset=360
                                                  i32.const 2
                                                  i32.shl
                                                  local.tee 6
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 6
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 1
                                                  local.get 5
                                                  i32.load offset=356
                                                  local.get 6
                                                  memory.copy
                                                end
                                                local.get 5
                                                i32.load8_u offset=364
                                                i32.const 1
                                                i32.and
                                                if  ;; label = @23
                                                  local.get 5
                                                  i32.load offset=356
                                                  call $free_if_nonzero_208
                                                end
                                                local.get 5
                                                local.get 1
                                                i32.store offset=356
                                                local.get 5
                                                local.get 8
                                                i32.const 1
                                                i32.shr_u
                                                i32.const 1
                                                i32.or
                                                i32.store offset=364
                                                local.get 4
                                                i32.load offset=28
                                                local.set 1
                                              end
                                              local.get 1
                                              if  ;; label = @22
                                                local.get 4
                                                i32.load offset=24
                                                local.tee 6
                                                local.get 1
                                                i32.const 2
                                                i32.shl
                                                i32.add
                                                local.set 8
                                                loop  ;; label = @23
                                                  local.get 6
                                                  i32.load
                                                  local.tee 1
                                                  if (result i32)  ;; label = @24
                                                    local.get 5
                                                    local.get 7
                                                    i32.store offset=40
                                                    local.get 5
                                                    local.get 7
                                                    i32.store offset=416
                                                    local.get 0
                                                    local.get 5
                                                    i32.const 40
                                                    i32.add
                                                    local.get 2
                                                    local.get 3
                                                    local.get 1
                                                    call $fn_493
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.set 1
                                                  block  ;; label = @24
                                                    local.get 5
                                                    i32.load offset=360
                                                    local.tee 4
                                                    local.get 5
                                                    i32.load offset=364
                                                    i32.const 1
                                                    i32.shr_u
                                                    i32.lt_s
                                                    if  ;; label = @25
                                                      local.get 5
                                                      i32.load offset=356
                                                      local.get 4
                                                      i32.const 2
                                                      i32.shl
                                                      i32.add
                                                      local.get 1
                                                      i32.store
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 4
                                                    i32.const 1073741823
                                                    i32.ge_u
                                                    if  ;; label = @25
                                                      call $fn_230
                                                      local.get 5
                                                      i32.load offset=360
                                                      local.set 4
                                                    end
                                                    local.get 5
                                                    i64.const 1073741823
                                                    i64.store offset=424
                                                    local.get 5
                                                    i32.const 4
                                                    i32.store offset=416
                                                    local.get 5
                                                    i32.const 408
                                                    i32.add
                                                    local.get 5
                                                    i32.const 416
                                                    i32.add
                                                    local.get 4
                                                    i32.const 1
                                                    i32.add
                                                    f64.const 0x1.8p+0 (;=1.5;)
                                                    call $fn_220
                                                    local.get 5
                                                    i32.load offset=360
                                                    i32.const 2
                                                    i32.shl
                                                    local.tee 4
                                                    local.get 5
                                                    i32.load offset=408
                                                    i32.add
                                                    local.get 1
                                                    i32.store
                                                    local.get 5
                                                    i64.load offset=408
                                                    local.set 15
                                                    block  ;; label = @25
                                                      local.get 4
                                                      i32.eqz
                                                      local.tee 1
                                                      br_if 0 (;@25;)
                                                      local.get 1
                                                      br_if 0 (;@25;)
                                                      local.get 15
                                                      i32.wrap_i64
                                                      local.get 5
                                                      i32.load offset=356
                                                      local.get 4
                                                      memory.copy
                                                    end
                                                    local.get 5
                                                    i32.load8_u offset=364
                                                    i32.const 1
                                                    i32.and
                                                    if  ;; label = @25
                                                      local.get 5
                                                      i32.load offset=356
                                                      call $free_if_nonzero_208
                                                    end
                                                    local.get 5
                                                    local.get 15
                                                    i64.store32 offset=356
                                                    local.get 5
                                                    local.get 15
                                                    i64.const 33
                                                    i64.shr_u
                                                    i32.wrap_i64
                                                    i32.const 1
                                                    i32.or
                                                    i32.store offset=364
                                                    local.get 5
                                                    i32.load offset=360
                                                    local.set 4
                                                  end
                                                  local.get 5
                                                  local.get 4
                                                  i32.const 1
                                                  i32.add
                                                  i32.store offset=360
                                                  local.get 6
                                                  i32.const 4
                                                  i32.add
                                                  local.tee 6
                                                  local.get 8
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                end
                                              end
                                              local.get 5
                                              local.get 5
                                              i32.load offset=368
                                              i32.store offset=36
                                              local.get 5
                                              i32.const 36
                                              i32.add
                                              local.get 9
                                              local.get 5
                                              i32.const 348
                                              i32.add
                                              call $fn_2058
                                              local.set 6
                                              local.get 5
                                              i32.load offset=360
                                              local.tee 1
                                              if  ;; label = @22
                                                local.get 5
                                                i32.load offset=356
                                                local.tee 0
                                                local.get 1
                                                i32.const 2
                                                i32.shl
                                                i32.add
                                                local.set 2
                                                loop  ;; label = @23
                                                  local.get 0
                                                  i32.load
                                                  local.set 1
                                                  local.get 0
                                                  i32.const 0
                                                  i32.store
                                                  local.get 1
                                                  if  ;; label = @24
                                                    local.get 1
                                                    local.get 1
                                                    i32.load
                                                    i32.load offset=4
                                                    call_indirect (type 0)
                                                  end
                                                  local.get 0
                                                  i32.const 4
                                                  i32.add
                                                  local.tee 0
                                                  local.get 2
                                                  i32.lt_u
                                                  br_if 0 (;@23;)
                                                end
                                              end
                                              local.get 5
                                              i32.load8_u offset=364
                                              i32.const 1
                                              i32.and
                                              i32.eqz
                                              br_if 20 (;@1;)
                                              local.get 5
                                              i32.load offset=356
                                              call $free_if_nonzero_208
                                              br 20 (;@1;)
                                            end
                                            local.get 0
                                            i32.load
                                            local.set 6
                                            local.get 5
                                            local.get 1
                                            i32.load
                                            local.tee 1
                                            i32.store offset=344
                                            local.get 4
                                            i32.load offset=12
                                            local.get 6
                                            local.get 3
                                            call $fn_922
                                            local.set 7
                                            local.get 4
                                            i32.load offset=16
                                            local.tee 4
                                            if (result i32)  ;; label = @21
                                              local.get 5
                                              local.get 1
                                              i32.store offset=48
                                              local.get 5
                                              local.get 1
                                              i32.store offset=416
                                              local.get 0
                                              local.get 5
                                              i32.const 48
                                              i32.add
                                              local.get 2
                                              local.get 3
                                              local.get 4
                                              call $fn_493
                                            else
                                              i32.const 0
                                            end
                                            local.set 0
                                            local.get 5
                                            local.get 5
                                            i32.load offset=344
                                            i32.store offset=44
                                            local.get 6
                                            local.get 5
                                            i32.const 44
                                            i32.add
                                            local.get 7
                                            local.get 0
                                            call $fn_3422
                                            local.set 6
                                            br 19 (;@1;)
                                          end
                                          local.get 0
                                          i32.load
                                          local.set 7
                                          local.get 5
                                          local.get 1
                                          i32.load
                                          local.tee 9
                                          i32.store offset=340
                                          local.get 4
                                          i32.load offset=12
                                          local.get 7
                                          local.get 3
                                          call $fn_922
                                          local.set 8
                                          local.get 5
                                          i64.const 17179869184
                                          i64.store offset=332 align=4
                                          local.get 5
                                          local.get 5
                                          i32.const 320
                                          i32.add
                                          i32.store offset=328
                                          block  ;; label = @20
                                            local.get 4
                                            i32.load offset=28
                                            local.tee 1
                                            i32.const 0
                                            i32.le_s
                                            br_if 0 (;@20;)
                                            local.get 1
                                            i32.const 3
                                            i32.lt_u
                                            br_if 0 (;@20;)
                                            local.get 1
                                            i32.const 1073741824
                                            i32.ge_u
                                            if  ;; label = @21
                                              call $fn_230
                                              local.get 5
                                              i32.load offset=332
                                              local.set 6
                                            end
                                            local.get 5
                                            i64.const 1073741823
                                            i64.store offset=424
                                            local.get 5
                                            i32.const 4
                                            i32.store offset=416
                                            local.get 5
                                            i32.const 408
                                            i32.add
                                            local.get 5
                                            i32.const 416
                                            i32.add
                                            local.get 1
                                            local.get 6
                                            i32.add
                                            f64.const 0x1p+0 (;=1;)
                                            call $fn_220
                                            local.get 5
                                            i32.load offset=412
                                            local.set 10
                                            local.get 5
                                            i32.load offset=408
                                            local.set 1
                                            block  ;; label = @21
                                              local.get 5
                                              i32.load offset=332
                                              i32.const 2
                                              i32.shl
                                              local.tee 6
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 6
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 1
                                              local.get 5
                                              i32.load offset=328
                                              local.get 6
                                              memory.copy
                                            end
                                            local.get 5
                                            i32.load8_u offset=336
                                            i32.const 1
                                            i32.and
                                            if  ;; label = @21
                                              local.get 5
                                              i32.load offset=328
                                              call $free_if_nonzero_208
                                            end
                                            local.get 5
                                            local.get 1
                                            i32.store offset=328
                                            local.get 5
                                            local.get 10
                                            i32.const 1
                                            i32.shr_u
                                            i32.const 1
                                            i32.or
                                            i32.store offset=336
                                            local.get 4
                                            i32.load offset=28
                                            local.set 1
                                          end
                                          local.get 1
                                          if  ;; label = @20
                                            local.get 4
                                            i32.load offset=24
                                            local.tee 6
                                            local.get 1
                                            i32.const 2
                                            i32.shl
                                            i32.add
                                            local.set 10
                                            loop  ;; label = @21
                                              local.get 6
                                              i32.load
                                              local.tee 1
                                              if (result i32)  ;; label = @22
                                                local.get 5
                                                local.get 9
                                                i32.store offset=56
                                                local.get 5
                                                local.get 9
                                                i32.store offset=416
                                                local.get 0
                                                local.get 5
                                                i32.const 56
                                                i32.add
                                                local.get 2
                                                local.get 3
                                                local.get 1
                                                call $fn_493
                                              else
                                                i32.const 0
                                              end
                                              local.set 1
                                              block  ;; label = @22
                                                local.get 5
                                                i32.load offset=332
                                                local.tee 4
                                                local.get 5
                                                i32.load offset=336
                                                i32.const 1
                                                i32.shr_u
                                                i32.lt_s
                                                if  ;; label = @23
                                                  local.get 5
                                                  i32.load offset=328
                                                  local.get 4
                                                  i32.const 2
                                                  i32.shl
                                                  i32.add
                                                  local.get 1
                                                  i32.store
                                                  br 1 (;@22;)
                                                end
                                                local.get 4
                                                i32.const 1073741823
                                                i32.ge_u
                                                if  ;; label = @23
                                                  call $fn_230
                                                  local.get 5
                                                  i32.load offset=332
                                                  local.set 4
                                                end
                                                local.get 5
                                                i64.const 1073741823
                                                i64.store offset=424
                                                local.get 5
                                                i32.const 4
                                                i32.store offset=416
                                                local.get 5
                                                i32.const 408
                                                i32.add
                                                local.get 5
                                                i32.const 416
                                                i32.add
                                                local.get 4
                                                i32.const 1
                                                i32.add
                                                f64.const 0x1.8p+0 (;=1.5;)
                                                call $fn_220
                                                local.get 5
                                                i32.load offset=332
                                                i32.const 2
                                                i32.shl
                                                local.tee 4
                                                local.get 5
                                                i32.load offset=408
                                                i32.add
                                                local.get 1
                                                i32.store
                                                local.get 5
                                                i64.load offset=408
                                                local.set 15
                                                block  ;; label = @23
                                                  local.get 4
                                                  i32.eqz
                                                  local.tee 1
                                                  br_if 0 (;@23;)
                                                  local.get 1
                                                  br_if 0 (;@23;)
                                                  local.get 15
                                                  i32.wrap_i64
                                                  local.get 5
                                                  i32.load offset=328
                                                  local.get 4
                                                  memory.copy
                                                end
                                                local.get 5
                                                i32.load8_u offset=336
                                                i32.const 1
                                                i32.and
                                                if  ;; label = @23
                                                  local.get 5
                                                  i32.load offset=328
                                                  call $free_if_nonzero_208
                                                end
                                                local.get 5
                                                local.get 15
                                                i64.store32 offset=328
                                                local.get 5
                                                local.get 15
                                                i64.const 33
                                                i64.shr_u
                                                i32.wrap_i64
                                                i32.const 1
                                                i32.or
                                                i32.store offset=336
                                                local.get 5
                                                i32.load offset=332
                                                local.set 4
                                              end
                                              local.get 5
                                              local.get 4
                                              i32.const 1
                                              i32.add
                                              i32.store offset=332
                                              local.get 6
                                              i32.const 4
                                              i32.add
                                              local.tee 6
                                              local.get 10
                                              i32.ne
                                              br_if 0 (;@21;)
                                            end
                                          end
                                          local.get 5
                                          local.get 5
                                          i32.load offset=340
                                          i32.store offset=52
                                          local.get 7
                                          local.get 5
                                          i32.const 52
                                          i32.add
                                          local.get 8
                                          local.get 5
                                          i32.const 320
                                          i32.add
                                          call $fn_1369
                                          local.set 6
                                          local.get 5
                                          i32.load offset=332
                                          local.tee 1
                                          if  ;; label = @20
                                            local.get 5
                                            i32.load offset=328
                                            local.tee 0
                                            local.get 1
                                            i32.const 2
                                            i32.shl
                                            i32.add
                                            local.set 2
                                            loop  ;; label = @21
                                              local.get 0
                                              i32.load
                                              local.set 1
                                              local.get 0
                                              i32.const 0
                                              i32.store
                                              local.get 1
                                              if  ;; label = @22
                                                local.get 1
                                                local.get 1
                                                i32.load
                                                i32.load offset=4
                                                call_indirect (type 0)
                                              end
                                              local.get 0
                                              i32.const 4
                                              i32.add
                                              local.tee 0
                                              local.get 2
                                              i32.lt_u
                                              br_if 0 (;@21;)
                                            end
                                          end
                                          local.get 5
                                          i32.load8_u offset=336
                                          i32.const 1
                                          i32.and
                                          i32.eqz
                                          br_if 18 (;@1;)
                                          local.get 5
                                          i32.load offset=328
                                          call $free_if_nonzero_208
                                          br 18 (;@1;)
                                        end
                                        local.get 0
                                        i32.load
                                        local.set 6
                                        local.get 5
                                        local.get 1
                                        i32.load
                                        local.tee 1
                                        i32.store offset=316
                                        local.get 4
                                        i32.load offset=12
                                        local.get 6
                                        local.get 3
                                        call $fn_922
                                        local.set 7
                                        local.get 4
                                        i32.load offset=16
                                        local.tee 4
                                        if (result i32)  ;; label = @19
                                          local.get 5
                                          local.get 1
                                          i32.store offset=64
                                          local.get 5
                                          local.get 1
                                          i32.store offset=416
                                          local.get 0
                                          local.get 5
                                          i32.const -64
                                          i32.sub
                                          local.get 2
                                          local.get 3
                                          local.get 4
                                          call $fn_493
                                        else
                                          i32.const 0
                                        end
                                        local.set 0
                                        local.get 5
                                        local.get 5
                                        i32.load offset=316
                                        i32.store offset=60
                                        local.get 6
                                        local.get 5
                                        i32.const 60
                                        i32.add
                                        local.get 7
                                        local.get 0
                                        call $fn_1528
                                        local.set 6
                                        br 17 (;@1;)
                                      end
                                      local.get 0
                                      i32.load
                                      local.set 6
                                      local.get 5
                                      local.get 1
                                      i32.load
                                      local.tee 1
                                      i32.store offset=312
                                      local.get 4
                                      i32.load offset=12
                                      local.get 6
                                      local.get 3
                                      call $fn_922
                                      local.set 6
                                      local.get 4
                                      i32.load offset=16
                                      local.tee 4
                                      if (result i32)  ;; label = @18
                                        local.get 5
                                        local.get 1
                                        i32.store offset=72
                                        local.get 5
                                        local.get 1
                                        i32.store offset=416
                                        local.get 0
                                        local.get 5
                                        i32.const 72
                                        i32.add
                                        local.get 2
                                        local.get 3
                                        local.get 4
                                        call $fn_493
                                      else
                                        i32.const 0
                                      end
                                      local.set 0
                                      local.get 5
                                      local.get 5
                                      i32.load offset=312
                                      i32.store offset=68
                                      local.get 5
                                      i32.const 68
                                      i32.add
                                      local.get 6
                                      local.get 0
                                      call $fn_1768
                                      local.set 6
                                      br 16 (;@1;)
                                    end
                                    local.get 0
                                    i32.load
                                    local.set 6
                                    local.get 5
                                    local.get 1
                                    i32.load
                                    local.tee 1
                                    i32.store offset=308
                                    local.get 4
                                    i32.load offset=12
                                    local.get 6
                                    local.get 3
                                    call $fn_922
                                    local.set 6
                                    local.get 4
                                    i32.load offset=16
                                    local.tee 4
                                    if (result i32)  ;; label = @17
                                      local.get 5
                                      local.get 1
                                      i32.store offset=80
                                      local.get 5
                                      local.get 1
                                      i32.store offset=416
                                      local.get 0
                                      local.get 5
                                      i32.const 80
                                      i32.add
                                      local.get 2
                                      local.get 3
                                      local.get 4
                                      call $fn_493
                                    else
                                      i32.const 0
                                    end
                                    local.set 0
                                    local.get 5
                                    local.get 5
                                    i32.load offset=308
                                    i32.store offset=76
                                    local.get 5
                                    i32.const 76
                                    i32.add
                                    local.get 6
                                    local.get 0
                                    call $fn_5427
                                    local.set 6
                                    br 15 (;@1;)
                                  end
                                  local.get 0
                                  i32.load
                                  local.set 6
                                  local.get 5
                                  local.get 1
                                  i32.load
                                  local.tee 1
                                  i32.store offset=304
                                  local.get 4
                                  i32.load offset=12
                                  local.get 6
                                  local.get 3
                                  call $fn_922
                                  local.set 7
                                  local.get 4
                                  i32.load offset=16
                                  local.tee 4
                                  if (result i32)  ;; label = @16
                                    local.get 5
                                    local.get 1
                                    i32.store offset=88
                                    local.get 5
                                    local.get 1
                                    i32.store offset=416
                                    local.get 0
                                    local.get 5
                                    i32.const 88
                                    i32.add
                                    local.get 2
                                    local.get 3
                                    local.get 4
                                    call $fn_493
                                  else
                                    i32.const 0
                                  end
                                  local.set 0
                                  local.get 5
                                  local.get 5
                                  i32.load offset=304
                                  i32.store offset=84
                                  local.get 6
                                  local.get 5
                                  i32.const 84
                                  i32.add
                                  local.get 7
                                  local.get 0
                                  call $fn_1224
                                  local.set 6
                                  br 14 (;@1;)
                                end
                                local.get 0
                                i32.load
                                local.set 6
                                local.get 5
                                local.get 1
                                i32.load
                                local.tee 1
                                i32.store offset=300
                                local.get 4
                                i32.load offset=12
                                local.get 6
                                local.get 3
                                call $fn_922
                                local.set 6
                                local.get 4
                                i32.load offset=16
                                local.tee 4
                                if (result i32)  ;; label = @15
                                  local.get 5
                                  local.get 1
                                  i32.store offset=96
                                  local.get 5
                                  local.get 1
                                  i32.store offset=416
                                  local.get 0
                                  local.get 5
                                  i32.const 96
                                  i32.add
                                  local.get 2
                                  local.get 3
                                  local.get 4
                                  call $fn_493
                                else
                                  i32.const 0
                                end
                                local.set 0
                                local.get 5
                                local.get 5
                                i32.load offset=300
                                i32.store offset=92
                                local.get 5
                                i32.const 92
                                i32.add
                                local.get 6
                                local.get 0
                                call $fn_1225
                                local.set 6
                                br 13 (;@1;)
                              end
                              local.get 0
                              i32.load
                              local.set 9
                              local.get 5
                              local.get 1
                              i32.load
                              local.tee 7
                              i32.store offset=296
                              local.get 4
                              i32.load offset=12
                              local.get 9
                              local.get 3
                              call $fn_922
                              local.set 9
                              local.get 5
                              i64.const 17179869184
                              i64.store offset=288 align=4
                              local.get 5
                              local.get 5
                              i32.const 276
                              i32.add
                              i32.store offset=284
                              block  ;; label = @14
                                local.get 4
                                i32.load offset=28
                                local.tee 1
                                i32.const 0
                                i32.le_s
                                br_if 0 (;@14;)
                                local.get 1
                                i32.const 3
                                i32.lt_u
                                br_if 0 (;@14;)
                                local.get 1
                                i32.const 1073741824
                                i32.ge_u
                                if  ;; label = @15
                                  call $fn_230
                                  local.get 5
                                  i32.load offset=288
                                  local.set 6
                                end
                                local.get 5
                                i64.const 1073741823
                                i64.store offset=424
                                local.get 5
                                i32.const 4
                                i32.store offset=416
                                local.get 5
                                i32.const 408
                                i32.add
                                local.get 5
                                i32.const 416
                                i32.add
                                local.get 1
                                local.get 6
                                i32.add
                                f64.const 0x1p+0 (;=1;)
                                call $fn_220
                                local.get 5
                                i32.load offset=412
                                local.set 8
                                local.get 5
                                i32.load offset=408
                                local.set 1
                                block  ;; label = @15
                                  local.get 5
                                  i32.load offset=288
                                  i32.const 2
                                  i32.shl
                                  local.tee 6
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 6
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 1
                                  local.get 5
                                  i32.load offset=284
                                  local.get 6
                                  memory.copy
                                end
                                local.get 5
                                i32.load8_u offset=292
                                i32.const 1
                                i32.and
                                if  ;; label = @15
                                  local.get 5
                                  i32.load offset=284
                                  call $free_if_nonzero_208
                                end
                                local.get 5
                                local.get 1
                                i32.store offset=284
                                local.get 5
                                local.get 8
                                i32.const 1
                                i32.shr_u
                                i32.const 1
                                i32.or
                                i32.store offset=292
                                local.get 4
                                i32.load offset=28
                                local.set 1
                              end
                              local.get 1
                              if  ;; label = @14
                                local.get 4
                                i32.load offset=24
                                local.tee 6
                                local.get 1
                                i32.const 2
                                i32.shl
                                i32.add
                                local.set 8
                                loop  ;; label = @15
                                  local.get 6
                                  i32.load
                                  local.tee 1
                                  if (result i32)  ;; label = @16
                                    local.get 5
                                    local.get 7
                                    i32.store offset=104
                                    local.get 5
                                    local.get 7
                                    i32.store offset=416
                                    local.get 0
                                    local.get 5
                                    i32.const 104
                                    i32.add
                                    local.get 2
                                    local.get 3
                                    local.get 1
                                    call $fn_493
                                  else
                                    i32.const 0
                                  end
                                  local.set 1
                                  block  ;; label = @16
                                    local.get 5
                                    i32.load offset=288
                                    local.tee 4
                                    local.get 5
                                    i32.load offset=292
                                    i32.const 1
                                    i32.shr_u
                                    i32.lt_s
                                    if  ;; label = @17
                                      local.get 5
                                      i32.load offset=284
                                      local.get 4
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.get 1
                                      i32.store
                                      br 1 (;@16;)
                                    end
                                    local.get 4
                                    i32.const 1073741823
                                    i32.ge_u
                                    if  ;; label = @17
                                      call $fn_230
                                      local.get 5
                                      i32.load offset=288
                                      local.set 4
                                    end
                                    local.get 5
                                    i64.const 1073741823
                                    i64.store offset=424
                                    local.get 5
                                    i32.const 4
                                    i32.store offset=416
                                    local.get 5
                                    i32.const 408
                                    i32.add
                                    local.get 5
                                    i32.const 416
                                    i32.add
                                    local.get 4
                                    i32.const 1
                                    i32.add
                                    f64.const 0x1.8p+0 (;=1.5;)
                                    call $fn_220
                                    local.get 5
                                    i32.load offset=288
                                    i32.const 2
                                    i32.shl
                                    local.tee 4
                                    local.get 5
                                    i32.load offset=408
                                    i32.add
                                    local.get 1
                                    i32.store
                                    local.get 5
                                    i64.load offset=408
                                    local.set 15
                                    block  ;; label = @17
                                      local.get 4
                                      i32.eqz
                                      local.tee 1
                                      br_if 0 (;@17;)
                                      local.get 1
                                      br_if 0 (;@17;)
                                      local.get 15
                                      i32.wrap_i64
                                      local.get 5
                                      i32.load offset=284
                                      local.get 4
                                      memory.copy
                                    end
                                    local.get 5
                                    i32.load8_u offset=292
                                    i32.const 1
                                    i32.and
                                    if  ;; label = @17
                                      local.get 5
                                      i32.load offset=284
                                      call $free_if_nonzero_208
                                    end
                                    local.get 5
                                    local.get 15
                                    i64.store32 offset=284
                                    local.get 5
                                    local.get 15
                                    i64.const 33
                                    i64.shr_u
                                    i32.wrap_i64
                                    i32.const 1
                                    i32.or
                                    i32.store offset=292
                                    local.get 5
                                    i32.load offset=288
                                    local.set 4
                                  end
                                  local.get 5
                                  local.get 4
                                  i32.const 1
                                  i32.add
                                  i32.store offset=288
                                  local.get 6
                                  i32.const 4
                                  i32.add
                                  local.tee 6
                                  local.get 8
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 5
                              local.get 5
                              i32.load offset=296
                              i32.store offset=100
                              local.get 5
                              i32.const 100
                              i32.add
                              local.get 9
                              local.get 5
                              i32.const 276
                              i32.add
                              call $fn_3406
                              local.set 6
                              local.get 5
                              i32.load offset=288
                              local.tee 1
                              if  ;; label = @14
                                local.get 5
                                i32.load offset=284
                                local.tee 0
                                local.get 1
                                i32.const 2
                                i32.shl
                                i32.add
                                local.set 2
                                loop  ;; label = @15
                                  local.get 0
                                  i32.load
                                  local.set 1
                                  local.get 0
                                  i32.const 0
                                  i32.store
                                  local.get 1
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 1
                                    i32.load
                                    i32.load offset=4
                                    call_indirect (type 0)
                                  end
                                  local.get 0
                                  i32.const 4
                                  i32.add
                                  local.tee 0
                                  local.get 2
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 5
                              i32.load8_u offset=292
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 12 (;@1;)
                              local.get 5
                              i32.load offset=284
                              call $free_if_nonzero_208
                              br 12 (;@1;)
                            end
                            local.get 0
                            i32.load
                            drop
                            local.get 5
                            local.get 1
                            i32.load
                            local.tee 1
                            i32.store offset=272
                            local.get 4
                            i32.load offset=24
                            local.tee 6
                            if (result i32)  ;; label = @13
                              local.get 5
                              local.get 1
                              i32.store offset=112
                              local.get 5
                              local.get 1
                              i32.store offset=416
                              local.get 0
                              local.get 5
                              i32.const 112
                              i32.add
                              local.get 2
                              local.get 3
                              local.get 6
                              call $fn_493
                            else
                              i32.const 0
                            end
                            local.set 0
                            local.get 4
                            i32.load8_s offset=20
                            local.set 1
                            local.get 4
                            i32.load offset=16
                            local.set 2
                            local.get 5
                            local.get 5
                            i32.load offset=272
                            i32.store offset=108
                            local.get 5
                            i32.const 108
                            i32.add
                            local.get 0
                            local.get 2
                            local.get 1
                            call $fn_1525
                            local.set 6
                            br 11 (;@1;)
                          end
                          local.get 0
                          i32.load
                          local.set 7
                          local.get 5
                          local.get 1
                          i32.load
                          local.tee 9
                          i32.store offset=268
                          local.get 4
                          i32.load offset=12
                          local.get 7
                          local.get 3
                          call $fn_922
                          local.set 8
                          local.get 4
                          i32.load offset=16
                          local.set 10
                          local.get 5
                          i64.const 17179869184
                          i64.store offset=260 align=4
                          local.get 5
                          local.get 5
                          i32.const 248
                          i32.add
                          i32.store offset=256
                          block  ;; label = @12
                            local.get 4
                            i32.load offset=32
                            local.tee 1
                            i32.const 0
                            i32.le_s
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const 3
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const 1073741824
                            i32.ge_u
                            if  ;; label = @13
                              call $fn_230
                              local.get 5
                              i32.load offset=260
                              local.set 6
                            end
                            local.get 5
                            i64.const 1073741823
                            i64.store offset=424
                            local.get 5
                            i32.const 4
                            i32.store offset=416
                            local.get 5
                            i32.const 408
                            i32.add
                            local.get 5
                            i32.const 416
                            i32.add
                            local.get 1
                            local.get 6
                            i32.add
                            f64.const 0x1p+0 (;=1;)
                            call $fn_220
                            local.get 5
                            i32.load offset=412
                            local.set 11
                            local.get 5
                            i32.load offset=408
                            local.set 1
                            block  ;; label = @13
                              local.get 5
                              i32.load offset=260
                              i32.const 2
                              i32.shl
                              local.tee 6
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 6
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 5
                              i32.load offset=256
                              local.get 6
                              memory.copy
                            end
                            local.get 5
                            i32.load8_u offset=264
                            i32.const 1
                            i32.and
                            if  ;; label = @13
                              local.get 5
                              i32.load offset=256
                              call $free_if_nonzero_208
                            end
                            local.get 5
                            local.get 1
                            i32.store offset=256
                            local.get 5
                            local.get 11
                            i32.const 1
                            i32.shr_u
                            i32.const 1
                            i32.or
                            i32.store offset=264
                            local.get 4
                            i32.load offset=32
                            local.set 1
                          end
                          local.get 1
                          if  ;; label = @12
                            local.get 4
                            i32.load offset=28
                            local.tee 6
                            local.get 1
                            i32.const 2
                            i32.shl
                            i32.add
                            local.set 11
                            loop  ;; label = @13
                              local.get 6
                              i32.load
                              local.tee 1
                              if (result i32)  ;; label = @14
                                local.get 5
                                local.get 9
                                i32.store offset=120
                                local.get 5
                                local.get 9
                                i32.store offset=416
                                local.get 0
                                local.get 5
                                i32.const 120
                                i32.add
                                local.get 2
                                local.get 3
                                local.get 1
                                call $fn_493
                              else
                                i32.const 0
                              end
                              local.set 1
                              block  ;; label = @14
                                local.get 5
                                i32.load offset=260
                                local.tee 4
                                local.get 5
                                i32.load offset=264
                                i32.const 1
                                i32.shr_u
                                i32.lt_s
                                if  ;; label = @15
                                  local.get 5
                                  i32.load offset=256
                                  local.get 4
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.get 1
                                  i32.store
                                  br 1 (;@14;)
                                end
                                local.get 4
                                i32.const 1073741823
                                i32.ge_u
                                if  ;; label = @15
                                  call $fn_230
                                  local.get 5
                                  i32.load offset=260
                                  local.set 4
                                end
                                local.get 5
                                i64.const 1073741823
                                i64.store offset=424
                                local.get 5
                                i32.const 4
                                i32.store offset=416
                                local.get 5
                                i32.const 408
                                i32.add
                                local.get 5
                                i32.const 416
                                i32.add
                                local.get 4
                                i32.const 1
                                i32.add
                                f64.const 0x1.8p+0 (;=1.5;)
                                call $fn_220
                                local.get 5
                                i32.load offset=260
                                i32.const 2
                                i32.shl
                                local.tee 4
                                local.get 5
                                i32.load offset=408
                                i32.add
                                local.get 1
                                i32.store
                                local.get 5
                                i64.load offset=408
                                local.set 15
                                block  ;; label = @15
                                  local.get 4
                                  i32.eqz
                                  local.tee 1
                                  br_if 0 (;@15;)
                                  local.get 1
                                  br_if 0 (;@15;)
                                  local.get 15
                                  i32.wrap_i64
                                  local.get 5
                                  i32.load offset=256
                                  local.get 4
                                  memory.copy
                                end
                                local.get 5
                                i32.load8_u offset=264
                                i32.const 1
                                i32.and
                                if  ;; label = @15
                                  local.get 5
                                  i32.load offset=256
                                  call $free_if_nonzero_208
                                end
                                local.get 5
                                local.get 15
                                i64.store32 offset=256
                                local.get 5
                                local.get 15
                                i64.const 33
                                i64.shr_u
                                i32.wrap_i64
                                i32.const 1
                                i32.or
                                i32.store offset=264
                                local.get 5
                                i32.load offset=260
                                local.set 4
                              end
                              local.get 5
                              local.get 4
                              i32.const 1
                              i32.add
                              i32.store offset=260
                              local.get 6
                              i32.const 4
                              i32.add
                              local.tee 6
                              local.get 11
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 5
                          local.get 5
                          i32.load offset=268
                          i32.store offset=116
                          local.get 7
                          local.get 5
                          i32.const 116
                          i32.add
                          local.get 8
                          local.get 10
                          local.get 5
                          i32.const 248
                          i32.add
                          call $fn_5388
                          local.set 6
                          local.get 5
                          i32.load offset=260
                          local.tee 1
                          if  ;; label = @12
                            local.get 5
                            i32.load offset=256
                            local.tee 0
                            local.get 1
                            i32.const 2
                            i32.shl
                            i32.add
                            local.set 2
                            loop  ;; label = @13
                              local.get 0
                              i32.load
                              local.set 1
                              local.get 0
                              i32.const 0
                              i32.store
                              local.get 1
                              if  ;; label = @14
                                local.get 1
                                local.get 1
                                i32.load
                                i32.load offset=4
                                call_indirect (type 0)
                              end
                              local.get 0
                              i32.const 4
                              i32.add
                              local.tee 0
                              local.get 2
                              i32.lt_u
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 5
                          i32.load8_u offset=264
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 10 (;@1;)
                          local.get 5
                          i32.load offset=256
                          call $free_if_nonzero_208
                          br 10 (;@1;)
                        end
                        local.get 5
                        local.get 1
                        i32.load
                        local.tee 0
                        i32.store offset=244
                        local.get 4
                        i32.load
                        i32.load offset=24
                        local.set 1
                        local.get 5
                        local.get 0
                        i32.store offset=124
                        local.get 4
                        local.get 5
                        i32.const 124
                        i32.add
                        local.get 1
                        call_indirect (type 3)
                        local.set 6
                        br 9 (;@1;)
                      end
                      local.get 0
                      i32.load
                      local.get 5
                      local.get 1
                      i32.load
                      local.tee 7
                      i32.store offset=240
                      i32.const 0
                      local.set 1
                      local.get 4
                      i32.load offset=16
                      local.tee 8
                      if  ;; label = @10
                        local.get 5
                        local.get 7
                        i32.store offset=136
                        local.get 5
                        local.get 7
                        i32.store offset=416
                        local.get 0
                        local.get 5
                        i32.const 136
                        i32.add
                        local.get 2
                        local.get 3
                        local.get 8
                        call $fn_493
                        local.set 6
                      end
                      local.get 4
                      i32.load offset=20
                      local.tee 4
                      if  ;; label = @10
                        local.get 5
                        local.get 7
                        i32.store offset=132
                        local.get 5
                        local.get 7
                        i32.store offset=416
                        local.get 0
                        local.get 5
                        i32.const 132
                        i32.add
                        local.get 2
                        local.get 3
                        local.get 4
                        call $fn_493
                        local.set 1
                      end
                      local.get 5
                      local.get 5
                      i32.load offset=240
                      i32.store offset=128
                      local.get 5
                      i32.const 128
                      i32.add
                      local.get 6
                      local.get 1
                      call $fn_2543
                      local.set 6
                      br 8 (;@1;)
                    end
                    local.get 5
                    local.get 1
                    i32.load
                    local.tee 0
                    i32.store offset=236
                    local.get 4
                    i32.load
                    i32.load offset=24
                    local.set 1
                    local.get 5
                    local.get 0
                    i32.store offset=140
                    local.get 4
                    local.get 5
                    i32.const 140
                    i32.add
                    local.get 1
                    call_indirect (type 3)
                    local.set 6
                    br 7 (;@1;)
                  end
                  local.get 0
                  i32.load
                  local.get 5
                  local.get 1
                  i32.load
                  local.tee 1
                  i32.store offset=232
                  local.get 4
                  i32.load8_u offset=16
                  local.set 7
                  local.get 4
                  i32.load offset=20
                  local.tee 4
                  if (result i32)  ;; label = @8
                    local.get 5
                    local.get 1
                    i32.store offset=148
                    local.get 5
                    local.get 1
                    i32.store offset=416
                    local.get 0
                    local.get 5
                    i32.const 148
                    i32.add
                    local.get 2
                    local.get 3
                    local.get 4
                    call $fn_493
                  else
                    i32.const 0
                  end
                  local.set 0
                  local.get 5
                  local.get 5
                  i32.load offset=232
                  i32.store offset=144
                  local.get 5
                  i32.const 144
                  i32.add
                  local.get 7
                  local.get 0
                  call $fn_2057
                  local.set 6
                  br 6 (;@1;)
                end
                local.get 0
                i32.load
                drop
                local.get 5
                local.get 1
                i32.load
                local.tee 1
                i32.store offset=228
                local.get 4
                i32.load offset=16
                local.tee 6
                if (result i32)  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.store offset=156
                  local.get 5
                  local.get 1
                  i32.store offset=416
                  local.get 0
                  local.get 5
                  i32.const 156
                  i32.add
                  local.get 2
                  local.get 3
                  local.get 6
                  call $fn_493
                else
                  i32.const 0
                end
                local.set 1
                local.get 4
                i32.load8_u offset=20
                local.set 2
                local.get 5
                local.get 5
                i32.load offset=228
                i32.store offset=152
                i32.const 24
                call $fn_245
                local.set 0
                local.get 5
                i32.load offset=152
                local.set 3
                local.get 0
                local.get 1
                i32.load offset=12
                i32.store offset=12
                local.get 0
                i32.const 44
                i32.store offset=8
                local.get 0
                local.get 3
                i32.store offset=4
                local.get 0
                local.get 2
                i32.store8 offset=20
                local.get 0
                local.get 1
                i32.store offset=16
                local.get 0
                i32.const 935024
                i32.store
                local.get 0
                local.set 6
                br 5 (;@1;)
              end
              local.get 0
              i32.load
              local.get 5
              local.get 1
              i32.load
              local.tee 1
              i32.store offset=224
              local.get 4
              i32.load offset=16
              local.set 2
              local.get 5
              local.get 1
              i32.store offset=160
              i32.load
              i32.load offset=96
              local.set 1
              i32.const 20
              call $fn_245
              local.set 0
              local.get 5
              i32.load offset=160
              local.set 3
              local.get 0
              local.get 1
              i32.store offset=12
              local.get 0
              i32.const 46
              i32.store offset=8
              local.get 0
              local.get 3
              i32.store offset=4
              local.get 0
              local.get 2
              i32.store offset=16
              local.get 0
              i32.const 929184
              i32.store
              local.get 0
              local.set 6
              br 4 (;@1;)
            end
            local.get 0
            i32.load
            local.get 5
            local.get 1
            i32.load
            local.tee 1
            i32.store offset=220
            local.get 4
            i32.load offset=16
            local.tee 7
            if (result i32)  ;; label = @5
              local.get 5
              local.get 1
              i32.store offset=168
              local.get 5
              local.get 1
              i32.store offset=416
              local.get 0
              local.get 5
              i32.const 168
              i32.add
              local.get 2
              local.get 3
              local.get 7
              call $fn_493
            else
              i32.const 0
            end
            local.set 1
            local.get 5
            local.get 4
            i32.load8_u offset=24
            local.tee 0
            i32.store8 offset=219
            local.get 0
            if  ;; label = @5
              local.get 5
              i32.const 215
              i32.add
              local.get 4
              i32.const 20
              i32.add
              local.get 0
              memory.copy
            end
            local.get 5
            local.get 5
            i32.load offset=220
            i32.store offset=164
            local.get 5
            i32.const 164
            i32.add
            local.get 1
            local.get 5
            i32.const 215
            i32.add
            call $fn_968
            local.set 6
            br 3 (;@1;)
          end
          local.get 0
          i32.load
          local.get 5
          local.get 1
          i32.load
          local.tee 7
          i32.store offset=208
          i32.const 0
          local.set 1
          local.get 4
          i32.load offset=16
          local.tee 8
          if  ;; label = @4
            local.get 5
            local.get 7
            i32.store offset=184
            local.get 5
            local.get 7
            i32.store offset=416
            local.get 0
            local.get 5
            i32.const 184
            i32.add
            local.get 2
            local.get 3
            local.get 8
            call $fn_493
            local.set 6
          end
          local.get 4
          i32.load offset=20
          local.tee 8
          if  ;; label = @4
            local.get 5
            local.get 7
            i32.store offset=180
            local.get 5
            local.get 7
            i32.store offset=416
            local.get 0
            local.get 5
            i32.const 180
            i32.add
            local.get 2
            local.get 3
            local.get 8
            call $fn_493
            local.set 1
          end
          local.get 4
          i32.load offset=24
          local.tee 4
          if (result i32)  ;; label = @4
            local.get 5
            local.get 7
            i32.store offset=176
            local.get 5
            local.get 7
            i32.store offset=416
            local.get 0
            local.get 5
            i32.const 176
            i32.add
            local.get 2
            local.get 3
            local.get 4
            call $fn_493
          else
            i32.const 0
          end
          local.set 0
          local.get 5
          local.get 5
          i32.load offset=208
          i32.store offset=172
          local.get 5
          i32.const 172
          i32.add
          local.get 6
          local.get 1
          local.get 0
          call $fn_5396
          local.set 6
          br 2 (;@1;)
        end
        local.get 5
        local.get 1
        i32.load
        local.tee 0
        i32.store offset=204
        local.get 4
        i32.load
        i32.load offset=24
        local.set 1
        local.get 5
        local.get 0
        i32.store offset=188
        local.get 4
        local.get 5
        i32.const 188
        i32.add
        local.get 1
        call_indirect (type 3)
        local.set 6
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 4
          i32.load offset=16
          local.tee 6
          i32.const 16
          i32.shr_u
          local.get 6
          i32.xor
          i32.const -2048144789
          i32.mul
          local.tee 0
          i32.const 13
          i32.shr_u
          local.get 0
          i32.xor
          i32.const -1028477387
          i32.mul
          local.tee 0
          i32.const 16
          i32.shr_u
          local.get 0
          i32.xor
          local.tee 0
          local.get 0
          i32.const 1
          i32.le_u
          select
          local.tee 9
          local.get 3
          i32.const 1
          i32.sub
          i32.and
          local.set 0
          local.get 2
          i32.load offset=8
          local.set 8
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 8
            local.get 0
            i32.const 12
            i32.mul
            i32.add
            local.tee 7
            i32.load
            local.tee 10
            i32.eqz
            br_if 1 (;@3;)
            local.get 9
            local.get 10
            i32.eq
            if  ;; label = @5
              local.get 7
              i32.load offset=4
              local.get 6
              i32.eq
              br_if 3 (;@2;)
            end
            local.get 0
            local.get 3
            i32.const 0
            local.get 0
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 0
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 1
        i32.load
        local.tee 0
        i32.store offset=200
        local.get 4
        i32.load
        i32.load offset=24
        local.set 1
        local.get 5
        local.get 0
        i32.store offset=192
        local.get 4
        local.get 5
        i32.const 192
        i32.add
        local.get 1
        call_indirect (type 3)
        local.set 6
        br 1 (;@1;)
      end
      local.get 4
      i32.load8_s offset=20
      local.set 2
      local.get 7
      i32.load offset=8
      local.set 0
      local.get 5
      local.get 1
      i32.load
      local.tee 1
      i32.store offset=416
      local.get 0
      i32.load
      i32.load offset=24
      local.set 3
      local.get 5
      local.get 1
      i32.store offset=196
      local.get 0
      local.get 5
      i32.const 196
      i32.add
      local.get 3
      call_indirect (type 3)
      local.tee 6
      local.get 2
      i32.const 0
      call $fn_1036
      drop
    end
    local.get 5
    i32.const 432
    i32.add
    global.set 0
    local.get 6)
  ;; Function 494
  (func $fn_494 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 2
    i32.const 5
    i32.add
    local.tee 3
    local.get 3
    local.get 1
    call $fn_2676
    local.get 3
    i32.sub
    local.get 0
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 495
  ;; Direct call path from pencil_image_filter_make_image
  (func $via_image_filter_make_image_495 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32 f32)
    block  ;; label = @1
      local.get 1
      f32.load
      local.tee 6
      local.get 1
      f32.load offset=8
      local.tee 5
      f32.lt
      if  ;; label = @2
        local.get 1
        f32.load offset=4
        local.tee 3
        local.get 1
        f32.load offset=12
        local.tee 4
        f32.lt
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8
      local.get 0
      i32.const 0
      i32.store8 offset=40
      return
    end
    local.get 2
    f32.load offset=4
    local.tee 7
    local.get 3
    local.get 2
    f32.load offset=12
    local.get 7
    f32.sub
    local.get 4
    local.get 3
    f32.sub
    f32.div
    local.get 2
    f32.load offset=8
    local.get 2
    f32.load
    local.tee 7
    f32.sub
    local.get 5
    local.get 6
    f32.sub
    f32.div
    local.set 3
    local.tee 5
    f32.mul
    f32.sub
    local.set 4
    local.get 0
    i32.const 1065353216
    i32.store offset=32
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    local.get 4
    f32.store offset=20
    local.get 0
    local.get 5
    f32.store offset=16
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 7
    local.get 6
    local.get 3
    f32.mul
    f32.sub
    local.tee 6
    f32.store offset=8
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    local.get 3
    f32.store
    local.get 0
    local.get 6
    f32.const 0x0p+0 (;=0;)
    f32.ne
    local.get 4
    f32.const 0x0p+0 (;=0;)
    f32.ne
    i32.or
    i32.const 2
    i32.const 2
    i32.const 0
    local.get 5
    f32.const 0x1p+0 (;=1;)
    f32.ne
    select
    local.get 3
    f32.const 0x1p+0 (;=1;)
    f32.ne
    select
    i32.or
    local.tee 1
    i32.const 16
    i32.or
    local.get 1
    local.get 5
    f32.const 0x0p+0 (;=0;)
    f32.ne
    select
    local.get 1
    local.get 3
    f32.const 0x0p+0 (;=0;)
    f32.ne
    select
    i32.store offset=36
    local.get 0
    i32.const 1
    i32.store8 offset=40)
  ;; Function 496
  ;; Public source: FT_Stream_ReadULong | third_party/externals/freetype/src/base/ftbase.c | match: close
  (func $fn_496 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i32.const 85
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.const 3
      i32.add
      i32.le_u
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=20
            local.tee 6
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 4
              i32.const 12
              i32.add
              local.tee 7
              i32.const 4
              local.get 6
              call_indirect (type 8)
              i32.const 4
              i32.ne
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=8
              local.set 3
              local.get 7
              br 1 (;@4;)
            end
            local.get 0
            i32.load
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 3
            i32.add
          end
          i32.load align=1
          local.tee 2
          i32.const 24
          i32.shl
          local.get 2
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 2
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 2
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          br 1 (;@2;)
        end
        i32.const 0
      end
      local.set 2
      local.get 0
      local.get 3
      i32.const 4
      i32.add
      i32.store offset=8
      i32.const 0
      local.set 5
    end
    local.get 1
    local.get 5
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 497
  ;; Public source: std::__2::locale::id::__get() | match: likely
  (func $fn_497 (type 1) (param i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    i32.store offset=4
    local.get 0
    i32.load
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.const 4
      i32.add
      i32.store offset=12
      local.get 1
      local.get 1
      i32.const 12
      i32.add
      i32.store offset=8
      local.get 0
      local.get 1
      i32.const 8
      i32.add
      i32.const 9037
      call $fn_3652
    end
    local.get 0
    i32.load offset=4
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    i32.const 1
    i32.sub)
  ;; Function 498
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_498 (type 63) (param f32) (result i32)
    local.get 0
    call $via_image_encode_to_bytes_6012
    i32.trunc_sat_f32_s)
  ;; Function 499
  ;; Public source: SkTDStorage::append(int) | src/core/SkTDArray.cpp | match: exact
  (func $fn_499 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=12
    local.tee 2
    i32.sub
    i32.le_s
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      i32.add
      i32.store offset=12
      return
    end
    local.get 0
    local.get 2
    local.get 1
    i32.const 0
    call $fn_1581
    drop)

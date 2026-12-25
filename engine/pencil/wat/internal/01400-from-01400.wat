  ;; Function 1400
  ;; Public source: bool std::__2::__sort3[abi:nqn230103]<std::__2::_ClassicAlgPolicy, std::__2::ranges::less, float*, 0>(float*, float*, float*, std::__2::ranges::less) | match: exact
  (func $fn_1400 (type 4) (param i32 i32 i32)
    (local f32 f32 i32)
    local.get 2
    local.get 2
    f32.load
    local.tee 3
    local.get 1
    f32.load
    local.tee 4
    local.get 3
    local.get 4
    f32.gt
    local.tee 5
    select
    f32.store
    local.get 1
    local.get 4
    local.get 3
    local.get 5
    select
    f32.store
    local.get 0
    local.get 1
    local.get 2
    call $fn_2702)
  ;; Function 1401
  ;; Public source: strtox | match: likely
  (func $fn_1401 (type 177) (param i32 i32 i32 i64) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 36
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load8_u
            local.tee 6
            br_if 1 (;@3;)
            local.get 0
            local.set 4
            br 2 (;@2;)
          end
          i32.const 1870720
          i32.const 28
          i32.store
          i64.const 0
          local.set 3
          br 2 (;@1;)
        end
        local.get 0
        local.set 4
        block  ;; label = @3
          loop  ;; label = @4
            local.get 6
            i32.extend8_s
            local.tee 5
            i32.const 32
            i32.eq
            local.get 5
            i32.const 9
            i32.sub
            i32.const 5
            i32.lt_u
            i32.or
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load8_u offset=1
            local.set 6
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 6
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 6
          i32.const 255
          i32.and
          local.tee 5
          i32.const 43
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 0 (;@3;) 1 (;@2;)
        end
        i32.const -1
        i32.const 0
        local.get 5
        i32.const 45
        i32.eq
        select
        local.set 7
        local.get 4
        i32.const 1
        i32.add
        local.set 4
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 16
          i32.or
          i32.const 16
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load8_u
          i32.const 48
          i32.ne
          br_if 0 (;@3;)
          i32.const 1
          local.set 9
          local.get 4
          i32.load8_u offset=1
          i32.const 223
          i32.and
          i32.const 88
          i32.eq
          if  ;; label = @4
            local.get 4
            i32.const 2
            i32.add
            local.set 4
            i32.const 16
            br 2 (;@2;)
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 2
          i32.const 8
          local.get 2
          select
          br 1 (;@2;)
        end
        local.get 2
        i32.const 10
        local.get 2
        select
      end
      local.tee 10
      i64.extend_i32_u
      local.set 12
      i32.const 0
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load8_u
            local.tee 5
            i32.const 48
            i32.sub
            local.tee 6
            i32.const 255
            i32.and
            i32.const 10
            i32.lt_u
            br_if 0 (;@4;)
            local.get 5
            i32.const 97
            i32.sub
            i32.const 255
            i32.and
            i32.const 25
            i32.le_u
            if  ;; label = @5
              local.get 5
              i32.const 87
              i32.sub
              local.set 6
              br 1 (;@4;)
            end
            local.get 5
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 25
            i32.gt_u
            br_if 1 (;@3;)
            local.get 5
            i32.const 55
            i32.sub
            local.set 6
          end
          local.get 10
          local.get 6
          i32.const 255
          i32.and
          i32.le_s
          br_if 0 (;@3;)
          local.get 8
          local.get 12
          i64.const 0
          local.get 11
          i64.const 0
          call $fn_534
          i32.const 1
          local.set 5
          block  ;; label = @4
            local.get 8
            i64.load offset=8
            i64.const 0
            i64.ne
            br_if 0 (;@4;)
            local.get 11
            local.get 12
            i64.mul
            local.tee 13
            local.get 6
            i64.extend_i32_u
            i64.const 255
            i64.and
            local.tee 14
            i64.const -1
            i64.xor
            i64.gt_u
            br_if 0 (;@4;)
            local.get 13
            local.get 14
            i64.add
            local.set 11
            i32.const 1
            local.set 9
            local.get 2
            local.set 5
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 5
          local.set 2
          br 1 (;@2;)
        end
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 4
        local.get 0
        local.get 9
        select
        i32.store
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            i32.const 1870720
            i32.const 68
            i32.store
            local.get 7
            i32.const 0
            local.get 3
            i64.const 1
            i64.and
            i64.eqz
            select
            local.set 7
            local.get 3
            local.set 11
            br 1 (;@3;)
          end
          local.get 3
          local.get 11
          i64.gt_u
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 7
          br_if 0 (;@3;)
          local.get 3
          i32.wrap_i64
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1870720
          i32.const 68
          i32.store
          local.get 3
          i64.const 1
          i64.sub
          local.set 3
          br 2 (;@1;)
        end
        local.get 3
        local.get 11
        i64.ge_u
        br_if 0 (;@2;)
        i32.const 1870720
        i32.const 68
        i32.store
        br 1 (;@1;)
      end
      local.get 11
      local.get 7
      i64.extend_i32_s
      local.tee 3
      i64.xor
      local.get 3
      i64.sub
      local.set 3
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 1402
  ;; Public source: atan2f | match: likely
  (func $fn_1402 (type 83) (param f32 f32) (result f32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.reinterpret_f32
      i32.const 2147483647
      i32.and
      i32.const 2139095040
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.reinterpret_f32
        i32.const 2147483647
        i32.and
        i32.const 2139095041
        i32.lt_u
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      f32.add
      return
    end
    local.get 1
    i32.reinterpret_f32
    local.tee 2
    i32.const 1065353216
    i32.eq
    if  ;; label = @1
      local.get 0
      call $fn_2154
      return
    end
    local.get 2
    i32.const 30
    i32.shr_u
    i32.const 2
    i32.and
    local.tee 5
    local.get 0
    i32.reinterpret_f32
    local.tee 3
    i32.const 31
    i32.shr_u
    i32.or
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const 2147483647
                i32.and
                local.tee 3
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.const 2
                  i32.sub
                  br_table 1 (;@6;) 2 (;@5;) 5 (;@2;)
                end
                local.get 2
                i32.const 2147483647
                i32.and
                local.tee 2
                i32.const 2139095040
                i32.eq
                br_if 3 (;@3;)
                local.get 2
                br_if 2 (;@4;)
                f32.const 0x1.921fb6p+0 (;=1.5708;)
                local.get 0
                f32.copysign
                return
              end
              f32.const 0x1.921fb6p+1 (;=3.14159;)
              return
            end
            f32.const -0x1.921fb6p+1 (;=-3.14159;)
            return
          end
          local.get 3
          i32.const 2139095040
          i32.ne
          local.get 2
          i32.const 218103808
          i32.add
          local.get 3
          i32.ge_u
          i32.and
          i32.eqz
          if  ;; label = @4
            f32.const 0x1.921fb6p+0 (;=1.5708;)
            local.get 0
            f32.copysign
            return
          end
          block (result f32)  ;; label = @4
            local.get 5
            if  ;; label = @5
              f32.const 0x0p+0 (;=0;)
              local.get 3
              i32.const 218103808
              i32.add
              local.get 2
              i32.lt_u
              br_if 1 (;@4;)
              drop
            end
            local.get 0
            local.get 1
            f32.div
            f32.abs
            call $fn_2154
          end
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 4 (;@2;)
              end
              local.get 0
              f32.neg
              return
            end
            f32.const 0x1.921fb6p+1 (;=3.14159;)
            local.get 0
            f32.const 0x1.777a5cp-24 (;=8.74228e-08;)
            f32.add
            f32.sub
            return
          end
          local.get 0
          f32.const 0x1.777a5cp-24 (;=8.74228e-08;)
          f32.add
          f32.const -0x1.921fb6p+1 (;=-3.14159;)
          f32.add
          return
        end
        local.get 3
        i32.const 2139095040
        i32.eq
        br_if 1 (;@1;)
        local.get 4
        i32.const 2
        i32.shl
        f32.load offset=893760
        local.set 0
      end
      local.get 0
      return
    end
    local.get 4
    i32.const 2
    i32.shl
    f32.load offset=893744)
  ;; Function 1403
  ;; Public source: scalbn | match: close
  (func $fn_1403 (type 125) (param f64 i32) (result f64)
    block  ;; label = @1
      local.get 1
      i32.const 1024
      i32.ge_s
      if  ;; label = @2
        local.get 0
        f64.const 0x1p+1023 (;=8.98847e+307;)
        f64.mul
        local.set 0
        local.get 1
        i32.const 2047
        i32.lt_u
        if  ;; label = @3
          local.get 1
          i32.const 1023
          i32.sub
          local.set 1
          br 2 (;@1;)
        end
        local.get 0
        f64.const 0x1p+1023 (;=8.98847e+307;)
        f64.mul
        local.set 0
        i32.const 3069
        local.get 1
        local.get 1
        i32.const 3069
        i32.ge_u
        select
        i32.const 2046
        i32.sub
        local.set 1
        br 1 (;@1;)
      end
      local.get 1
      i32.const -1023
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      f64.const 0x1p-969 (;=2.00417e-292;)
      f64.mul
      local.set 0
      local.get 1
      i32.const -1992
      i32.gt_u
      if  ;; label = @2
        local.get 1
        i32.const 969
        i32.add
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      f64.const 0x1p-969 (;=2.00417e-292;)
      f64.mul
      local.set 0
      i32.const -2960
      local.get 1
      local.get 1
      i32.const -2960
      i32.le_u
      select
      i32.const 1938
      i32.add
      local.set 1
    end
    local.get 0
    local.get 1
    i32.const 1023
    i32.add
    i64.extend_i32_u
    i64.const 52
    i64.shl
    f64.reinterpret_i64
    f64.mul)
  ;; Function 1404
  ;; Public source: __memset | match: exact
  (func $fn_1404 (type 4) (param i32 i32 i32)
    (local i32 i32 i64)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store8
      local.get 0
      local.get 2
      i32.add
      local.tee 3
      i32.const 1
      i32.sub
      local.get 1
      i32.store8
      local.get 2
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store8 offset=2
      local.get 0
      local.get 1
      i32.store8 offset=1
      local.get 3
      i32.const 3
      i32.sub
      local.get 1
      i32.store8
      local.get 3
      i32.const 2
      i32.sub
      local.get 1
      i32.store8
      local.get 2
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store8 offset=3
      local.get 3
      i32.const 4
      i32.sub
      local.get 1
      i32.store8
      local.get 2
      i32.const 9
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      local.get 0
      i32.sub
      i32.const 3
      i32.and
      local.tee 4
      i32.add
      local.tee 3
      local.get 1
      i32.const 255
      i32.and
      i32.const 16843009
      i32.mul
      local.tee 0
      i32.store
      local.get 3
      local.get 2
      local.get 4
      i32.sub
      i32.const -4
      i32.and
      local.tee 2
      i32.add
      local.tee 1
      i32.const 4
      i32.sub
      local.get 0
      i32.store
      local.get 2
      i32.const 9
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.store offset=8
      local.get 3
      local.get 0
      i32.store offset=4
      local.get 1
      i32.const 8
      i32.sub
      local.get 0
      i32.store
      local.get 1
      i32.const 12
      i32.sub
      local.get 0
      i32.store
      local.get 2
      i32.const 25
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.store offset=24
      local.get 3
      local.get 0
      i32.store offset=20
      local.get 3
      local.get 0
      i32.store offset=16
      local.get 3
      local.get 0
      i32.store offset=12
      local.get 1
      i32.const 16
      i32.sub
      local.get 0
      i32.store
      local.get 1
      i32.const 20
      i32.sub
      local.get 0
      i32.store
      local.get 1
      i32.const 24
      i32.sub
      local.get 0
      i32.store
      local.get 1
      i32.const 28
      i32.sub
      local.get 0
      i32.store
      local.get 2
      local.get 3
      i32.const 4
      i32.and
      i32.const 24
      i32.or
      local.tee 1
      i32.sub
      local.tee 2
      i32.const 32
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i64.extend_i32_u
      i64.const 4294967297
      i64.mul
      local.set 5
      local.get 1
      local.get 3
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 1
        local.get 5
        i64.store offset=24
        local.get 1
        local.get 5
        i64.store offset=16
        local.get 1
        local.get 5
        i64.store offset=8
        local.get 1
        local.get 5
        i64.store
        local.get 1
        i32.const 32
        i32.add
        local.set 1
        local.get 2
        i32.const 32
        i32.sub
        local.tee 2
        i32.const 31
        i32.gt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1405
  ;; Public source: GrGLGpu::didDrawTo(GrRenderTarget*) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: likely
  (func $fn_1405 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=804
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      if (result i32)  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
      else
        i32.const 0
      end
      i32.const 0
      call $fn_1618
    end)
  ;; Function 1406
  ;; Public source: SkSL::GLSLCodeGenerator::writeModifiers(SkSL::Layout const&, SkSL::ModifierFlags, bool) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: exact
  (func $fn_1406 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 4
    i32.add
    local.tee 4
    local.get 1
    call $fn_1532
    local.get 5
    i32.load offset=8
    local.get 5
    i32.load8_s offset=15
    local.tee 1
    local.get 1
    i32.const 0
    i32.lt_s
    local.tee 6
    select
    local.tee 7
    if (result i32)  ;; label = @1
      local.get 5
      i32.load offset=4
      local.get 4
      local.get 6
      select
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 6
          i32.const 115965
          local.get 6
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      local.get 4
      local.get 7
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
      local.get 5
      i32.load8_u offset=15
    else
      local.get 1
    end
    i32.extend8_s
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 5
      i32.load offset=12
      drop
      local.get 5
      i32.load offset=4
      call $free
    end
    local.get 2
    i32.const 1
    i32.and
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.const 115965
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      i32.const 114214
      i32.const 5
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 2
    i32.const 2
    i32.and
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.const 115965
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      i32.const 114607
      i32.const 14
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 2
    i32.const 4
    i32.and
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.const 115965
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      i32.const 114161
      i32.const 6
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 2
    i32.const 8
    i32.and
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.const 115965
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      i32.const 114501
      i32.const 8
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 2
    i32.const 32
    i32.and
    local.set 1
    block  ;; label = @1
      local.get 2
      i32.const 16
      i32.and
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=152
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=166
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=148
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 0
              i32.load offset=32
              local.tee 3
              i32.const 115965
              local.get 3
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 0
              i32.load offset=148
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=32
          local.tee 1
          i32.const 114154
          i32.const 6
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 0
          i32.const 0
          i32.store8 offset=152
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=28
          i32.load offset=4
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          i32.const 10
          i32.const 8
          local.get 0
          i32.load offset=4
          i32.load offset=4
          i32.load8_u offset=1
          local.tee 1
          i32.const 1
          i32.eq
          local.get 1
          i32.const 4
          i32.eq
          i32.or
          local.tee 1
          select
          local.set 3
          i32.const 114622
          i32.const 114598
          local.get 1
          select
          local.set 4
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=152
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=166
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=148
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 0
              i32.load offset=32
              local.tee 6
              i32.const 115965
              local.get 6
              i32.load
              i32.load offset=8
              call_indirect (type 2)
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 0
              i32.load offset=148
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=32
          local.tee 1
          local.get 4
          local.get 3
          local.get 1
          i32.load
          i32.load offset=12
          call_indirect (type 4)
          local.get 0
          i32.const 0
          i32.store8 offset=152
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 3
            i32.const 115965
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.const 114497
        i32.const 3
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        br 1 (;@1;)
      end
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=28
        i32.load offset=4
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=166
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=148
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 3
            i32.const 115965
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.const 114598
        i32.const 8
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 3
          i32.const 115965
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      i32.const 114156
      i32.const 4
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 2
    i32.const 512
    i32.and
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 3
          i32.const 115965
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      i32.const 114109
      i32.const 9
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 2
    i32.const 1024
    i32.and
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 3
          i32.const 115965
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      i32.const 114098
      i32.const 10
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 2
    i32.const 2048
    i32.and
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 2
          i32.const 115965
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      i32.const 114269
      i32.const 7
      local.get 1
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1407
  ;; Public source: SkSL::GLSLCodeGenerator::write(std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: exact
  (func $fn_1407 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.tee 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=166
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=148
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 4
          i32.const 115965
          local.get 4
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 2
      local.get 1
      i32.load
      local.get 3
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 4)
      local.get 0
      i32.const 0
      i32.store8 offset=152
    end)
  ;; Function 1408
  (func $fn_1408 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.const 16
    i32.add
    local.set 10
    local.get 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.load offset=128
      i32.eqz
      if  ;; label = @2
        local.get 6
        local.get 1
        i64.load offset=120
        local.tee 12
        i64.store offset=64
        local.get 1
        i32.load8_u offset=171
        local.set 5
        local.get 1
        i32.load offset=108
        local.set 7
        local.get 1
        i32.load offset=176
        local.set 8
        local.get 6
        local.get 1
        i32.load offset=180
        local.get 1
        i32.load8_s offset=187
        local.tee 0
        local.get 0
        i32.const 0
        i32.lt_s
        local.tee 0
        select
        i32.store offset=60
        local.get 6
        local.get 8
        local.get 1
        i32.const 176
        i32.add
        local.get 0
        select
        i32.store offset=56
        local.get 6
        local.get 12
        i64.store offset=16
        local.get 6
        local.get 6
        i64.load offset=56 align=4
        i64.store offset=8
        local.get 6
        i32.const 76
        i32.add
        local.get 2
        local.get 6
        i32.const 16
        i32.add
        local.get 10
        local.get 7
        local.get 4
        local.get 3
        local.get 5
        local.get 6
        i32.const 8
        i32.add
        call $fn_3857
        local.get 6
        i32.load offset=76
        local.set 1
        local.get 6
        i32.const 0
        i32.store offset=76
        i32.const 0
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 1
        local.get 1
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        br 1 (;@1;)
      end
      local.get 6
      local.get 1
      i64.load offset=120
      local.tee 12
      i64.store offset=48
      local.get 1
      i32.load8_u offset=171
      local.set 7
      local.get 1
      i32.load8_u offset=132
      local.set 8
      local.get 1
      i32.load offset=108
      local.set 0
      local.get 1
      i32.load offset=176
      local.set 11
      local.get 6
      local.get 1
      i32.load offset=180
      local.get 1
      i32.load8_s offset=187
      local.tee 9
      local.get 9
      i32.const 0
      i32.lt_s
      local.tee 9
      select
      i32.store offset=44
      local.get 6
      local.get 11
      local.get 1
      i32.const 176
      i32.add
      local.get 9
      select
      i32.store offset=40
      local.get 6
      local.get 12
      i64.store offset=32
      local.get 6
      local.get 6
      i64.load offset=40 align=4
      i64.store offset=24
      local.get 6
      i32.const 76
      i32.add
      local.get 2
      local.get 6
      i32.const 32
      i32.add
      local.get 10
      local.get 0
      local.get 4
      local.get 3
      local.get 5
      local.get 8
      local.get 7
      local.get 6
      i32.const 24
      i32.add
      call $fn_3856
      local.get 6
      i32.load offset=76
      local.set 1
      local.get 6
      i32.const 0
      i32.store offset=76
      i32.const 0
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 1
      local.get 1
      i32.load
      i32.const 12
      i32.sub
      i32.load
      i32.add
    end
    i32.store
    local.get 6
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 1409
  ;; Public source: GrFragmentProcessors::Make(skgpu::ganesh::SurfaceDrawContext*, SkColorFilter const*, std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, GrColorInfo const&, SkSurfaceProps const&) | src/gpu/ganesh/GrFragmentProcessors.cpp | match: likely
  (func $fn_1409 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 v128)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                local.get 2
                                i32.load
                                i32.load offset=36
                                call_indirect (type 1)
                                br_table 9 (;@5;) 0 (;@14;) 1 (;@13;) 2 (;@12;) 3 (;@11;) 4 (;@10;) 5 (;@9;) 6 (;@8;) 7 (;@7;) 8 (;@6;)
                              end
                              local.get 2
                              i32.load offset=24
                              i32.const 2
                              i32.eq
                              if  ;; label = @14
                                local.get 0
                                local.get 3
                                i32.store offset=4
                                local.get 0
                                i32.const 1
                                i32.store8
                                br 10 (;@4;)
                              end
                              local.get 2
                              v128.load offset=8 align=4
                              local.set 10
                              call $fn_508
                              local.set 1
                              local.get 4
                              i32.load
                              local.set 4
                              local.get 6
                              local.get 10
                              v128.store offset=224
                              local.get 6
                              i32.const 88
                              i32.add
                              local.get 1
                              i32.const 3
                              local.get 4
                              i32.const 2
                              call $fn_428
                              local.get 6
                              i32.const 224
                              i32.add
                              call $fn_629
                              local.get 6
                              local.get 6
                              v128.load offset=224
                              v128.store align=8
                              local.get 0
                              local.get 6
                              call $fn_1613
                              local.get 3
                              local.get 2
                              i32.load offset=24
                              i32.const 1
                              call $fn_766
                              local.tee 1
                              i32.store offset=4
                              local.get 0
                              local.get 1
                              i32.const 0
                              i32.ne
                              i32.store8
                              br 9 (;@4;)
                            end
                            local.get 2
                            i32.load offset=8
                            local.tee 1
                            if  ;; label = @13
                              local.get 1
                              i32.const 1
                              i32.atomic.rmw.add
                              drop
                            end
                            block  ;; label = @13
                              local.get 2
                              i32.load offset=12
                              local.tee 2
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                local.get 3
                                local.get 1
                                i32.const 2
                                i32.const 0
                                i32.const 2
                                call $fn_1275
                                i32.store offset=4
                                local.get 0
                                i32.const 1
                                i32.store8
                                br 1 (;@13;)
                              end
                              local.get 2
                              i32.const 1
                              i32.atomic.rmw.add
                              drop
                              local.get 0
                              local.get 3
                              local.get 1
                              i32.const 2
                              local.get 2
                              i32.const 2
                              call $fn_1275
                              i32.store offset=4
                              local.get 0
                              i32.const 1
                              i32.store8
                              local.get 2
                              i32.const -1
                              i32.atomic.rmw.add
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 2
                              call $free
                            end
                            local.get 1
                            i32.eqz
                            br_if 8 (;@4;)
                            local.get 1
                            i32.const -1
                            i32.atomic.rmw.add
                            i32.const 1
                            i32.ne
                            br_if 8 (;@4;)
                            local.get 1
                            call $free
                            br 8 (;@4;)
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 3
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                i32.load offset=12
                                local.tee 8
                                br_if 1 (;@13;)
                                local.get 6
                                i32.const 0
                                i32.store offset=92
                                local.get 6
                                i32.const 0
                                i32.store8 offset=88
                                br 2 (;@12;)
                              end
                              local.get 3
                              local.get 3
                              i32.load
                              i32.load offset=12
                              call_indirect (type 1)
                              local.set 7
                              local.get 2
                              i32.load offset=12
                              local.tee 8
                              br_if 0 (;@13;)
                              local.get 6
                              i32.const 0
                              i32.store offset=92
                              local.get 6
                              i32.const 0
                              i32.store8 offset=88
                              local.get 3
                              local.get 3
                              i32.load
                              i32.load offset=4
                              call_indirect (type 0)
                              br 1 (;@12;)
                            end
                            local.get 8
                            i32.const 1
                            i32.atomic.rmw.add offset=4
                            drop
                            local.get 6
                            i32.const 88
                            i32.add
                            local.get 1
                            local.get 8
                            local.get 3
                            local.get 4
                            local.get 5
                            call $fn_1409
                            local.get 8
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 8
                            local.get 8
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          block  ;; label = @12
                            local.get 6
                            i32.load8_u offset=88
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              local.get 7
                              i32.store offset=4
                              i32.const 0
                              local.set 7
                              local.get 0
                              i32.const 0
                              i32.store8
                              br 1 (;@12;)
                            end
                            block  ;; label = @13
                              local.get 2
                              i32.load offset=8
                              local.tee 2
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                i32.load offset=92
                                local.set 2
                                local.get 6
                                i32.const 0
                                i32.store offset=92
                                local.get 6
                                i32.const 224
                                i32.add
                                local.get 1
                                i32.const 0
                                local.get 2
                                local.get 4
                                local.get 5
                                call $fn_1409
                                br 1 (;@13;)
                              end
                              local.get 2
                              i32.const 1
                              i32.atomic.rmw.add offset=4
                              drop
                              local.get 6
                              i32.load offset=92
                              local.set 3
                              local.get 6
                              i32.const 0
                              i32.store offset=92
                              local.get 6
                              i32.const 224
                              i32.add
                              local.get 1
                              local.get 2
                              local.get 3
                              local.get 4
                              local.get 5
                              call $fn_1409
                              local.get 2
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 2
                              local.get 2
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            local.get 6
                            i32.load8_u offset=224
                            i32.const 1
                            i32.eq
                            if  ;; label = @13
                              local.get 0
                              local.get 6
                              i32.load offset=228
                              i32.store offset=4
                              local.get 0
                              i32.const 1
                              i32.store8
                              br 1 (;@12;)
                            end
                            local.get 0
                            local.get 7
                            i32.store offset=4
                            i32.const 0
                            local.set 7
                            local.get 0
                            i32.const 0
                            i32.store8
                            local.get 6
                            i32.load offset=228
                            local.tee 0
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 0
                            i32.load
                            i32.load offset=4
                            call_indirect (type 0)
                          end
                          local.get 6
                          i32.load offset=92
                          local.tee 0
                          if  ;; label = @12
                            local.get 0
                            local.get 0
                            i32.load
                            i32.load offset=4
                            call_indirect (type 0)
                          end
                          local.get 7
                          i32.eqz
                          br_if 7 (;@4;)
                          local.get 7
                          local.get 7
                          i32.load
                          i32.load offset=4
                          call_indirect (type 0)
                          br 7 (;@4;)
                        end
                        block  ;; label = @11
                          i32.const 1870472
                          i32.atomic.load8_u
                          i32.const 1
                          i32.and
                          br_if 0 (;@11;)
                          i32.const 1870472
                          call $fn_215
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 0
                          i32.store8 offset=226
                          local.get 6
                          i32.const 0
                          i32.store8 offset=235
                          local.get 6
                          i32.const 0
                          i32.store16 offset=224
                          local.get 6
                          i32.const 0
                          i32.store8 offset=103
                          local.get 6
                          i64.const 0
                          i64.store offset=227 align=1
                          local.get 6
                          local.get 6
                          i32.load offset=231 align=1
                          i32.store offset=96 align=1
                          local.get 6
                          i32.const 0
                          i32.store16 offset=101 align=1
                          local.get 6
                          i32.const 0
                          i32.store8 offset=88
                          local.get 6
                          local.get 6
                          i64.load offset=224 align=2
                          i64.store offset=89 align=1
                          local.get 6
                          i64.const 0
                          i64.store offset=104
                          local.get 6
                          i32.const 1
                          i32.store8 offset=100
                          local.get 6
                          i32.const 260
                          i32.add
                          local.get 6
                          i32.const 284
                          i32.add
                          i32.const 13575
                          call $fn_236
                          local.tee 1
                          local.get 6
                          i32.const 88
                          i32.add
                          call $fn_720
                          local.get 1
                          call $fn_209
                          drop
                          local.get 6
                          i32.load offset=260
                          local.tee 2
                          i32.eqz
                          br_if 8 (;@3;)
                          local.get 6
                          i32.const 0
                          i32.store offset=260
                          local.get 6
                          i32.const 264
                          i32.add
                          call $fn_209
                          drop
                          block  ;; label = @12
                            local.get 6
                            i32.load offset=260
                            local.tee 1
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 1
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          i32.const 1870468
                          local.get 2
                          i32.store
                          i32.const 1870472
                          i32.const 257
                          i32.store16 align=1
                        end
                        i32.const 1870468
                        i32.load
                        local.tee 1
                        call $fn_361
                        local.get 1
                        i32.load offset=40
                        local.get 1
                        i32.load offset=36
                        i32.sub
                        i32.const 24
                        i32.div_s
                        i32.add
                        call $fn_432
                        local.get 1
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                        local.get 6
                        local.get 1
                        i32.store offset=88
                        local.get 6
                        i32.const 88
                        i32.add
                        i32.const 45473
                        i32.const 0
                        call $fn_447
                        local.set 2
                        block  ;; label = @11
                          local.get 6
                          i32.load offset=88
                          local.tee 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          local.get 1
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 3
                        if  ;; label = @11
                          local.get 2
                          local.get 3
                          call $fn_1164
                        end
                        local.get 0
                        local.get 2
                        i32.store offset=4
                        local.get 0
                        i32.const 1
                        i32.store8
                        br 6 (;@4;)
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.load8_u offset=89
                            br_table 1 (;@11;) 0 (;@12;) 6 (;@6;)
                          end
                          block  ;; label = @12
                            i32.const 1870480
                            i32.atomic.load8_u
                            i32.const 1
                            i32.and
                            br_if 0 (;@12;)
                            i32.const 1870480
                            call $fn_215
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 6
                            i32.const 0
                            i32.store8 offset=226
                            local.get 6
                            i32.const 0
                            i32.store8 offset=235
                            local.get 6
                            i32.const 0
                            i32.store16 offset=224
                            local.get 6
                            i32.const 0
                            i32.store8 offset=103
                            local.get 6
                            i64.const 0
                            i64.store offset=227 align=1
                            local.get 6
                            local.get 6
                            i32.load offset=231 align=1
                            i32.store offset=96 align=1
                            local.get 6
                            i32.const 0
                            i32.store16 offset=101 align=1
                            local.get 6
                            i32.const 0
                            i32.store8 offset=88
                            local.get 6
                            local.get 6
                            i64.load offset=224 align=2
                            i64.store offset=89 align=1
                            local.get 6
                            i64.const 0
                            i64.store offset=104
                            local.get 6
                            i32.const 1
                            i32.store8 offset=100
                            local.get 6
                            i32.const 260
                            i32.add
                            local.get 6
                            i32.const 284
                            i32.add
                            i32.const 16446
                            call $fn_236
                            local.tee 1
                            local.get 6
                            i32.const 88
                            i32.add
                            call $fn_720
                            local.get 1
                            call $fn_209
                            drop
                            local.get 6
                            i32.load offset=260
                            local.tee 4
                            i32.eqz
                            br_if 10 (;@2;)
                            local.get 6
                            i32.const 0
                            i32.store offset=260
                            local.get 6
                            i32.const 264
                            i32.add
                            call $fn_209
                            drop
                            block  ;; label = @13
                              local.get 6
                              i32.load offset=260
                              local.tee 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 1
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            i32.const 1870476
                            local.get 4
                            i32.store
                            i32.const 1870480
                            i32.const 257
                            i32.store16 align=1
                          end
                          i32.const 1870476
                          i32.load
                          local.tee 1
                          call $fn_361
                          local.get 1
                          i32.load offset=40
                          local.get 1
                          i32.load offset=36
                          i32.sub
                          i32.const 24
                          i32.div_s
                          i32.add
                          call $fn_432
                          local.get 1
                          i32.const 1
                          i32.atomic.rmw.add offset=4
                          drop
                          local.get 6
                          local.get 1
                          i32.store offset=88
                          local.get 6
                          i32.const 88
                          i32.add
                          i32.const 50770
                          i32.const 2
                          call $fn_447
                          local.set 4
                          block  ;; label = @12
                            local.get 6
                            i32.load offset=88
                            local.tee 1
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 1
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          local.get 3
                          if  ;; label = @12
                            local.get 4
                            local.get 3
                            call $fn_1164
                          end
                          local.get 4
                          local.get 2
                          i32.const 8
                          i32.add
                          i32.const 0
                          i32.const 0
                          i32.const 0
                          call $fn_1857
                          local.set 3
                          block  ;; label = @12
                            i32.const 1870488
                            i32.atomic.load8_u
                            i32.const 1
                            i32.and
                            br_if 0 (;@12;)
                            i32.const 1870488
                            call $fn_215
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 6
                            i32.const 0
                            i32.store8 offset=226
                            local.get 6
                            i32.const 0
                            i32.store8 offset=235
                            local.get 6
                            i32.const 0
                            i32.store16 offset=224
                            local.get 6
                            i32.const 0
                            i32.store8 offset=103
                            local.get 6
                            i64.const 0
                            i64.store offset=227 align=1
                            local.get 6
                            local.get 6
                            i32.load offset=231 align=1
                            i32.store offset=96 align=1
                            local.get 6
                            i32.const 0
                            i32.store16 offset=101 align=1
                            local.get 6
                            i32.const 0
                            i32.store8 offset=88
                            local.get 6
                            local.get 6
                            i64.load offset=224 align=2
                            i64.store offset=89 align=1
                            local.get 6
                            i64.const 0
                            i64.store offset=104
                            local.get 6
                            i32.const 1
                            i32.store8 offset=100
                            local.get 6
                            i32.const 260
                            i32.add
                            local.get 6
                            i32.const 284
                            i32.add
                            i32.const 16512
                            call $fn_236
                            local.tee 1
                            local.get 6
                            i32.const 88
                            i32.add
                            call $fn_720
                            local.get 1
                            call $fn_209
                            drop
                            local.get 6
                            i32.load offset=260
                            local.tee 2
                            i32.eqz
                            br_if 11 (;@1;)
                            local.get 6
                            i32.const 0
                            i32.store offset=260
                            local.get 6
                            i32.const 264
                            i32.add
                            call $fn_209
                            drop
                            block  ;; label = @13
                              local.get 6
                              i32.load offset=260
                              local.tee 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 1
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 1
                              i32.load
                              i32.load offset=8
                              call_indirect (type 0)
                            end
                            i32.const 1870484
                            local.get 2
                            i32.store
                            i32.const 1870488
                            i32.const 257
                            i32.store16 align=1
                          end
                          i32.const 1870484
                          i32.load
                          local.tee 1
                          call $fn_361
                          local.get 1
                          i32.load offset=40
                          local.get 1
                          i32.load offset=36
                          i32.sub
                          i32.const 24
                          i32.div_s
                          i32.add
                          call $fn_432
                          local.get 1
                          i32.const 1
                          i32.atomic.rmw.add offset=4
                          drop
                          local.get 6
                          local.get 1
                          i32.store offset=88
                          local.get 6
                          i32.const 88
                          i32.add
                          i32.const 69266
                          i32.const 2
                          call $fn_447
                          local.set 2
                          block  ;; label = @12
                            local.get 6
                            i32.load offset=88
                            local.tee 1
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 1
                            local.get 1
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          local.get 3
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 2
                          local.get 3
                          call $fn_1164
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get 2
                        i32.const 8
                        i32.add
                        i32.const 1
                        local.get 2
                        i32.load8_u offset=90
                        i32.const 1
                        call $fn_1857
                        local.set 2
                      end
                      local.get 0
                      local.get 2
                      i32.store offset=4
                      local.get 0
                      i32.const 1
                      i32.store8
                      br 5 (;@4;)
                    end
                    local.get 2
                    i32.load offset=8
                    local.tee 7
                    if  ;; label = @9
                      local.get 7
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 7
                    i32.load offset=40
                    local.set 8
                    local.get 6
                    local.get 7
                    i32.load offset=36
                    local.tee 9
                    i32.store offset=224
                    local.get 6
                    local.get 8
                    local.get 9
                    i32.sub
                    i32.const 24
                    i32.div_s
                    i32.store offset=228
                    local.get 2
                    i32.load offset=12
                    local.tee 8
                    if  ;; label = @9
                      local.get 8
                      i32.const 1
                      i32.atomic.rmw.add
                      drop
                    end
                    local.get 6
                    local.get 8
                    i32.store offset=280
                    local.get 4
                    i32.load
                    local.set 8
                    local.get 6
                    local.get 6
                    i64.load offset=224 align=4
                    i64.store offset=80
                    local.get 6
                    i32.const 284
                    i32.add
                    local.get 6
                    i32.const 80
                    i32.add
                    local.get 6
                    i32.const 280
                    i32.add
                    local.get 8
                    call $fn_2528
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=280
                      local.tee 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 8
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 8
                      i32.load offset=4
                      local.tee 9
                      if  ;; label = @10
                        local.get 8
                        i32.load offset=12
                        local.get 8
                        i32.load offset=8
                        local.get 9
                        call_indirect (type 2)
                      end
                      local.get 8
                      call $free
                    end
                    local.get 7
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 7
                      local.get 7
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 6
                    i32.const 1
                    i32.store offset=100
                    local.get 6
                    local.get 5
                    i32.store offset=96
                    local.get 6
                    local.get 4
                    i32.store offset=92
                    local.get 6
                    local.get 1
                    i32.store offset=88
                    local.get 2
                    i32.load offset=8
                    local.tee 1
                    if  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                    end
                    local.get 6
                    local.get 1
                    i32.store offset=276
                    local.get 6
                    i32.load offset=284
                    local.set 1
                    local.get 6
                    i32.const 0
                    i32.store offset=284
                    local.get 6
                    local.get 1
                    i32.store offset=272
                    local.get 2
                    i32.load offset=20
                    local.set 1
                    local.get 6
                    local.get 2
                    i32.load offset=16
                    local.tee 2
                    i32.store offset=260
                    local.get 6
                    local.get 1
                    local.get 2
                    i32.sub
                    i32.const 2
                    i32.shr_s
                    i32.store offset=264
                    local.get 6
                    local.get 6
                    i64.load offset=260 align=4
                    i64.store offset=72
                    local.get 0
                    local.get 6
                    i32.const 276
                    i32.add
                    i32.const 39945
                    local.get 6
                    i32.const 272
                    i32.add
                    local.get 3
                    i32.const 0
                    local.get 6
                    i32.const 72
                    i32.add
                    local.get 6
                    i32.const 88
                    i32.add
                    call $fn_3723
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=272
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=4
                      local.tee 1
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=12
                        local.get 0
                        i32.load offset=8
                        local.get 1
                        call_indirect (type 2)
                      end
                      local.get 0
                      call $free
                    end
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=276
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    local.get 6
                    i32.load offset=284
                    local.tee 0
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 4 (;@4;)
                    local.get 0
                    i32.load offset=4
                    local.tee 1
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=12
                      local.get 0
                      i32.load offset=8
                      local.get 1
                      call_indirect (type 2)
                    end
                    local.get 0
                    call $free
                    br 4 (;@4;)
                  end
                  local.get 1
                  i32.load offset=4
                  local.set 1
                  local.get 6
                  i32.const 88
                  i32.add
                  local.get 6
                  i32.const 224
                  i32.add
                  local.get 2
                  i32.load offset=8
                  i32.const 8
                  i32.add
                  call $fn_320
                  local.tee 8
                  call $fn_320
                  local.tee 5
                  i32.const 0
                  i32.store offset=32
                  i32.const 0
                  local.set 4
                  global.get 0
                  i32.const -64
                  i32.add
                  local.tee 2
                  global.set 0
                  local.get 2
                  i32.const 20
                  i32.store offset=36
                  local.get 2
                  i32.const 31633
                  i32.store offset=32
                  local.get 2
                  local.get 2
                  i64.load offset=32 align=4
                  i64.store offset=8
                  local.get 2
                  i32.const 40
                  i32.add
                  local.get 1
                  local.get 5
                  i32.const 0
                  call $fn_1591
                  local.get 2
                  local.get 2
                  i32.load16_u offset=48
                  i32.store16 offset=60
                  local.get 2
                  local.get 2
                  i32.load offset=44
                  i32.store offset=56
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=40
                    local.tee 7
                    if  ;; label = @9
                      i32.const 44
                      call $fn_357
                      local.set 1
                      local.get 2
                      local.get 2
                      i32.load16_u offset=60
                      i32.store16 offset=28
                      local.get 2
                      local.get 7
                      i32.store offset=20
                      local.get 2
                      local.get 2
                      i32.load offset=56
                      i32.store offset=24
                      global.get 0
                      i32.const 48
                      i32.sub
                      local.tee 4
                      global.set 0
                      local.get 1
                      i32.const 9
                      i32.store offset=4
                      local.get 1
                      i64.const 0
                      i64.store offset=28 align=4
                      local.get 1
                      i64.const 17179869184
                      i64.store offset=20 align=4
                      local.get 1
                      local.get 1
                      i32.const 8
                      i32.add
                      i32.store offset=16
                      local.get 1
                      i64.const 0
                      i64.store offset=33 align=1
                      local.get 1
                      i32.const 1848196
                      i32.store
                      local.get 2
                      i32.load offset=20
                      local.set 7
                      local.get 2
                      i32.const 0
                      i32.store offset=20
                      local.get 4
                      local.get 7
                      i32.store offset=36
                      local.get 4
                      local.get 2
                      i32.load16_u offset=28
                      i32.store16 offset=44
                      local.get 4
                      local.get 2
                      i32.load offset=24
                      i32.store offset=40
                      local.get 4
                      i32.const 36
                      i32.add
                      i32.const 0
                      i32.const 908636
                      i32.const 0
                      call $fn_535
                      local.set 7
                      local.get 4
                      i32.const 0
                      i32.store8 offset=32
                      local.get 4
                      i32.const 4
                      i32.store offset=28
                      local.get 4
                      local.get 4
                      i64.load offset=28 align=4
                      i64.store offset=8
                      local.get 1
                      local.get 7
                      local.get 4
                      i32.const 8
                      i32.add
                      call $fn_465
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=36
                        local.tee 7
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 7
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 7
                        local.get 7
                        i32.load
                        i32.load offset=4
                        call_indirect (type 0)
                      end
                      local.get 4
                      i32.const 0
                      i32.store8 offset=24
                      local.get 4
                      i32.const 1
                      i32.store offset=20
                      local.get 4
                      local.get 4
                      i64.load offset=20 align=4
                      i64.store
                      local.get 1
                      local.get 3
                      local.get 4
                      call $fn_465
                      local.get 4
                      i32.const 48
                      i32.add
                      global.set 0
                      local.get 1
                      local.set 4
                      local.get 2
                      i32.load offset=20
                      local.tee 1
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 1
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 1
                      i32.load
                      i32.load offset=4
                      call_indirect (type 0)
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 3
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 2
                  i32.const -64
                  i32.sub
                  global.set 0
                  local.get 5
                  i32.load offset=32
                  local.tee 1
                  if  ;; label = @8
                    local.get 1
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                  end
                  local.get 5
                  call $fn_246
                  local.get 8
                  call $fn_246
                  local.get 0
                  local.get 4
                  i32.store offset=4
                  local.get 0
                  local.get 4
                  i32.const 0
                  i32.ne
                  i32.store8
                  br 3 (;@4;)
                end
                local.get 4
                i32.load
                local.tee 7
                if  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 6
                local.get 7
                i32.store offset=284
                block  ;; label = @7
                  local.get 6
                  i32.load offset=284
                  br_if 0 (;@7;)
                  local.get 6
                  i32.const 88
                  i32.add
                  call $fn_414
                  local.get 6
                  i32.load offset=88
                  local.set 8
                  local.get 6
                  i32.const 0
                  i32.store offset=88
                  local.get 6
                  i32.load offset=284
                  local.set 7
                  local.get 6
                  local.get 8
                  i32.store offset=284
                  local.get 7
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 7
                    call $free
                  end
                  local.get 6
                  i32.load offset=88
                  local.tee 7
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 7
                  call $free
                end
                local.get 6
                i32.const 276
                i32.add
                global.get 0
                i32.const 80
                i32.sub
                local.tee 7
                global.set 0
                block  ;; label = @7
                  local.get 2
                  i32.load8_u offset=40
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 6
                    i32.load offset=284
                    local.get 7
                    i32.const 48
                    i32.add
                    call $fn_3314
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 2
                  i32.load offset=36
                  i32.store offset=72
                  local.get 7
                  i32.const -64
                  i32.sub
                  local.get 2
                  i64.load offset=28 align=4
                  i64.store
                  local.get 7
                  local.get 2
                  v128.load offset=12 align=4
                  v128.store offset=48 align=8
                end
                block  ;; label = @7
                  local.get 2
                  i32.load8_u offset=80
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 7
                    local.get 6
                    i32.load offset=284
                    local.tee 8
                    v128.load offset=40 align=4
                    v128.store offset=8 align=4
                    local.get 7
                    local.get 8
                    i32.load offset=72
                    i32.store offset=40
                    local.get 7
                    local.get 8
                    v128.load offset=56 align=4
                    v128.store offset=24 align=4
                    br 1 (;@7;)
                  end
                  local.get 7
                  local.get 2
                  i32.load offset=76
                  i32.store offset=40
                  local.get 7
                  local.get 2
                  v128.load offset=60 align=4
                  v128.store offset=24 align=8
                  local.get 7
                  local.get 2
                  v128.load offset=44 align=4
                  v128.store offset=8 align=8
                end
                local.get 6
                i32.const 2
                local.get 2
                i32.load offset=84
                local.get 2
                i32.load8_u offset=88
                select
                i32.store offset=280
                local.get 7
                i32.const 48
                i32.add
                local.get 7
                i32.const 8
                i32.add
                call $fn_509
                local.get 7
                i32.const 80
                i32.add
                global.set 0
                local.get 4
                i32.load offset=12
                local.set 8
                local.get 4
                i32.load offset=8
                local.set 9
                local.get 6
                i32.load offset=284
                local.tee 7
                if  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 6
                local.get 7
                i32.store offset=272
                local.get 6
                i32.const 88
                i32.add
                local.get 9
                local.get 8
                local.get 6
                i32.const 272
                i32.add
                call $fn_765
                local.set 7
                block  ;; label = @7
                  local.get 6
                  i32.load offset=272
                  local.tee 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 8
                  call $free
                end
                local.get 4
                i32.load offset=8
                local.set 8
                local.get 6
                i32.load offset=280
                local.set 9
                local.get 6
                i32.load offset=276
                local.tee 4
                if  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 6
                local.get 4
                i32.store offset=268
                local.get 6
                i32.const 224
                i32.add
                local.get 8
                local.get 9
                local.get 6
                i32.const 268
                i32.add
                call $fn_765
                local.set 4
                block  ;; label = @7
                  local.get 6
                  i32.load offset=268
                  local.tee 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 8
                  call $free
                end
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    local.get 2
                    i32.load offset=8
                    local.tee 2
                    if  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.atomic.rmw.add offset=4
                      drop
                      local.get 6
                      i32.const 260
                      i32.add
                      local.get 1
                      local.get 2
                      local.get 3
                      local.get 7
                      local.get 4
                      call $fn_1274
                      local.get 4
                      local.get 5
                      call $fn_1409
                      local.get 2
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 2 (;@7;)
                      i32.const 8
                      br 1 (;@8;)
                    end
                    local.get 3
                    local.get 7
                    local.get 4
                    call $fn_1274
                    local.set 2
                    local.get 6
                    i32.const 0
                    i32.store offset=264
                    local.get 6
                    i32.const 0
                    i32.store8 offset=260
                    local.get 2
                    i32.eqz
                    br_if 1 (;@7;)
                    i32.const 4
                  end
                  local.set 1
                  local.get 2
                  local.get 2
                  i32.load
                  local.get 1
                  i32.add
                  i32.load
                  call_indirect (type 0)
                end
                i32.const 1
                local.set 3
                local.get 6
                i32.load offset=264
                local.set 2
                block  ;; label = @7
                  local.get 6
                  i32.load8_u offset=260
                  i32.const 1
                  i32.ne
                  if  ;; label = @8
                    i32.const 0
                    local.set 3
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 4
                  local.get 7
                  call $fn_1274
                  local.set 2
                end
                local.get 0
                local.get 2
                i32.store offset=4
                local.get 0
                local.get 3
                i32.store8
                local.get 4
                call $fn_251
                local.get 7
                call $fn_251
                block  ;; label = @7
                  local.get 6
                  i32.load offset=276
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  call $free
                end
                local.get 6
                i32.load offset=284
                local.tee 0
                i32.eqz
                br_if 2 (;@4;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 2 (;@4;)
                local.get 0
                call $free
                br 2 (;@4;)
              end
              unreachable
            end
            local.get 0
            i32.const 0
            i32.store offset=4
            local.get 0
            i32.const 0
            i32.store8
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 6
          i32.const 288
          i32.add
          global.set 0
          return
        end
        local.get 6
        i32.const 219
        i32.store offset=20
        local.get 6
        i32.const 56062
        i32.store offset=16
        local.get 6
        local.get 6
        i32.load offset=264
        i32.const 8
        i32.add
        i32.store offset=24
        i32.const 121689
        local.get 6
        i32.const 16
        i32.add
        call $fn_231
        unreachable
      end
      local.get 6
      i32.const 219
      i32.store offset=52
      local.get 6
      i32.const 56062
      i32.store offset=48
      local.get 6
      local.get 6
      i32.load offset=264
      i32.const 8
      i32.add
      i32.store offset=56
      i32.const 121689
      local.get 6
      i32.const 48
      i32.add
      call $fn_231
      unreachable
    end
    local.get 6
    i32.const 219
    i32.store offset=36
    local.get 6
    i32.const 56062
    i32.store offset=32
    local.get 6
    local.get 6
    i32.load offset=264
    i32.const 8
    i32.add
    i32.store offset=40
    i32.const 121689
    local.get 6
    i32.const 32
    i32.add
    call $fn_231
    unreachable)
  ;; Function 1410
  (func $fn_1410 (type 0) (param i32)
    (local i32 i32)
    i32.const 16
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 1
      local.get 0
      i32.const 16
      i32.add
      i32.ne
      if  ;; label = @2
        i32.const 20
        local.set 2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=8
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
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $fn_241
    end)
  ;; Function 1411
  ;; Public source: GrAAConvexTessellator::createInsetRing(GrAAConvexTessellator::Ring const&, GrAAConvexTessellator::Ring*, float, float, float, float, bool) | src/gpu/ganesh/geometry/GrAAConvexTessellator.cpp | match: close
  (func $fn_1411 (type 178) (param i32 i32 i32 f32 f32 f32 f32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 14
    global.set 0
    local.get 0
    i32.const 0
    i32.store offset=176
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 11
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 164
      i32.add
      local.set 16
      local.get 0
      i32.load offset=4
      local.set 12
      local.get 0
      i32.load offset=12
      local.set 19
      local.get 1
      i32.load offset=4
      local.set 15
      i32.const -1
      local.set 13
      f32.const 0x1.fffffep+127 (;=3.40282e+38;)
      local.set 21
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 15
              local.get 9
              local.tee 8
              i32.const 24
              i32.mul
              i32.add
              local.tee 10
              i32.load offset=16
              local.tee 17
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 17
              local.get 19
              i32.ge_s
              br_if 1 (;@4;)
              local.get 15
              local.get 8
              i32.const 1
              i32.add
              local.tee 9
              i32.const 0
              local.get 9
              local.get 11
              i32.ne
              select
              i32.const 24
              i32.mul
              i32.add
              local.tee 18
              i32.load offset=16
              local.tee 20
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 19
              local.get 20
              i32.le_s
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 10
                f32.load offset=8
                local.tee 24
                local.get 18
                f32.load offset=12
                local.tee 22
                f32.mul
                local.get 10
                f32.load offset=12
                local.tee 25
                local.get 18
                f32.load offset=8
                local.tee 26
                f32.mul
                f32.sub
                local.tee 27
                f32.abs
                f32.const 0x1p-12 (;=0.000244141;)
                f32.le
                br_if 0 (;@6;)
                local.get 22
                local.get 12
                local.get 20
                i32.const 3
                i32.shl
                i32.add
                local.tee 18
                f32.load
                local.get 12
                local.get 17
                i32.const 3
                i32.shl
                i32.add
                local.tee 17
                f32.load
                f32.sub
                f32.mul
                local.get 26
                local.get 18
                f32.load offset=4
                local.get 17
                f32.load offset=4
                f32.sub
                f32.mul
                f32.sub
                local.get 27
                f32.div
                local.tee 22
                f32.const 0x0p+0 (;=0;)
                f32.le
                br_if 0 (;@6;)
                local.get 22
                local.get 22
                f32.sub
                local.tee 26
                local.get 26
                f32.ne
                br_if 0 (;@6;)
                local.get 24
                local.get 10
                f32.load
                f32.mul
                local.get 25
                local.get 10
                f32.load offset=4
                f32.mul
                f32.add
                local.get 22
                f32.neg
                f32.mul
                local.tee 24
                local.get 21
                local.get 21
                local.get 24
                f32.gt
                local.tee 10
                select
                local.set 21
                local.get 22
                local.get 23
                local.get 10
                select
                local.set 23
                local.get 8
                local.get 13
                local.get 10
                select
                local.set 13
              end
              local.get 9
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 13
            i32.const -1
            i32.eq
            if  ;; label = @5
              i32.const 0
              local.set 8
              br 4 (;@1;)
            end
            local.get 11
            local.get 13
            i32.le_u
            br_if 0 (;@4;)
            local.get 14
            local.get 13
            i32.const 24
            i32.mul
            local.tee 10
            local.tee 8
            local.get 1
            i32.load offset=4
            i32.add
            i64.load offset=8 align=4
            i64.store offset=24
            local.get 14
            i32.const 24
            i32.add
            local.tee 9
            f32.load
            local.set 22
            local.get 9
            local.get 23
            local.get 9
            f32.load offset=4
            f32.mul
            f32.store offset=4
            local.get 9
            local.get 23
            local.get 22
            f32.mul
            f32.store
            local.get 13
            local.get 1
            i32.load offset=12
            i32.ge_s
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.tee 13
            local.get 8
            i32.add
            i32.load offset=16
            local.tee 8
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 8
            local.get 0
            i32.load offset=12
            local.tee 11
            i32.ge_s
            br_if 0 (;@4;)
            local.get 14
            local.get 0
            i32.load offset=4
            local.tee 12
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            v128.load64_zero align=4
            local.get 14
            v128.load64_zero offset=24
            f32x4.add
            local.tee 28
            f32x4.extract_lane 1
            f32.store offset=28
            local.get 14
            local.get 28
            f32x4.extract_lane 0
            f32.store offset=24
            local.get 10
            local.get 13
            i32.add
            i32.load offset=20
            local.tee 8
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 8
            local.get 11
            i32.ge_s
            br_if 0 (;@4;)
            local.get 8
            local.get 0
            i32.load offset=76
            i32.ge_s
            br_if 0 (;@4;)
            local.get 8
            i32.const 3
            i32.shl
            local.tee 8
            local.get 0
            i32.load offset=68
            i32.add
            v128.load64_zero align=4
            local.set 29
            local.get 8
            local.get 12
            i32.add
            v128.load64_zero align=4
            local.set 30
            local.get 14
            i32.const 8
            i32.add
            local.tee 8
            i32.const 0
            i32.store offset=12
            local.get 8
            i64.const 0
            i64.store offset=4 align=4
            local.get 8
            i32.const 4
            i32.store
            local.get 8
            local.tee 13
            local.get 1
            i32.load offset=12
            call $via_make_webgl_gr_context_934
            local.get 1
            i32.load offset=12
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.load offset=4
            local.tee 8
            i32.load offset=16
            local.get 8
            i32.const 8
            i32.add
            local.get 8
            i32.load offset=20
            local.get 5
            local.get 28
            local.get 30
            f32x4.sub
            local.get 29
            f32x4.mul
            local.tee 28
            f32x4.extract_lane 0
            local.get 28
            f32x4.extract_lane 1
            f32.add
            f32.neg
            local.tee 22
            local.get 5
            local.get 22
            f32.le
            local.tee 19
            select
            local.tee 22
            local.get 9
            call $fn_3737
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.set 8
              local.get 0
              i32.load offset=184
              i32.const 2
              i32.eq
              br_if 3 (;@2;)
              local.get 1
              i32.load offset=12
              i32.const 0
              i32.le_s
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            local.get 1
            i32.load offset=12
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.tee 8
            i32.load offset=16
            local.tee 9
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 9
            local.get 0
            i32.load offset=44
            i32.ge_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=36
            local.get 9
            i32.add
            i32.load8_u
            local.set 11
            local.get 8
            i32.load offset=20
            local.set 8
            local.get 16
            call $fn_238
            local.get 14
            i64.load offset=24
            local.set 31
            local.get 0
            i32.load offset=168
            local.get 0
            i32.load offset=176
            i32.const 20
            i32.mul
            i32.add
            local.tee 10
            i32.const 8
            i32.sub
            local.get 8
            i32.store
            local.get 10
            i32.const 20
            i32.sub
            local.get 31
            i64.store align=4
            i32.const 1
            local.set 8
            local.get 10
            i32.const 4
            i32.sub
            local.get 11
            i32.const 1
            i32.xor
            i32.store8
            local.get 10
            i32.const 12
            i32.sub
            local.get 9
            i32.store
            local.get 13
            i32.load offset=12
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 13
            i32.load offset=4
            local.get 0
            i32.load offset=176
            i32.const 1
            i32.sub
            i32.store
            block  ;; label = @5
              local.get 1
              i32.load offset=12
              local.tee 9
              i32.const 2
              i32.gt_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 0
                  local.get 8
                  i32.const 24
                  i32.mul
                  local.tee 11
                  local.get 1
                  i32.load offset=4
                  i32.add
                  local.tee 9
                  i32.load offset=16
                  local.get 9
                  i32.const 8
                  i32.add
                  local.get 9
                  i32.load offset=20
                  local.get 22
                  local.get 14
                  i32.const 24
                  i32.add
                  call $fn_3737
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1
                    local.set 8
                    local.get 0
                    i32.load offset=184
                    i32.const 2
                    i32.eq
                    br_if 6 (;@2;)
                    local.get 1
                    i32.load offset=12
                    i32.const 0
                    i32.gt_s
                    br_if 5 (;@3;)
                    br 6 (;@2;)
                  end
                  local.get 0
                  i32.load offset=176
                  local.tee 9
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 1
                  i32.load offset=12
                  local.set 12
                  block  ;; label = @8
                    local.get 14
                    v128.load64_zero offset=24
                    local.get 0
                    i32.load offset=168
                    local.get 9
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 10
                    i32.const 20
                    i32.sub
                    v128.load64_zero align=4
                    f32x4.sub
                    local.tee 28
                    local.get 28
                    f32x4.mul
                    local.tee 28
                    f32x4.extract_lane 0
                    local.get 28
                    f32x4.extract_lane 1
                    f32.add
                    f32.const 0x1p-8 (;=0.00390625;)
                    f32.lt
                    i32.eqz
                    if  ;; label = @9
                      local.get 8
                      local.get 12
                      i32.ge_s
                      br_if 5 (;@4;)
                      local.get 1
                      i32.load offset=4
                      local.get 11
                      i32.add
                      local.tee 10
                      i32.load offset=16
                      local.tee 9
                      i32.const 0
                      i32.lt_s
                      br_if 5 (;@4;)
                      local.get 9
                      local.get 0
                      i32.load offset=44
                      i32.ge_s
                      br_if 5 (;@4;)
                      local.get 0
                      i32.load offset=36
                      local.get 9
                      i32.add
                      i32.load8_u
                      local.set 11
                      local.get 10
                      i32.load offset=20
                      local.set 12
                      local.get 16
                      call $fn_238
                      local.get 14
                      i64.load offset=24
                      local.set 31
                      local.get 0
                      i32.load offset=168
                      local.get 0
                      i32.load offset=176
                      i32.const 20
                      i32.mul
                      i32.add
                      local.tee 10
                      i32.const 8
                      i32.sub
                      local.get 12
                      i32.store
                      local.get 10
                      i32.const 20
                      i32.sub
                      local.get 31
                      i64.store align=4
                      local.get 10
                      i32.const 4
                      i32.sub
                      local.get 11
                      i32.const 1
                      i32.xor
                      i32.store8
                      local.get 10
                      i32.const 12
                      i32.sub
                      local.get 9
                      i32.store
                      local.get 8
                      local.get 13
                      i32.load offset=12
                      i32.ge_s
                      br_if 5 (;@4;)
                      local.get 0
                      i32.load offset=176
                      local.set 9
                      br 1 (;@8;)
                    end
                    local.get 8
                    local.get 12
                    i32.ge_s
                    br_if 4 (;@4;)
                    local.get 1
                    i32.load offset=4
                    local.get 11
                    i32.add
                    i32.load offset=20
                    local.set 11
                    local.get 10
                    i32.const 4
                    i32.sub
                    i32.const 1
                    i32.store8
                    local.get 10
                    i32.const 12
                    i32.sub
                    i32.const -1
                    i32.store
                    local.get 10
                    i32.const 8
                    i32.sub
                    local.get 11
                    i32.store
                    local.get 8
                    local.get 13
                    i32.load offset=12
                    i32.ge_s
                    br_if 4 (;@4;)
                  end
                  local.get 13
                  i32.load offset=4
                  local.get 8
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 9
                  i32.const 1
                  i32.sub
                  i32.store
                  local.get 8
                  i32.const 1
                  i32.add
                  local.tee 8
                  local.get 1
                  i32.load offset=12
                  local.tee 9
                  i32.const 1
                  i32.sub
                  local.tee 10
                  i32.lt_s
                  br_if 0 (;@7;)
                  br 2 (;@5;)
                end
                unreachable
              end
              local.get 9
              i32.const 1
              i32.sub
              local.set 10
            end
            local.get 9
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.load offset=4
            local.get 10
            i32.const 24
            i32.mul
            i32.add
            local.tee 8
            i32.load offset=16
            local.get 8
            i32.const 8
            i32.add
            local.get 8
            i32.load offset=20
            local.get 22
            local.get 14
            i32.const 24
            i32.add
            call $fn_3737
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.set 8
              local.get 0
              i32.load offset=184
              i32.const 2
              i32.eq
              br_if 3 (;@2;)
              local.get 1
              i32.load offset=12
              i32.const 0
              i32.gt_s
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 0
            i32.load offset=176
            local.tee 11
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 14
            f32.load offset=24
            local.tee 23
            local.get 0
            i32.load offset=168
            local.tee 12
            f32.load
            local.tee 24
            f32.sub
            local.tee 21
            local.get 21
            f32.mul
            local.get 14
            f32.load offset=28
            local.tee 25
            local.get 12
            f32.load offset=4
            local.tee 26
            f32.sub
            local.tee 21
            local.get 21
            f32.mul
            f32.add
            local.set 21
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 23
                  local.get 12
                  local.get 11
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 8
                  i32.const 20
                  i32.sub
                  f32.load
                  local.tee 23
                  f32.sub
                  local.tee 27
                  local.get 27
                  f32.mul
                  local.get 25
                  local.get 8
                  i32.const 16
                  i32.sub
                  f32.load
                  local.tee 25
                  f32.sub
                  local.tee 27
                  local.get 27
                  f32.mul
                  f32.add
                  f32.const 0x1p-8 (;=0.00390625;)
                  f32.lt
                  local.tee 15
                  br_if 0 (;@7;)
                  local.get 21
                  f32.const 0x1p-8 (;=0.00390625;)
                  f32.lt
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 1
                  i32.load offset=12
                  i32.gt_s
                  br_if 3 (;@4;)
                  local.get 1
                  i32.load offset=4
                  local.tee 11
                  local.get 10
                  i32.const 24
                  i32.mul
                  local.tee 12
                  i32.add
                  i32.load offset=16
                  local.tee 8
                  i32.const 0
                  i32.lt_s
                  br_if 3 (;@4;)
                  local.get 8
                  local.get 0
                  i32.load offset=44
                  i32.ge_s
                  br_if 3 (;@4;)
                  local.get 0
                  i32.load offset=36
                  local.get 8
                  i32.add
                  i32.load8_u
                  local.set 15
                  local.get 11
                  local.get 12
                  i32.add
                  i32.load offset=20
                  local.set 12
                  local.get 16
                  call $fn_238
                  local.get 14
                  i64.load offset=24
                  local.set 31
                  local.get 0
                  i32.load offset=168
                  local.get 0
                  i32.load offset=176
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 11
                  i32.const 8
                  i32.sub
                  local.get 12
                  i32.store
                  local.get 11
                  i32.const 20
                  i32.sub
                  local.get 31
                  i64.store align=4
                  local.get 11
                  i32.const 4
                  i32.sub
                  local.get 15
                  i32.const 1
                  i32.xor
                  i32.store8
                  local.get 11
                  i32.const 12
                  i32.sub
                  local.get 8
                  i32.store
                  local.get 9
                  local.get 13
                  i32.load offset=12
                  i32.gt_s
                  br_if 3 (;@4;)
                  local.get 0
                  i32.load offset=176
                  i32.const 1
                  i32.sub
                  local.set 8
                  br 1 (;@6;)
                end
                local.get 15
                i32.eqz
                local.set 16
                block  ;; label = @7
                  local.get 21
                  f32.const 0x1p-8 (;=0.00390625;)
                  f32.lt
                  br_if 0 (;@7;)
                  local.get 16
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 1
                  i32.load offset=12
                  i32.gt_s
                  br_if 3 (;@4;)
                  local.get 1
                  i32.load offset=4
                  local.get 10
                  i32.const 24
                  i32.mul
                  i32.add
                  i32.load offset=20
                  local.set 12
                  local.get 8
                  i32.const 4
                  i32.sub
                  i32.const 1
                  i32.store8
                  local.get 8
                  i32.const 12
                  i32.sub
                  i32.const -1
                  i32.store
                  local.get 8
                  i32.const 8
                  i32.sub
                  local.get 12
                  i32.store
                  local.get 9
                  local.get 13
                  i32.load offset=12
                  i32.gt_s
                  br_if 3 (;@4;)
                  local.get 11
                  i32.const 1
                  i32.sub
                  local.set 8
                  br 1 (;@6;)
                end
                local.get 21
                f32.const 0x1p-8 (;=0.00390625;)
                f32.lt
                i32.eqz
                local.get 16
                i32.eqz
                i32.or
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  i32.const 1
                  i32.store8 offset=16
                  local.get 12
                  i32.const -1
                  i32.store offset=8
                  i32.const 0
                  local.set 8
                  local.get 9
                  local.get 13
                  i32.load offset=12
                  i32.le_s
                  br_if 1 (;@6;)
                  unreachable
                end
                local.get 24
                local.get 23
                f32.sub
                local.tee 21
                local.get 21
                f32.mul
                local.get 26
                local.get 25
                f32.sub
                local.tee 21
                local.get 21
                f32.mul
                f32.add
                f32.const 0x1p-8 (;=0.00390625;)
                f32.lt
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  local.get 1
                  i32.load offset=12
                  i32.gt_s
                  br_if 3 (;@4;)
                  local.get 1
                  i32.load offset=4
                  local.get 10
                  i32.const 24
                  i32.mul
                  i32.add
                  i32.load offset=20
                  local.set 12
                  local.get 8
                  i32.const 4
                  i32.sub
                  i32.const 1
                  i32.store8
                  local.get 8
                  i32.const 12
                  i32.sub
                  i32.const -1
                  i32.store
                  local.get 8
                  i32.const 8
                  i32.sub
                  local.get 12
                  i32.store
                  local.get 9
                  local.get 13
                  i32.load offset=12
                  i32.gt_s
                  br_if 3 (;@4;)
                  local.get 11
                  i32.const 1
                  i32.sub
                  local.set 8
                  br 1 (;@6;)
                end
                local.get 11
                i32.const 1
                i32.ne
                if  ;; label = @7
                  local.get 0
                  local.get 11
                  i32.const 1
                  i32.sub
                  i32.store offset=176
                end
                local.get 12
                i32.const 1
                i32.store8 offset=16
                local.get 12
                i32.const -1
                i32.store offset=8
                local.get 9
                local.get 13
                i32.load offset=12
                i32.gt_s
                br_if 2 (;@4;)
                local.get 13
                i32.load offset=4
                local.tee 11
                local.get 10
                i32.const 2
                i32.shl
                i32.add
                i32.const 0
                i32.store
                local.get 9
                i32.const 1
                i32.eq
                br_if 2 (;@4;)
                local.get 9
                i32.const 2
                i32.sub
                local.tee 8
                local.get 13
                i32.load offset=12
                i32.ge_s
                br_if 2 (;@4;)
                local.get 11
                local.get 8
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 9
                loop  ;; label = @7
                  local.get 8
                  local.get 13
                  i32.load offset=12
                  i32.ge_s
                  br_if 3 (;@4;)
                  local.get 11
                  local.get 8
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 10
                  i32.load
                  local.get 9
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 10
                  i32.const 0
                  i32.store
                  local.get 8
                  i32.const 0
                  i32.gt_s
                  local.get 8
                  i32.const 1
                  i32.sub
                  local.set 8
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 13
              i32.load offset=4
              local.get 10
              i32.const 2
              i32.shl
              i32.add
              local.get 8
              i32.store
            end
            local.get 0
            i32.load offset=176
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 6
              f32.const 0x1p+0 (;=1;)
              local.get 4
              local.get 6
              local.get 4
              f32.sub
              local.get 22
              local.get 3
              f32.sub
              local.get 5
              local.get 3
              f32.sub
              f32.div
              f32.mul
              f32.add
              local.tee 4
              local.get 4
              f32.const 0x1p+0 (;=1;)
              f32.gt
              select
              local.tee 4
              f32.const 0x0p+0 (;=0;)
              local.get 4
              f32.const 0x0p+0 (;=0;)
              f32.gt
              select
              local.get 3
              local.get 5
              f32.sub
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              select
              local.set 3
              local.get 0
              i32.const 48
              i32.add
              local.set 12
              local.get 0
              i32.const 32
              i32.add
              local.set 16
              local.get 0
              i32.const 16
              i32.add
              local.set 15
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 8
                i32.const 20
                i32.mul
                local.tee 11
                local.get 0
                i32.load offset=168
                i32.add
                local.set 9
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      i32.load8_u offset=16
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 9
                    i32.load offset=8
                    local.set 17
                    local.get 0
                    i32.load offset=12
                    local.set 10
                    local.get 0
                    call $fn_238
                    local.get 0
                    i32.load offset=4
                    local.get 0
                    i32.load offset=12
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.const 8
                    i32.sub
                    local.get 9
                    i64.load align=4
                    i64.store align=4
                    local.get 15
                    call $fn_238
                    local.get 0
                    i32.load offset=20
                    local.get 0
                    i32.load offset=28
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 4
                    i32.sub
                    local.get 3
                    f32.store
                    local.get 16
                    call $fn_238
                    local.get 0
                    i32.load offset=36
                    local.get 0
                    i32.load offset=44
                    i32.add
                    i32.const 1
                    i32.sub
                    local.get 17
                    i32.const -1
                    i32.ne
                    i32.store8
                    local.get 12
                    call $fn_238
                    local.get 0
                    i32.load offset=52
                    local.get 0
                    i32.load offset=60
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 4
                    i32.sub
                    i32.const 0
                    i32.store
                    local.get 0
                    i32.load offset=176
                    local.set 9
                    br 1 (;@7;)
                  end
                  local.get 9
                  i32.load offset=8
                  local.tee 10
                  i32.const 0
                  i32.lt_s
                  br_if 3 (;@4;)
                  local.get 10
                  local.get 0
                  i32.load offset=12
                  i32.ge_s
                  br_if 3 (;@4;)
                  local.get 0
                  i32.load offset=4
                  local.get 10
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 9
                  i64.load align=4
                  i64.store align=4
                  local.get 10
                  local.get 0
                  i32.load offset=28
                  i32.ge_s
                  br_if 3 (;@4;)
                  local.get 0
                  i32.load offset=20
                  local.get 10
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 6
                  f32.store
                  local.get 8
                  local.get 0
                  i32.load offset=176
                  local.tee 9
                  i32.ge_s
                  br_if 3 (;@4;)
                  local.get 0
                  i32.load offset=168
                  local.get 11
                  i32.add
                  i32.load offset=8
                  local.set 10
                end
                local.get 8
                local.get 9
                i32.ge_s
                br_if 2 (;@4;)
                local.get 0
                i32.load offset=168
                local.get 11
                i32.add
                i32.load offset=12
                local.set 9
                local.get 2
                call $fn_238
                local.get 2
                i32.load offset=4
                local.get 2
                i32.load offset=12
                i32.const 24
                i32.mul
                i32.add
                local.tee 11
                i32.const 4
                i32.sub
                local.get 9
                i32.store
                local.get 11
                i32.const 8
                i32.sub
                local.get 10
                i32.store
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 0
                i32.load offset=176
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 13
            i32.load offset=12
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 13
              i32.load offset=4
              local.set 9
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 9
                local.get 8
                i32.const 2
                i32.shl
                i32.add
                local.tee 10
                i32.load
                local.tee 7
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 7
                local.get 2
                i32.load offset=12
                i32.ge_s
                br_if 2 (;@4;)
                local.get 10
                local.get 2
                i32.load offset=4
                local.get 7
                i32.const 24
                i32.mul
                i32.add
                i32.load offset=16
                i32.store
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 13
                i32.load offset=12
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 1
            i32.load offset=12
            local.tee 8
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 0
              i32.const 100
              i32.add
              local.set 10
              i32.const 0
              local.set 9
              loop  ;; label = @6
                local.get 9
                local.tee 7
                i32.const 1
                i32.add
                local.tee 9
                local.get 8
                i32.rem_s
                local.set 11
                local.get 8
                i32.const 0
                i32.lt_s
                br_if 2 (;@4;)
                local.get 11
                local.get 13
                i32.load offset=12
                i32.ge_s
                br_if 2 (;@4;)
                block  ;; label = @7
                  local.get 11
                  i32.const 2
                  i32.shl
                  local.tee 17
                  local.get 13
                  i32.load offset=4
                  i32.add
                  i32.load
                  local.tee 12
                  local.get 1
                  i32.load offset=4
                  local.tee 15
                  local.get 7
                  i32.const 24
                  i32.mul
                  local.tee 18
                  i32.add
                  i32.load offset=16
                  local.tee 16
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 16
                  local.get 15
                  local.get 11
                  i32.const 24
                  i32.mul
                  i32.add
                  i32.load offset=16
                  local.tee 15
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 12
                  local.get 15
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 10
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 16
                  i32.store
                  local.get 10
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 15
                  i32.store
                  local.get 10
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 12
                  i32.store
                  local.get 1
                  i32.load offset=12
                  local.set 8
                end
                local.get 7
                local.get 8
                i32.ge_s
                br_if 2 (;@4;)
                local.get 11
                local.get 13
                i32.load offset=12
                local.tee 12
                i32.ge_s
                br_if 2 (;@4;)
                local.get 7
                local.get 12
                i32.ge_u
                br_if 2 (;@4;)
                block  ;; label = @7
                  local.get 13
                  i32.load offset=4
                  local.tee 12
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 7
                  local.get 1
                  i32.load offset=4
                  local.get 18
                  i32.add
                  i32.load offset=16
                  local.tee 11
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 11
                  local.get 12
                  local.get 17
                  i32.add
                  i32.load
                  local.tee 12
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 12
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 10
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 11
                  i32.store
                  local.get 10
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 12
                  i32.store
                  local.get 10
                  call $fn_238
                  local.get 0
                  i32.load offset=104
                  local.get 0
                  i32.load offset=112
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 4
                  i32.sub
                  local.get 7
                  i32.store
                  local.get 1
                  i32.load offset=12
                  local.set 8
                end
                local.get 8
                local.get 9
                i32.gt_s
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 19
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=184
              i32.const 2
              i32.eq
              br_if 0 (;@5;)
              local.get 0
              local.get 2
              call $fn_3738
            end
            local.get 2
            i32.load offset=12
            i32.const 3
            i32.lt_s
            local.get 19
            i32.or
            local.set 8
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 0
        local.get 1
        call $fn_3738
      end
      local.get 13
      call $fn_264
      drop
    end
    local.get 14
    i32.const 32
    i32.add
    global.set 0
    local.get 8)
  ;; Function 1412
  ;; Public source: GrOpFlushState::detachAppliedClip() | src/gpu/ganesh/GrOpFlushState.cpp | match: exact
  ;; Initial table slot: 8236
  (func $fn_1412 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load offset=196
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 0
      local.get 1
      i64.load offset=16 align=4
      i64.store offset=16 align=4
      local.get 0
      local.get 1
      i32.load8_u offset=24
      i32.store8 offset=24
      local.get 0
      local.get 1
      i32.load offset=28
      local.tee 2
      i32.store offset=28
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 0
          local.get 1
          v128.load offset=32 align=4
          v128.store offset=32 align=4
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=32
        local.tee 2
        local.get 2
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 0
        local.get 2
        i32.store offset=32
      end
      local.get 0
      local.get 1
      i32.load offset=48
      i32.store offset=48
      local.get 1
      i32.load offset=52
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=52
      local.get 0
      local.get 2
      i32.store offset=52
      return
    end
    local.get 0
    i64.const 0
    i64.store offset=48 align=4
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i32.const 0
    i32.store8 offset=24
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x20000000 0x20000000
    v128.store offset=8 align=4
    local.get 0
    i64.const 2305843009750564864
    i64.store align=4)
  ;; Function 1413
  ;; Direct callers in the API: pencil_surface_make_compatible_surface, pencil_surface_make_render_target
  (func $fn_1413 (type 21) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      i32.load offset=120
      i32.load offset=16
      local.set 10
      local.get 9
      local.get 1
      i32.store offset=24
      i32.const 1
      local.get 4
      local.get 4
      i32.const 1
      i32.le_s
      select
      local.set 1
      local.get 7
      local.get 10
      i32.const 2
      i32.and
      i32.const 1
      i32.shr_u
      i32.and
      local.set 4
      block  ;; label = @2
        local.get 6
        if  ;; label = @3
          local.get 9
          local.get 6
          v128.load align=4
          v128.store offset=8 align=8
          br 1 (;@2;)
        end
        local.get 9
        i32.const 8
        i32.add
        local.tee 6
        i64.const 1056964608
        i64.store offset=8 align=4
        local.get 6
        i64.const 0
        i64.store align=4
      end
      local.get 9
      i32.const 28
      i32.add
      local.get 9
      i32.const 24
      i32.add
      local.get 2
      local.get 3
      i32.const 1
      local.get 1
      local.get 4
      local.get 8
      local.get 5
      local.get 9
      i32.const 8
      i32.add
      i32.const 0
      call $fn_2740
      local.get 9
      i32.load offset=28
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      i32.const 56
      call $allocate_or_abort_207
      local.get 9
      i32.const 0
      i32.store offset=28
      local.get 1
      i32.load offset=24
      local.set 3
      local.get 1
      i32.load offset=20
      local.get 9
      i32.const 0
      i32.store offset=8
      local.get 3
      local.get 1
      i32.const 28
      i32.add
      local.get 9
      i32.const 8
      i32.add
      call $fn_3331
      local.set 2
      block  ;; label = @2
        local.get 9
        i32.load offset=8
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 2
      local.get 1
      i32.store offset=52
      local.get 2
      i32.const 1845688
      i32.store
      local.get 0
      local.get 2
      i32.store
      local.get 9
      i32.load offset=28
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 9
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1414
  (func $fn_1414 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 0
    i32.load
    i32.load
    local.get 0
    i32.load offset=4
    i32.load
    local.tee 4
    i32.load offset=8
    local.tee 5
    if  ;; label = @1
      local.get 5
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get 5
    i32.store offset=52
    local.get 3
    local.get 4
    i32.load16_u offset=16
    i32.store16 offset=60
    local.get 3
    local.get 4
    i32.load offset=12
    i32.store offset=56
    local.get 0
    i32.load offset=8
    i32.load
    local.set 0
    local.get 3
    local.get 2
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store offset=32
    local.get 3
    local.get 1
    v128.load align=4
    f32x4.convert_i32x4_s
    v128.store offset=16
    local.get 3
    i32.const 0
    i32.store offset=12
    i32.const 0
    local.get 3
    i32.const 52
    i32.add
    local.get 0
    i32.const 1
    i32.const 1
    i32.const 865840
    local.get 3
    i32.const 32
    i32.add
    local.get 3
    i32.const 16
    i32.add
    i32.const 0
    i32.const 1
    i32.const 908636
    local.get 3
    i32.const 12
    i32.add
    call $fn_6313
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=52
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 1415
  ;; Public source: GrTriangulator::EdgeList::remove(GrTriangulator::Edge*) | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: exact
  (func $fn_1415 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.load offset=20
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load
            local.get 1
            i32.ne
            br_if 3 (;@1;)
          end
          local.get 0
          local.get 2
          i32.store
          br 1 (;@2;)
        end
        local.get 3
        local.get 2
        i32.store offset=20
      end
      local.get 1
      i32.load offset=16
      local.set 3
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.store offset=16
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.store offset=4
      end
      local.get 1
      i64.const 0
      i64.store offset=16 align=4
    end)
  ;; Function 1416
  ;; Public source: GrTriangulator::Comparator::sweep_lt(SkPoint const&, SkPoint const&) const | src/gpu/ganesh/geometry/GrTriangulator.cpp | match: exact
  (func $fn_1416 (type 5) (param i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 i32)
    i32.const 1
    local.set 7
    local.get 2
    f32.load offset=4
    local.set 3
    local.get 2
    f32.load
    local.set 4
    local.get 1
    f32.load offset=4
    local.set 5
    local.get 1
    f32.load
    local.set 6
    block  ;; label = @1
      local.get 0
      i32.load
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 6
        f32.gt
        br_if 1 (;@1;)
        local.get 4
        local.get 6
        f32.ne
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 3
        local.get 5
        f32.lt
        return
      end
      local.get 3
      local.get 5
      f32.gt
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      f32.ne
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 4
      local.get 6
      f32.gt
      local.set 7
    end
    local.get 7)
  ;; Function 1417
  (func $fn_1417 (type 66) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 12
    global.set 0
    local.get 0
    if  ;; label = @1
      local.get 12
      i32.const 56
      i32.add
      local.tee 13
      local.get 0
      i32.load offset=8
      i32.load offset=120
      local.get 1
      i32.const 1
      call $fn_553
      block  ;; label = @2
        local.get 12
        i32.load8_u offset=152
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.set 14
        local.get 12
        local.get 4
        i64.load align=4
        local.tee 16
        i64.store offset=40
        local.get 12
        local.get 6
        i64.load align=4
        local.tee 17
        i64.store offset=32
        local.get 12
        local.get 16
        i64.store offset=16
        local.get 12
        local.get 17
        i64.store offset=8
        local.get 12
        i32.const 52
        i32.add
        local.get 14
        local.get 13
        local.get 12
        i32.const 16
        i32.add
        i32.const 1
        local.get 7
        local.get 8
        local.get 3
        local.get 11
        local.get 9
        local.get 12
        i32.const 8
        i32.add
        i32.const 1
        call $fn_1261
        local.get 12
        i32.load offset=52
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        i32.const 0
        i32.store offset=52
        local.get 12
        local.get 3
        local.get 3
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.store offset=28
        local.get 2
        i32.load
        local.set 3
        local.get 2
        i32.const 0
        i32.store
        local.get 12
        local.get 3
        i32.store offset=24
        local.get 0
        local.get 1
        local.get 12
        i32.const 28
        i32.add
        local.get 12
        i32.const 24
        i32.add
        local.get 10
        local.get 5
        call $fn_3778
        local.set 15
        block  ;; label = @3
          local.get 12
          i32.load offset=24
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          call $free
        end
        block  ;; label = @3
          local.get 12
          i32.load offset=28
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
        local.get 12
        i32.load offset=52
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.const 12
        i32.sub
        i32.load
        i32.add
        local.tee 0
        i32.const 4
        i32.add
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 12
      i32.const 56
      i32.add
      local.tee 0
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 0
      i32.const 0
      i32.store8 offset=80
    end
    local.get 12
    i32.const 160
    i32.add
    global.set 0
    local.get 15)
  ;; Function 1418
  ;; Public source: GrSimpleMeshDrawOpHelperWithStencil::GrSimpleMeshDrawOpHelperWithStencil(GrProcessorSet*, GrAAType, GrUserStencilSettings const*, GrSimpleMeshDrawOpHelper::InputFlags) | src/gpu/ganesh/ops/GrSimpleMeshDrawOpHelperWithStencil.cpp | match: exact
  (func $fn_1418 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 0
    i32.store8 offset=4
    local.get 0
    local.get 1
    i32.store
    local.get 0
    local.get 0
    i32.load8_u offset=5
    i32.const 240
    i32.and
    local.get 2
    i32.const 3
    i32.and
    i32.or
    i32.store8 offset=5
    local.get 0
    local.get 3
    i32.const 1838316
    i32.load
    local.get 3
    select
    i32.store offset=8
    local.get 0)
  ;; Function 1419
  ;; Public source: skgpu::ganesh::SmallPathAtlasMgr::reset() | src/gpu/ganesh/ops/SmallPathAtlasMgr.cpp | match: close
  ;; Direct callers in the API: pencil_gr_context_free_gpu_resources
  (func $fn_1419 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=32
    local.tee 3
    if  ;; label = @1
      loop  ;; label = @2
        local.get 3
        local.tee 1
        i32.load offset=148
        local.set 3
        local.get 1
        i32.load offset=152
        i32.const 1
        i32.atomic.store8 offset=8
        block  ;; label = @3
          local.get 1
          i32.load offset=152
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=108
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.tee 2
          local.get 1
          i32.const 4
          i32.add
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          call $free_if_nonzero_208
        end
        local.get 1
        call $free
        local.get 3
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 0
    i32.load offset=28
    local.set 3
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=20 align=4
    local.get 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 2
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 7
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 16
          i32.sub
          local.set 9
          local.get 1
          i32.const 8
          i32.sub
          local.set 10
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 7
            local.get 2
            i32.const 3
            i32.shl
            local.tee 4
            i32.sub
            local.tee 12
            local.get 8
            local.get 4
            i32.sub
            local.tee 13
            local.get 9
            local.get 4
            i32.sub
            local.tee 14
            local.get 10
            local.get 4
            i32.sub
            local.tee 4
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 1
    if  ;; label = @1
      local.get 1
      call $fn_882
      call $free
    end)
  ;; Function 1420
  ;; Public source: GrPixmap::Allocate(GrImageInfo const&) | src/gpu/ganesh/GrDataUtils.cpp (shared by several files) | match: likely
  (func $fn_1420 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=8
    local.tee 2
    i32.const 37
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=16
        local.get 2
        i32.const 2
        i32.shl
        i32.const 859720
        i32.add
        i32.load
        i32.mul
        local.tee 2
        local.get 1
        i32.load offset=20
        i32.mul
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          i32.const 0
          i32.store offset=32
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 0
          i32.const 8
          i32.add
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          i32.const 0
          i32.store offset=32
          br 1 (;@2;)
        end
        local.get 3
        i32.const 8
        i32.add
        local.get 1
        call $fn_347
        local.set 1
        local.get 3
        i32.const 4
        i32.add
        local.tee 5
        i32.const 0
        local.get 4
        call $fn_395
        local.get 0
        local.get 1
        local.get 5
        local.get 2
        call $fn_3865
        drop
        block  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            local.get 0
            i32.load offset=8
            local.get 2
            call_indirect (type 2)
          end
          local.get 0
          call $free
        end
        local.get 1
        call $fn_251
      end
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 1421
  ;; Public source: GrConvertPixels(GrPixmap const&, GrCPixmap const&, bool) | src/gpu/ganesh/GrDataUtils.cpp | match: close
  (func $fn_1421 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 544
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.load offset=24 align=4
        local.tee 14
        i32.wrap_i64
        local.tee 7
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 14
        i64.const 32
        i64.shr_u
        local.tee 15
        i32.wrap_i64
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i64.load offset=24 align=4
        local.tee 14
        i32.wrap_i64
        local.tee 8
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 14
        i64.const 32
        i64.shr_u
        local.tee 14
        i32.wrap_i64
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        local.get 8
        i32.ne
        br_if 0 (;@2;)
        local.get 14
        local.get 15
        i64.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const 30
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 372
          i32.add
          local.tee 4
          local.get 0
          i32.const 8
          i32.add
          i32.const 7
          call $fn_1273
          local.get 3
          i32.const 24
          i32.add
          local.tee 5
          local.get 4
          call $fn_1420
          local.get 4
          call $fn_251
          block  ;; label = @4
            local.get 5
            local.get 1
            local.get 2
            call $fn_1421
            local.tee 12
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=28
            local.tee 1
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=24
            local.tee 6
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.set 4
            local.get 3
            i32.load offset=24
            local.set 7
            i32.const 0
            local.set 2
            loop  ;; label = @5
              i32.const 0
              local.set 10
              local.get 6
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 4
                  local.get 10
                  i32.const 3
                  i32.mul
                  i32.add
                  local.tee 5
                  local.get 7
                  local.get 10
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 1
                  i32.load16_u align=1
                  i32.store16 align=1
                  local.get 5
                  local.get 1
                  i32.load8_u offset=2
                  i32.store8 offset=2
                  local.get 10
                  i32.const 1
                  i32.add
                  local.tee 10
                  local.get 0
                  i32.load offset=24
                  local.tee 6
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.load offset=28
                local.set 1
              end
              local.get 7
              local.get 3
              i32.load offset=28
              i32.add
              local.set 7
              local.get 4
              local.get 0
              i32.load offset=4
              i32.add
              local.set 4
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 1
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const 24
          i32.add
          call $fn_570
          br 1 (;@2;)
        end
        local.get 4
        i32.const 30
        i32.eq
        if  ;; label = @3
          local.get 3
          i32.const 372
          i32.add
          local.tee 5
          local.get 1
          i32.const 8
          i32.add
          i32.const 7
          call $fn_1273
          local.get 3
          i32.const 24
          i32.add
          local.get 5
          call $fn_1420
          local.get 5
          call $fn_251
          block  ;; label = @4
            local.get 1
            i32.load offset=28
            local.tee 4
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=24
            local.tee 6
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 1
            i32.load
            local.set 7
            local.get 3
            i32.load offset=24
            local.set 12
            loop  ;; label = @5
              i32.const 0
              local.set 10
              local.get 6
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 12
                  local.get 10
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 4
                  local.get 7
                  local.get 10
                  i32.const 3
                  i32.mul
                  i32.add
                  local.tee 5
                  i32.load16_u align=1
                  i32.store16 align=1
                  local.get 4
                  local.get 5
                  i32.load8_u offset=2
                  i32.store8 offset=2
                  local.get 4
                  i32.const 255
                  i32.store8 offset=3
                  local.get 10
                  i32.const 1
                  i32.add
                  local.tee 10
                  local.get 1
                  i32.load offset=24
                  local.tee 6
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                local.get 1
                i32.load offset=28
                local.set 4
              end
              local.get 12
              local.get 3
              i32.load offset=28
              i32.add
              local.set 12
              local.get 7
              local.get 1
              i32.load offset=4
              i32.add
              local.set 7
              local.get 13
              i32.const 1
              i32.add
              local.tee 13
              local.get 4
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 3
          i32.const 372
          i32.add
          local.get 3
          i32.const 24
          i32.add
          local.tee 1
          call $fn_3866
          local.tee 0
          local.get 2
          call $fn_1421
          local.set 12
          local.get 0
          call $fn_570
          local.get 1
          call $fn_570
          br 1 (;@2;)
        end
        local.get 1
        i32.const 8
        i32.add
        i32.load offset=8
        local.tee 5
        i32.const 37
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        local.get 5
        i32.const 2
        i32.shl
        i32.const 859720
        i32.add
        i32.load
        local.set 7
        local.get 0
        i32.load offset=16
        local.tee 5
        i32.const 37
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        local.get 5
        i32.const 2
        i32.shl
        i32.const 859720
        i32.add
        i32.load
        local.set 11
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=20
                    i32.const 2
                    i32.sub
                    br_table 1 (;@7;) 0 (;@8;) 2 (;@6;)
                  end
                  local.get 0
                  i32.load offset=20
                  i32.const 2
                  i32.ne
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 0
                i32.load offset=20
                i32.const 3
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 1
              i32.load offset=8
              local.get 0
              i32.load offset=8
              call $via_image_reinterpret_color_space_1028
              local.tee 5
              i32.const 1
              i32.xor
              local.set 10
              local.get 1
              i32.load offset=16
              local.set 6
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              local.get 0
              i32.load offset=16
              i32.ne
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=24
              local.get 11
              i32.mul
              local.set 9
              local.get 2
              if  ;; label = @6
                i32.const 1
                local.set 12
                local.get 0
                i32.load offset=28
                local.tee 2
                i32.const 0
                i32.le_s
                br_if 4 (;@2;)
                local.get 0
                i32.load
                local.get 0
                i32.load offset=4
                local.get 2
                i32.const 1
                i32.sub
                i32.mul
                i32.add
                local.set 6
                local.get 1
                i32.load
                local.set 4
                i32.const 0
                local.set 7
                loop  ;; label = @7
                  local.get 9
                  if  ;; label = @8
                    local.get 6
                    local.get 4
                    local.get 9
                    memory.copy
                  end
                  local.get 4
                  local.get 1
                  i32.load offset=4
                  i32.add
                  local.set 4
                  local.get 6
                  local.get 0
                  i32.load offset=4
                  i32.sub
                  local.set 6
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 0
                  i32.load offset=28
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                br 4 (;@2;)
              end
              local.get 1
              i32.load offset=28
              local.set 7
              local.get 1
              i32.load offset=4
              local.set 11
              local.get 1
              i32.load
              local.set 6
              local.get 0
              i32.load
              local.set 1
              local.get 0
              i32.load offset=4
              local.tee 8
              local.get 9
              i32.eq
              local.get 9
              local.get 11
              i32.eq
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 1
                local.set 12
                local.get 7
                i32.const 0
                i32.le_s
                br_if 4 (;@2;)
                local.get 7
                i32.const 4
                i32.ge_u
                if  ;; label = @7
                  local.get 7
                  i32.const 2147483644
                  i32.and
                  local.set 0
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    local.get 9
                    i32.eqz
                    local.tee 4
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.get 6
                      local.get 9
                      memory.copy
                    end
                    local.get 6
                    local.get 11
                    i32.add
                    local.set 5
                    local.get 1
                    local.get 8
                    i32.add
                    local.set 1
                    local.get 4
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.get 5
                      local.get 9
                      memory.copy
                    end
                    local.get 5
                    local.get 11
                    i32.add
                    local.set 5
                    local.get 1
                    local.get 8
                    i32.add
                    local.set 1
                    local.get 4
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.get 5
                      local.get 9
                      memory.copy
                    end
                    local.get 5
                    local.get 11
                    i32.add
                    local.set 5
                    local.get 1
                    local.get 8
                    i32.add
                    local.set 1
                    local.get 4
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.get 5
                      local.get 9
                      memory.copy
                    end
                    local.get 5
                    local.get 11
                    i32.add
                    local.set 6
                    local.get 1
                    local.get 8
                    i32.add
                    local.set 1
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 0
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 7
                i32.const 3
                i32.and
                local.tee 0
                i32.eqz
                br_if 4 (;@2;)
                i32.const 0
                local.set 7
                loop  ;; label = @7
                  local.get 9
                  if  ;; label = @8
                    local.get 1
                    local.get 6
                    local.get 9
                    memory.copy
                  end
                  local.get 6
                  local.get 11
                  i32.add
                  local.set 6
                  local.get 1
                  local.get 8
                  i32.add
                  local.set 1
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 0
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 4 (;@2;)
              end
              local.get 7
              local.get 9
              i32.mul
              local.tee 0
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              local.get 6
              local.get 0
              memory.copy
              br 2 (;@3;)
            end
            local.get 1
            i32.load offset=16
            local.set 6
            i32.const 1
            local.set 10
          end
          global.get 0
          i32.const 16
          i32.sub
          local.tee 5
          global.set 0
          local.get 3
          i32.const 1
          i32.store8 offset=523
          local.get 3
          i32.const 0
          i32.store8 offset=522
          i32.const 12816
          local.set 4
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
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  local.get 6
                                                                                  br_table 33 (;@6;) 34 (;@5;) 1 (;@38;) 2 (;@37;) 3 (;@36;) 6 (;@33;) 16 (;@23;) 30 (;@9;) 7 (;@32;) 29 (;@10;) 31 (;@8;) 8 (;@31;) 9 (;@30;) 10 (;@29;) 11 (;@28;) 25 (;@14;) 28 (;@11;) 12 (;@27;) 19 (;@20;) 20 (;@19;) 13 (;@26;) 21 (;@18;) 0 (;@39;) 14 (;@25;) 18 (;@21;) 15 (;@24;) 22 (;@17;) 23 (;@16;) 24 (;@15;) 26 (;@13;) 33 (;@6;) 27 (;@12;) 32 (;@7;) 17 (;@22;) 33 (;@6;) 5 (;@34;) 4 (;@35;) 35 (;@4;)
                                                                                end
                                                                                local.get 3
                                                                                i32.const 122
                                                                                i32.store offset=524
                                                                                br 34 (;@4;)
                                                                              end
                                                                              local.get 3
                                                                              i32.const 22
                                                                              i32.store offset=524
                                                                              br 33 (;@4;)
                                                                            end
                                                                            local.get 3
                                                                            i32.const 22
                                                                            i32.store offset=524
                                                                            i32.const 20498
                                                                            local.set 4
                                                                            br 32 (;@4;)
                                                                          end
                                                                          local.get 3
                                                                          i32.const 26
                                                                          i32.store offset=524
                                                                          br 31 (;@4;)
                                                                        end
                                                                        local.get 3
                                                                        i32.const 26
                                                                        i32.store offset=524
                                                                        i32.const 12306
                                                                        local.set 4
                                                                        br 30 (;@4;)
                                                                      end
                                                                      local.get 3
                                                                      i32.const 26
                                                                      i32.store offset=524
                                                                      i32.const 801
                                                                      local.set 4
                                                                      br 29 (;@4;)
                                                                    end
                                                                    local.get 3
                                                                    i32.const 30
                                                                    i32.store offset=524
                                                                    br 28 (;@4;)
                                                                  end
                                                                  local.get 3
                                                                  i32.const 34
                                                                  i32.store offset=524
                                                                  br 27 (;@4;)
                                                                end
                                                                local.get 3
                                                                i32.const 154
                                                                i32.store offset=524
                                                                br 26 (;@4;)
                                                              end
                                                              local.get 3
                                                              i32.const 154
                                                              i32.store offset=524
                                                              i32.const 12306
                                                              local.set 4
                                                              br 25 (;@4;)
                                                            end
                                                            local.get 3
                                                            i32.const 154
                                                            i32.store offset=524
                                                            i32.const 21008
                                                            local.set 4
                                                            br 24 (;@4;)
                                                          end
                                                          local.get 3
                                                          i32.const 162
                                                          i32.store offset=524
                                                          br 23 (;@4;)
                                                        end
                                                        local.get 3
                                                        i32.const 138
                                                        i32.store offset=524
                                                        br 22 (;@4;)
                                                      end
                                                      local.get 3
                                                      i32.const 134
                                                      i32.store offset=524
                                                      br 21 (;@4;)
                                                    end
                                                    local.get 3
                                                    i32.const 130
                                                    i32.store offset=524
                                                    br 20 (;@4;)
                                                  end
                                                  local.get 3
                                                  i32.const 118
                                                  i32.store offset=524
                                                  br 19 (;@4;)
                                                end
                                                local.get 3
                                                i32.const 30
                                                i32.store offset=524
                                                local.get 3
                                                i32.const 1
                                                i32.store8 offset=522
                                                br 18 (;@4;)
                                              end
                                              local.get 3
                                              i32.const 142
                                              i32.store offset=524
                                              local.get 3
                                              i32.const 0
                                              i32.store8 offset=523
                                              br 17 (;@4;)
                                            end
                                            local.get 3
                                            i32.const 146
                                            i32.store offset=524
                                            local.get 3
                                            i32.const 0
                                            i32.store8 offset=523
                                            br 16 (;@4;)
                                          end
                                          local.get 3
                                          i32.const 134
                                          i32.store offset=524
                                          local.get 3
                                          i32.const 0
                                          i32.store8 offset=523
                                          br 15 (;@4;)
                                        end
                                        local.get 3
                                        i32.const 134
                                        i32.store offset=524
                                        local.get 3
                                        i32.const 0
                                        i32.store8 offset=523
                                        i32.const 21008
                                        local.set 4
                                        br 14 (;@4;)
                                      end
                                      local.get 3
                                      i32.const 150
                                      i32.store offset=524
                                      local.get 3
                                      i32.const 0
                                      i32.store8 offset=523
                                      br 13 (;@4;)
                                    end
                                    local.get 3
                                    i32.const 30
                                    i32.store offset=524
                                    i32.const 1092
                                    local.set 4
                                    br 12 (;@4;)
                                  end
                                  local.get 3
                                  i32.const 150
                                  i32.store offset=524
                                  i32.const 1092
                                  local.set 4
                                  br 11 (;@4;)
                                end
                                local.get 3
                                i32.const 30
                                i32.store offset=524
                                i32.const 20480
                                local.set 4
                                br 10 (;@4;)
                              end
                              local.get 3
                              i32.const 18
                              i32.store offset=524
                              i32.const 21299
                              local.set 4
                              br 9 (;@4;)
                            end
                            local.get 3
                            i32.const 30
                            i32.store offset=524
                            i32.const 21568
                            local.set 4
                            br 8 (;@4;)
                          end
                          local.get 3
                          i32.const 18
                          i32.store offset=524
                          i32.const 21571
                          local.set 4
                          br 7 (;@4;)
                        end
                        local.get 3
                        i32.const 34
                        i32.store offset=524
                        i32.const 4096
                        local.set 4
                        br 6 (;@4;)
                      end
                      local.get 3
                      i32.const 30
                      i32.store offset=524
                      i32.const 12306
                      local.set 4
                      br 5 (;@4;)
                    end
                    local.get 3
                    i32.const 30
                    i32.store offset=524
                    i32.const 21008
                    local.set 4
                    br 4 (;@4;)
                  end
                  local.get 3
                  i32.const 30
                  i32.store offset=524
                  i32.const 20498
                  local.set 4
                  br 3 (;@4;)
                end
                local.get 3
                i32.const 126
                i32.store offset=524
                i32.const 21568
                local.set 4
                br 2 (;@4;)
              end
              local.get 5
              i32.const 154
              i32.store offset=4
              local.get 5
              i32.const 43319
              i32.store
              i32.const 123648
              local.get 5
              call $fn_231
              unreachable
            end
            local.get 3
            i32.const 18
            i32.store offset=524
          end
          local.get 5
          i32.const 16
          i32.add
          global.set 0
          local.get 3
          local.get 4
          i32.store16 offset=520
          local.get 0
          i32.load offset=16
          local.set 5
          global.get 0
          i32.const 16
          i32.sub
          local.tee 8
          global.set 0
          local.get 3
          i32.const 1
          i32.store8 offset=511
          local.get 3
          i32.const 0
          i32.store8 offset=510
          local.get 3
          i32.const 0
          i32.store offset=512
          i32.const 12816
          local.set 4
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
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block  ;; label = @38
                                                                                block  ;; label = @39
                                                                                  block  ;; label = @40
                                                                                    local.get 5
                                                                                    br_table 34 (;@6;) 35 (;@5;) 1 (;@39;) 2 (;@38;) 3 (;@37;) 6 (;@34;) 15 (;@25;) 25 (;@15;) 7 (;@33;) 24 (;@16;) 26 (;@14;) 8 (;@32;) 9 (;@31;) 10 (;@30;) 11 (;@29;) 31 (;@9;) 32 (;@8;) 18 (;@22;) 19 (;@21;) 20 (;@20;) 12 (;@28;) 21 (;@19;) 0 (;@40;) 13 (;@27;) 17 (;@23;) 14 (;@26;) 22 (;@18;) 23 (;@17;) 33 (;@7;) 27 (;@13;) 34 (;@6;) 28 (;@12;) 29 (;@11;) 16 (;@24;) 30 (;@10;) 5 (;@35;) 4 (;@36;) 36 (;@4;)
                                                                                  end
                                                                                  local.get 3
                                                                                  i32.const 124
                                                                                  i32.store offset=516
                                                                                  br 35 (;@4;)
                                                                                end
                                                                                local.get 3
                                                                                i32.const 24
                                                                                i32.store offset=516
                                                                                br 34 (;@4;)
                                                                              end
                                                                              local.get 3
                                                                              i32.const 24
                                                                              i32.store offset=516
                                                                              i32.const 20498
                                                                              local.set 4
                                                                              br 33 (;@4;)
                                                                            end
                                                                            local.get 3
                                                                            i32.const 28
                                                                            i32.store offset=516
                                                                            br 32 (;@4;)
                                                                          end
                                                                          local.get 3
                                                                          i32.const 28
                                                                          i32.store offset=516
                                                                          i32.const 12306
                                                                          local.set 4
                                                                          br 31 (;@4;)
                                                                        end
                                                                        local.get 3
                                                                        i32.const 28
                                                                        i32.store offset=516
                                                                        i32.const 8451
                                                                        local.set 4
                                                                        br 30 (;@4;)
                                                                      end
                                                                      local.get 3
                                                                      i32.const 32
                                                                      i32.store offset=516
                                                                      br 29 (;@4;)
                                                                    end
                                                                    local.get 3
                                                                    i32.const 36
                                                                    i32.store offset=516
                                                                    br 28 (;@4;)
                                                                  end
                                                                  local.get 3
                                                                  i32.const 156
                                                                  i32.store offset=516
                                                                  br 27 (;@4;)
                                                                end
                                                                local.get 3
                                                                i32.const 156
                                                                i32.store offset=516
                                                                i32.const 12306
                                                                local.set 4
                                                                br 26 (;@4;)
                                                              end
                                                              local.get 3
                                                              i32.const 156
                                                              i32.store offset=516
                                                              i32.const 21008
                                                              local.set 4
                                                              br 25 (;@4;)
                                                            end
                                                            local.get 3
                                                            i32.const 164
                                                            i32.store offset=516
                                                            br 24 (;@4;)
                                                          end
                                                          local.get 3
                                                          i32.const 136
                                                          i32.store offset=516
                                                          br 23 (;@4;)
                                                        end
                                                        local.get 3
                                                        i32.const 132
                                                        i32.store offset=516
                                                        br 22 (;@4;)
                                                      end
                                                      local.get 3
                                                      i32.const 120
                                                      i32.store offset=516
                                                      br 21 (;@4;)
                                                    end
                                                    local.get 3
                                                    i32.const 32
                                                    i32.store offset=516
                                                    local.get 3
                                                    i32.const 1
                                                    i32.store8 offset=510
                                                    br 20 (;@4;)
                                                  end
                                                  local.get 3
                                                  i32.const 144
                                                  i32.store offset=516
                                                  local.get 3
                                                  i32.const 0
                                                  i32.store8 offset=511
                                                  br 19 (;@4;)
                                                end
                                                local.get 3
                                                i32.const 148
                                                i32.store offset=516
                                                local.get 3
                                                i32.const 0
                                                i32.store8 offset=511
                                                br 18 (;@4;)
                                              end
                                              local.get 3
                                              i32.const 140
                                              i32.store offset=516
                                              local.get 3
                                              i32.const 0
                                              i32.store8 offset=511
                                              br 17 (;@4;)
                                            end
                                            local.get 3
                                            i32.const 136
                                            i32.store offset=516
                                            local.get 3
                                            i32.const 0
                                            i32.store8 offset=511
                                            br 16 (;@4;)
                                          end
                                          local.get 3
                                          i32.const 136
                                          i32.store offset=516
                                          local.get 3
                                          i32.const 0
                                          i32.store8 offset=511
                                          i32.const 21008
                                          local.set 4
                                          br 15 (;@4;)
                                        end
                                        local.get 3
                                        i32.const 152
                                        i32.store offset=516
                                        local.get 3
                                        i32.const 0
                                        i32.store8 offset=511
                                        br 14 (;@4;)
                                      end
                                      local.get 3
                                      i32.const 32
                                      i32.store offset=516
                                      i32.const 17475
                                      local.set 4
                                      br 13 (;@4;)
                                    end
                                    local.get 3
                                    i32.const 152
                                    i32.store offset=516
                                    i32.const 17475
                                    local.set 4
                                    br 12 (;@4;)
                                  end
                                  local.get 3
                                  i32.const 32
                                  i32.store offset=516
                                  i32.const 12306
                                  local.set 4
                                  br 11 (;@4;)
                                end
                                local.get 3
                                i32.const 32
                                i32.store offset=516
                                i32.const 21008
                                local.set 4
                                br 10 (;@4;)
                              end
                              local.get 3
                              i32.const 32
                              i32.store offset=516
                              i32.const 20498
                              local.set 4
                              br 9 (;@4;)
                            end
                            local.get 3
                            i32.const 32
                            i32.store offset=516
                            i32.const 21568
                            local.set 4
                            br 8 (;@4;)
                          end
                          local.get 3
                          i32.const 20
                          i32.store offset=516
                          i32.const 531
                          local.set 4
                          br 7 (;@4;)
                        end
                        local.get 3
                        i32.const 128
                        i32.store offset=516
                        i32.const 21568
                        local.set 4
                        br 6 (;@4;)
                      end
                      local.get 3
                      i32.const 2
                      i32.store offset=512
                      local.get 3
                      i32.const 140
                      i32.store offset=516
                      br 5 (;@4;)
                    end
                    local.get 3
                    i32.const 2
                    i32.store offset=512
                    local.get 3
                    i32.const 20
                    i32.store offset=516
                    br 4 (;@4;)
                  end
                  local.get 3
                  i32.const 1
                  i32.store offset=512
                  local.get 3
                  i32.const 36
                  i32.store offset=516
                  i32.const 8496
                  local.set 4
                  br 3 (;@4;)
                end
                local.get 3
                i32.const 1
                i32.store offset=512
                local.get 3
                i32.const 32
                i32.store offset=516
                i32.const 17472
                local.set 4
                br 2 (;@4;)
              end
              local.get 8
              i32.const 261
              i32.store offset=4
              local.get 8
              i32.const 43319
              i32.store
              i32.const 123648
              local.get 8
              call $fn_231
              unreachable
            end
            local.get 3
            i32.const 20
            i32.store offset=516
          end
          local.get 8
          i32.const 16
          i32.add
          global.set 0
          local.get 3
          local.get 4
          i32.store16 offset=508
          local.get 3
          i32.const 0
          i32.store8 offset=504
          local.get 3
          i32.const 0
          i32.store8 offset=372
          local.get 3
          i32.const 12816
          i32.store16 offset=370
          block  ;; label = @4
            local.get 10
            if  ;; label = @5
              local.get 3
              i32.const 372
              i32.add
              local.get 1
              i32.load offset=8
              local.get 1
              i32.load offset=20
              local.get 0
              i32.load offset=8
              local.get 0
              i32.load offset=20
              call $fn_428
              drop
              local.get 3
              i32.const 1
              i32.store8 offset=504
              br 1 (;@4;)
            end
            local.get 3
            i32.load16_u offset=520
            local.set 9
            i32.const 4
            local.set 6
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.load16_u offset=508
                  local.tee 8
                  i32.const 15
                  i32.and
                  local.tee 5
                  i32.const 4
                  i32.sub
                  br_table 2 (;@5;) 1 (;@6;) 0 (;@7;)
                end
                local.get 9
                local.get 5
                i32.const 2
                i32.shl
                i32.shr_u
                i32.const 15
                i32.and
                local.set 6
                br 1 (;@5;)
              end
              i32.const 5
              local.set 6
            end
            i32.const 64
            local.set 12
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.const 4
                  i32.shr_u
                  i32.const 15
                  i32.and
                  local.tee 5
                  i32.const 4
                  i32.sub
                  br_table 2 (;@5;) 0 (;@7;) 1 (;@6;)
                end
                i32.const 80
                local.set 12
                br 1 (;@5;)
              end
              local.get 9
              local.get 5
              i32.const 2
              i32.shl
              i32.shr_u
              i32.const 4
              i32.shl
              i32.const 240
              i32.and
              local.set 12
            end
            i32.const 1024
            local.set 13
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.const 8
                  i32.shr_u
                  i32.const 15
                  i32.and
                  local.tee 5
                  i32.const 4
                  i32.sub
                  br_table 2 (;@5;) 0 (;@7;) 1 (;@6;)
                end
                i32.const 1280
                local.set 13
                br 1 (;@5;)
              end
              local.get 9
              local.get 5
              i32.const 2
              i32.shl
              i32.shr_u
              i32.const 8
              i32.shl
              i32.const 3840
              i32.and
              local.set 13
            end
            i32.const 16384
            local.set 4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.const 12
                  i32.shr_u
                  local.tee 5
                  i32.const 4
                  i32.sub
                  br_table 2 (;@5;) 0 (;@7;) 1 (;@6;)
                end
                i32.const 20480
                local.set 4
                br 1 (;@5;)
              end
              local.get 9
              local.get 5
              i32.const 2
              i32.shl
              i32.shr_u
              i32.const 12
              i32.shl
              local.set 4
            end
            local.get 3
            local.get 6
            local.get 12
            i32.or
            local.get 13
            i32.or
            local.get 4
            i32.or
            i32.store16 offset=370
          end
          local.get 1
          i32.load offset=28
          local.set 5
          local.get 3
          local.get 1
          i32.load
          local.tee 8
          i32.store offset=360
          local.get 3
          local.get 1
          i32.load offset=4
          local.tee 4
          local.get 7
          i32.div_u
          i32.store offset=364
          local.get 3
          local.get 0
          i32.load
          i32.store offset=352
          local.get 3
          local.get 0
          i32.load offset=4
          local.get 11
          i32.div_u
          i32.store offset=356
          block (result i32)  ;; label = @4
            local.get 2
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.set 4
              local.get 5
              br 1 (;@4;)
            end
            local.get 3
            local.get 8
            local.get 4
            local.get 5
            i32.const 1
            i32.sub
            i32.mul
            i32.add
            i32.store offset=360
            local.get 5
            local.set 4
            i32.const 1
          end
          local.set 7
          local.get 3
          i32.load offset=512
          local.set 13
          local.get 3
          i32.load8_u offset=522
          local.set 11
          local.get 3
          i32.load8_u offset=510
          local.set 9
          local.get 3
          i32.const 24
          i32.add
          local.tee 2
          local.get 2
          i32.const 312
          i32.add
          local.tee 5
          i32.store
          local.get 2
          i64.const 17179869184
          i64.store offset=48 align=4
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=4 align=4
          local.get 2
          local.get 2
          i32.const 20
          i32.add
          i32.store offset=44
          local.get 5
          local.get 2
          i32.const 56
          i32.add
          i32.const 256
          i32.const 256
          call $fn_375
          drop
          local.get 2
          local.get 3
          i32.load offset=524
          local.get 3
          i32.const 360
          i32.add
          call $via_image_encode_to_bytes_227
          local.get 11
          local.get 10
          local.get 13
          i32.const 0
          i32.ne
          i32.or
          local.tee 8
          local.get 9
          local.get 11
          i32.and
          i32.const 1
          i32.xor
          i32.or
          local.tee 5
          i32.and
          local.set 11
          local.get 5
          local.get 9
          i32.and
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                br_if 0 (;@6;)
                local.get 11
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                local.get 3
                i32.const 370
                i32.add
                local.set 6
                local.get 5
                i32.const 1
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                local.get 3
                i32.const 520
                i32.add
                local.get 2
                call $fn_2217
                br 1 (;@5;)
              end
              local.get 3
              i32.const 520
              i32.add
              local.get 2
              call $fn_2217
              local.get 11
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const 126576
              call $via_image_encode_to_bytes_1253
            end
            local.get 10
            if  ;; label = @5
              local.get 3
              i32.const 372
              i32.add
              local.get 2
              call $via_image_encode_to_bytes_983
            end
            i32.const 44
            local.set 10
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 13
                  i32.const 1
                  i32.sub
                  br_table 1 (;@6;) 0 (;@7;) 2 (;@5;)
                end
                i32.const 43
                local.set 10
              end
              local.get 2
              local.get 10
              i32.const 0
              call $via_image_encode_to_bytes_227
            end
            local.get 3
            i32.const 508
            i32.add
            local.set 6
            local.get 5
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 128464
            call $via_image_encode_to_bytes_1253
          end
          local.get 6
          local.get 2
          call $fn_2217
          local.get 2
          local.get 3
          i32.load offset=516
          local.get 3
          i32.const 352
          i32.add
          call $via_image_encode_to_bytes_227
          local.get 3
          local.get 2
          call $fn_1815
          local.get 4
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            i32.const 0
            local.set 6
            loop  ;; label = @5
              local.get 1
              i32.load offset=24
              local.set 5
              local.get 3
              i32.const 0
              i32.store offset=540
              local.get 3
              i32.const 0
              i32.store offset=536
              local.get 3
              local.get 5
              i32.store offset=532
              local.get 3
              local.get 7
              i32.store offset=528
              local.get 3
              i32.load offset=16
              local.tee 5
              i32.eqz
              br_if 4 (;@1;)
              local.get 5
              local.get 3
              i32.const 540
              i32.add
              local.get 3
              i32.const 536
              i32.add
              local.get 3
              i32.const 532
              i32.add
              local.get 3
              i32.const 528
              i32.add
              local.get 5
              i32.load
              i32.load offset=24
              call_indirect (type 9)
              local.get 3
              local.get 3
              i32.load offset=360
              local.get 1
              i32.load offset=4
              i32.sub
              i32.store offset=360
              local.get 3
              local.get 3
              i32.load offset=352
              local.get 0
              i32.load offset=4
              i32.add
              i32.store offset=352
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 3
            local.get 3
            i32.load offset=16
            local.tee 1
            i32.eq
            if (result i32)  ;; label = @5
              i32.const 16
            else
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
              i32.const 20
            end
            local.set 0
            local.get 1
            local.get 1
            i32.load
            local.get 0
            i32.add
            i32.load
            call_indirect (type 0)
          end
          local.get 2
          i32.const 312
          i32.add
          call $fn_280
          drop
          local.get 2
          i32.load8_u offset=52
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 2
            i32.load offset=44
            call $free_if_nonzero_208
          end
        end
        i32.const 1
        local.set 12
      end
      local.get 3
      i32.const 544
      i32.add
      global.set 0
      local.get 12
      return
    end
    call $fn_237
    unreachable)
  ;; Function 1422
  ;; Public source: GrImageInfo::operator=(GrImageInfo&&) | src/gpu/ganesh/GrImageInfo.cpp | match: exact
  (func $fn_1422 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_2204
    local.get 0
    local.get 1
    i64.load offset=16 align=4
    i64.store offset=16 align=4)
  ;; Function 1423
  ;; Public source: GrGLSLShaderBuilder::addFeature(unsigned int, char const*) | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: exact
  (func $fn_1423 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=256
      local.get 1
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=88
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=84
        local.get 3
        local.get 2
        i32.store
        i32.const 118026
        local.get 3
        call $fn_291
        local.get 0
        local.get 0
        i32.load offset=256
        local.get 1
        i32.or
        i32.store offset=256
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 1424
  ;; Public source: GrPorterDuffXPFactory::SimpleSrcOverXP() | src/gpu/ganesh/effects/GrPorterDuffXferProcessor.cpp | match: likely
  (func $fn_1424 (type 19) (result i32)
    (local i32)
    block  ;; label = @1
      i32.const 1868424
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868424
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868420
      i32.const 859164
      i32.load
      i32.store
      i32.const 1868424
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      i32.const 1868448
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1868448
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1868420
      i32.load
      local.set 0
      i32.const 1868436
      i32.const 1
      i32.store
      i32.const 1868432
      i32.const 51
      i32.store
      i32.const 1868440
      i32.const 0
      i32.store8
      i32.const 1868441
      i32.const 0
      i32.store8
      i32.const 1868428
      i32.const 1836372
      i32.store
      i32.const 1868444
      local.get 0
      i32.store
      i32.const 1868428
      i32.const 1836596
      i32.store
      i32.const 1868448
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1868428)
  ;; Function 1425
  ;; Public source: GrSurfaceProxyView::mipmapped() const | src/gpu/ganesh/GrSurfaceProxyView.cpp | match: exact
  (func $fn_1425 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=12
      call_indirect (type 1)
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_595
      local.set 1
    end
    local.get 1)
  ;; Function 1426
  ;; Public source: GrGeometryProcessor::AttributeSet::begin() const | src/gpu/ganesh/GrGeometryProcessor.cpp | match: exact
  (func $fn_1426 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 2
        i32.load8_u offset=8
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 2
          i32.load8_u offset=24
          local.get 2
          i32.const 16
          i32.add
          local.tee 3
          local.set 2
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 3
      i32.store
    end)
  ;; Function 1427
  ;; Public source: skgpu::GetApproxSize(SkISize) | src/gpu/SkBackingFit.cpp | match: exact
  (func $fn_1427 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      i32.const 16
      local.get 1
      i32.load
      local.tee 4
      local.get 4
      i32.const 16
      i32.le_s
      select
      local.tee 3
      local.get 3
      i32.const 1
      i32.sub
      local.tee 2
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      i32.const 32
      local.get 2
      i32.clz
      i32.sub
      i32.shl
      local.set 2
      local.get 4
      i32.const 1025
      i32.lt_s
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.const 1
      i32.shr_s
      local.get 2
      i32.const 2
      i32.shr_s
      i32.add
      local.tee 2
      local.get 2
      local.get 3
      i32.lt_s
      select
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store
    local.get 0
    i32.const 16
    local.get 1
    i32.load offset=4
    local.tee 1
    local.get 1
    i32.const 16
    i32.le_s
    select
    local.tee 3
    local.get 3
    i32.const 1
    i32.sub
    local.tee 2
    i32.and
    if (result i32)  ;; label = @1
      i32.const 1
      i32.const 32
      local.get 2
      i32.clz
      i32.sub
      i32.shl
      local.set 2
      local.get 1
      i32.const 1025
      i32.lt_s
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.store offset=4
        return
      end
      local.get 2
      local.get 2
      i32.const 1
      i32.shr_s
      local.get 2
      i32.const 2
      i32.shr_s
      i32.add
      local.tee 1
      local.get 1
      local.get 3
      i32.lt_s
      select
    else
      local.get 3
    end
    i32.store offset=4)
  ;; Function 1428
  (func $fn_1428 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=80
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load
        call_indirect (type 1)
        drop
      end
      local.get 0
      i32.const 0
      i32.store8 offset=80
      local.get 0
      local.get 1
      i32.load offset=88
      i32.store offset=88
      local.get 0
      local.get 1
      i32.load offset=92
      i32.store offset=92
      local.get 0
      local.get 1
      i32.load8_u offset=96
      local.tee 2
      i32.store8 offset=96
      local.get 2
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
    end)
  ;; Function 1429
  ;; Initial table slot: 6732, 6739, 6747, 6758, 6759, 6774, 6786
  (func $fn_1429 (type 11) (param i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 0
    i32.load
    call_indirect (type 9))
  ;; Function 1430
  ;; Public source: hb_vector_t<graph::graph_t::vertex_t, false>::resize_full(int, bool, bool) | third_party/externals/harfbuzz/src/graph/gsubgpos-context.cc (shared by several files) | match: close
  (func $fn_1430 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 2
    i32.const 0
    i32.ge_s
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 0
      local.get 1
      i32.const 0
      i32.gt_s
      select
      local.set 3
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.le_s
        br_if 0 (;@2;)
        local.get 2
        local.set 1
        loop  ;; label = @3
          local.get 3
          local.get 1
          local.get 1
          i32.const 1
          i32.shr_u
          i32.add
          i32.const 8
          i32.add
          local.tee 1
          i32.gt_u
          br_if 0 (;@3;)
        end
        block  ;; label = @3
          local.get 1
          i32.const 38347922
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_3982
            local.set 2
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            br_if 1 (;@3;)
            local.get 1
            local.get 0
            i32.load
            local.tee 2
            i32.le_u
            br_if 2 (;@2;)
          end
          local.get 0
          local.get 2
          i32.const -1
          i32.xor
          i32.store
          i32.const 0
          return
        end
        local.get 0
        local.get 1
        i32.store
        local.get 0
        local.get 2
        i32.store offset=8
      end
      block  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.gt_u
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.load offset=8
            local.get 1
            i32.const 112
            i32.mul
            i32.add
            local.tee 1
            i32.const 0
            i32.const 96
            memory.fill
            local.get 1
            i32.const -1
            i32.store offset=68
            local.get 1
            i32.const 1
            i32.atomic.store offset=76
            local.get 1
            i32.const 1
            i32.atomic.store8 offset=80
            local.get 1
            i32.const 0
            i32.atomic.store offset=84
            local.get 1
            i32.const 1
            i32.store8 offset=88
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=90 align=2
            local.get 1
            i64.const 0
            i64.store offset=104 align=2
            local.get 0
            local.get 0
            i32.load offset=4
            i32.const 1
            i32.add
            local.tee 1
            i32.store offset=4
            local.get 1
            local.get 3
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.le_u
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.sub
        local.set 2
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const 112
        i32.mul
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 112
          i32.sub
          call $fn_2867
          local.set 1
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 3
      i32.store offset=4
      i32.const 1
    else
      i32.const 0
    end)
  ;; Function 1431
  ;; Public source: hb_vector_t<CFF::parsed_cs_str_t, false>::resize_full(int, bool, bool) | third_party/externals/harfbuzz/src/hb-subset-cff1.cc (shared by several files) | match: exact
  (func $fn_1431 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 1
      i32.const 0
      local.get 1
      i32.const 0
      i32.gt_s
      select
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 4
            local.get 0
            i32.load offset=4
            local.tee 1
            local.get 1
            local.get 4
            i32.lt_u
            select
            local.tee 1
            local.get 3
            i32.gt_u
            br_if 1 (;@3;)
            local.get 1
            local.get 3
            i32.const 2
            i32.shr_u
            i32.lt_u
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 1
          local.get 3
          i32.le_s
          br_if 1 (;@2;)
          local.get 3
          local.set 1
          loop  ;; label = @4
            local.get 4
            local.get 1
            local.get 1
            i32.const 1
            i32.shr_u
            i32.add
            i32.const 8
            i32.add
            local.tee 1
            i32.gt_u
            br_if 0 (;@4;)
          end
        end
        block  ;; label = @3
          local.get 1
          i32.const 134217727
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_2878
            local.set 2
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            br_if 1 (;@3;)
            local.get 1
            local.get 0
            i32.load
            local.tee 3
            i32.le_u
            br_if 2 (;@2;)
          end
          local.get 0
          local.get 3
          i32.const -1
          i32.xor
          i32.store
          return
        end
        local.get 0
        local.get 1
        i32.store
        local.get 0
        local.get 2
        i32.store offset=8
      end
      block  ;; label = @2
        local.get 4
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.gt_u
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.load offset=8
            local.get 1
            i32.const 5
            i32.shl
            i32.add
            local.tee 1
            i64.const 0
            i64.store offset=24
            local.get 1
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=8
            local.get 1
            local.get 1
            i32.load8_u offset=16
            i32.const 228
            i32.and
            i32.store8 offset=16
            local.get 0
            local.get 0
            i32.load offset=4
            i32.const 1
            i32.add
            local.tee 1
            i32.store offset=4
            local.get 1
            local.get 4
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        local.get 4
        i32.le_u
        br_if 0 (;@2;)
        local.get 1
        local.get 4
        i32.sub
        local.set 2
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const 5
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 28
          i32.sub
          local.tee 3
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 24
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 20
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 24
          i32.sub
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store
          local.get 1
          i32.const 20
          i32.sub
          i32.const 0
          i32.store
          local.get 1
          i32.const 32
          i32.sub
          local.set 1
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 4
      i32.store offset=4
    end)
  ;; Function 1432
  ;; Public source: hb_vector_t<CFF::cs_command_t, false>::_malloc_move(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-cff2.cc | match: exact
  (func $fn_1432 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load
          i32.const 1
          i32.sub
          i32.const -2
          i32.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 28
        i32.mul
        call $malloc
        local.tee 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 0
        i32.load offset=4
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 5
            i32.const 28
            i32.mul
            local.tee 1
            i32.add
            local.tee 2
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 2
            i32.const 65535
            i32.store offset=24
            local.get 2
            i64.const 0
            i64.store offset=16 align=4
            local.get 2
            local.get 0
            i32.load offset=8
            local.get 1
            i32.add
            local.tee 1
            i32.load
            i32.store
            local.get 1
            i32.const 0
            i32.store
            local.get 2
            i32.load offset=4
            local.set 3
            local.get 2
            local.get 1
            i32.load offset=4
            i32.store offset=4
            local.get 1
            local.get 3
            i32.store offset=4
            local.get 2
            local.get 1
            i32.load offset=8
            i32.store offset=8
            local.get 1
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.load offset=12
            local.set 3
            local.get 2
            local.get 1
            i32.load offset=12
            i32.store offset=12
            local.get 1
            local.get 3
            i32.store offset=12
            local.get 2
            local.get 1
            i32.load offset=16
            i32.store offset=16
            local.get 2
            local.get 1
            i32.load offset=20
            i32.store offset=20
            local.get 1
            i32.const 0
            i32.store offset=20
            local.get 2
            local.get 1
            i32.load offset=24
            i32.store offset=24
            local.get 1
            i32.load offset=12
            i32.const 1
            i32.sub
            i32.const -3
            i32.le_u
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=16
              i32.const 0
              call $free
            end
            local.get 1
            i32.const 0
            i32.store offset=20
            local.get 1
            i64.const 0
            i64.store offset=12 align=4
            local.get 1
            i32.load
            i32.const 1
            i32.sub
            i32.const -3
            i32.le_u
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=4
              local.get 1
              i32.load offset=8
              call $free
            end
            local.get 1
            i32.const 0
            i32.store offset=8
            local.get 1
            i64.const 0
            i64.store align=4
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 0
            i32.load offset=4
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load
        i32.const 1
        i32.sub
        i32.const -2
        i32.ge_u
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      call $free
    end
    local.get 4)
  ;; Function 1433
  ;; Public source: hb_map_iter_t<hb_filter_iter_t<hb_map_iter_t<hb_bit_set_invertible_t::iter_t, OT::Layout::GSUB_impl::SingleSubstFormat1_3<OT::Layout::SmallTypes>::subset(hb_subset_context_t*) const::'lambda'(unsigned int), (hb_function_sortedness_t)1, (void*)0>, hb_set_t const&, $_8 const&, (void*)0>, OT::Layout::GSUB_impl::SingleSubstFormat1_3<OT::Layout::SmallTypes>::subset(hb_subset_context_t*) const::'lambda'(hb_pair_t<unsigned int, unsigned int>), (hb_function_sortedness_t)1, (void*)0>::__item__() const | third_party/externals/harfbuzz/src/hb-subset-table-layout.cc | match: exact
  (func $fn_1433 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 1
      i32.load offset=28
      local.tee 5
      i32.load offset=32
      local.tee 3
      i32.eqz
      if  ;; label = @2
        i32.const 810708
        local.tee 4
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=16
      local.get 1
      i32.load offset=4
      local.tee 4
      local.get 1
      i32.load offset=12
      i32.add
      i32.and
      local.set 7
      block (result i32)  ;; label = @2
        i32.const 810708
        local.get 3
        local.get 4
        i32.const 506952113
        i32.mul
        i32.const 1073741823
        i32.and
        local.get 5
        i32.load offset=28
        local.tee 8
        i32.rem_u
        local.tee 1
        i32.const 12
        i32.mul
        i32.add
        local.tee 2
        i32.load offset=4
        local.tee 6
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        drop
        block  ;; label = @3
          local.get 4
          local.get 2
          i32.load
          i32.ne
          if  ;; label = @4
            local.get 5
            i32.load offset=24
            local.set 9
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 3
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 1
              i32.add
              local.get 9
              i32.and
              local.tee 1
              i32.const 12
              i32.mul
              i32.add
              local.tee 10
              i32.load offset=4
              local.tee 6
              i32.const 2
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 10
              i32.load
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          i32.const 8
          i32.add
          i32.const 810708
          local.get 6
          i32.const 1
          i32.and
          select
          br 1 (;@2;)
        end
        i32.const 810708
      end
      local.set 4
      i32.const 810708
      local.get 3
      local.get 7
      i32.const 506952113
      i32.mul
      i32.const 1073741823
      i32.and
      local.get 8
      i32.rem_u
      local.tee 1
      i32.const 12
      i32.mul
      i32.add
      local.tee 2
      i32.load offset=4
      local.tee 6
      i32.const 2
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      drop
      block  ;; label = @2
        local.get 7
        local.get 2
        i32.load
        i32.ne
        if  ;; label = @3
          local.get 5
          i32.load offset=24
          local.set 5
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 1
            i32.add
            local.get 5
            i32.and
            local.tee 1
            i32.const 12
            i32.mul
            i32.add
            local.tee 8
            i32.load offset=4
            local.tee 6
            i32.const 2
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 8
            i32.load
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 1
        i32.const 12
        i32.mul
        i32.add
        i32.const 8
        i32.add
        i32.const 810708
        local.get 6
        i32.const 1
        i32.and
        select
        br 1 (;@1;)
      end
      i32.const 810708
    end
    local.set 1
    local.get 4
    i32.load
    local.set 3
    local.get 0
    local.get 1
    i32.load
    i32.store offset=4
    local.get 0
    local.get 3
    i32.store)
  ;; Function 1434
  ;; Public source: hb_vector_t<OT::tuple_delta_t, false>::alloc(unsigned int, bool) | third_party/externals/harfbuzz/src/hb-subset-table-color.cc (shared by several files) | match: exact
  (func $fn_1434 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 1
      local.get 3
      i32.le_u
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 3
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 2
        local.get 2
        i32.const 1
        i32.shr_u
        i32.add
        i32.const 8
        i32.add
        local.tee 2
        i32.gt_u
        br_if 0 (;@2;)
      end
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 35791395
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const -1
          i32.xor
          local.set 2
          i32.const 0
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              local.get 3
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
            local.set 1
            block  ;; label = @5
              local.get 3
              if (result i32)  ;; label = @6
                local.get 1
              else
                local.get 1
                br_if 1 (;@5;)
                i32.const 0
              end
              local.get 2
              i32.const 120
              i32.mul
              call $fn_229
              local.tee 1
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 120
            i32.mul
            call $malloc
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            i32.const 120
            i32.mul
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.load offset=8
            local.get 3
            memory.copy
          end
          local.get 0
          local.get 1
          i32.store offset=8
          i32.const 1
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.tee 1
        local.get 2
        i32.ge_u
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 1
        i32.const -1
        i32.xor
        local.set 2
        i32.const 0
      end
      local.set 4
      local.get 0
      local.get 2
      i32.store
    end
    local.get 4)
  ;; Function 1435
  (func $fn_1435 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const -57005
    i32.atomic.store offset=48
    local.get 0
    i32.atomic.load offset=56
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 24
      i32.add
      local.get 1
      call $via_font_collection_clear_caches_258
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.atomic.store offset=56
    end
    local.get 0
    i32.load offset=80
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $free
      local.get 0
      i32.const 0
      i32.store offset=80
    end
    local.get 0
    i64.const 0
    i64.store offset=64 align=4
    local.get 0
    i32.const 12
    i32.add
    call $fn_2266
    local.get 0
    i32.load
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 1
        i32.const 120
        i32.mul
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 120
          i32.sub
          call $fn_1001
          local.set 2
          local.get 1
          i32.const 1
          i32.sub
          local.tee 1
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load offset=8
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0)
  ;; Function 1436
  ;; Public source: OT::MathValueRecord::sanitize(hb_sanitize_context_t*, void const*) const | third_party/externals/harfbuzz/src/hb-ot-math.cc (shared by several files) | match: close
  (func $fn_1436 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 3
      local.get 0
      local.get 1
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 5
      local.get 0
      i32.sub
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.const 2
      i32.add
      local.tee 0
      local.get 4
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 5
      local.get 0
      i32.sub
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      i32.const 1
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load16_u align=1
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        local.tee 4
        local.get 2
        local.get 0
        i32.const 8
        i32.shl
        local.get 0
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
        local.tee 0
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.load offset=4
        local.tee 5
        i32.sub
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=8
        local.tee 6
        local.get 2
        i32.sub
        i32.const 2
        i32.lt_u
        br_if 1 (;@1;)
        local.get 2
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
        local.tee 7
        i32.const 1
        i32.sub
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 7
          i32.const 32768
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          local.get 5
          i32.sub
          local.get 4
          i32.le_u
          local.get 6
          local.get 0
          i32.sub
          i32.const 5
          i32.gt_u
          i32.and
          return
        end
        local.get 4
        local.get 0
        local.get 5
        i32.sub
        i32.lt_u
        br_if 1 (;@1;)
        i32.const 6
        local.set 2
        local.get 6
        local.get 0
        i32.sub
        local.tee 4
        i32.const 6
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 5
        i32.const 65535
        i32.and
        local.get 0
        i32.load16_u align=1
        local.tee 0
        i32.const 8
        i32.shl
        local.get 0
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 0
        i32.const 65535
        i32.and
        i32.ge_u
        if  ;; label = @3
          i32.const 0
          local.set 3
          local.get 4
          local.get 5
          local.get 0
          i32.sub
          i32.const 65535
          i32.and
          i32.const 4
          local.get 7
          i32.sub
          i32.shr_u
          i32.const 1
          i32.shl
          i32.const 8
          i32.add
          local.tee 2
          i32.lt_u
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load offset=16
        local.get 2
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
  ;; Function 1437
  (func $fn_1437 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 3
    local.get 1
    i32.sub
    local.tee 6
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.get 3
      i32.const 48
      i32.mul
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 2
        i32.const 12
        i32.sub
        local.tee 3
        i32.load
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          i32.const 0
          i32.store
          local.get 2
          i32.const 4
          i32.sub
          i32.load
          call $free
        end
        local.get 2
        i32.const 8
        i32.sub
        i32.const 0
        i32.store
        local.get 3
        i32.const 0
        i32.store
        local.get 2
        i32.const 4
        i32.sub
        i32.const 0
        i32.store
        local.get 2
        i32.const 48
        i32.sub
        local.tee 3
        i32.const -57005
        i32.atomic.store
        local.get 2
        i32.const 40
        i32.sub
        local.tee 5
        i32.atomic.load
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 24
          i32.add
          local.get 4
          call $via_font_collection_clear_caches_258
          local.get 4
          call $free
          local.get 5
          i32.const 0
          i32.atomic.store
        end
        local.get 2
        i32.const 16
        i32.sub
        local.tee 4
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          call $free
          local.get 4
          i32.const 0
          i32.store
        end
        local.get 2
        i32.const 32
        i32.sub
        i64.const 0
        i64.store align=4
        local.get 3
        local.set 2
        local.get 6
        i32.const 1
        i32.sub
        local.tee 6
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 1
    i32.store offset=4)
  ;; Function 1438
  ;; Public source: bool hb_hashmap_t<unsigned int, Triple, false>::set_with_hash<unsigned int const&, Triple>(unsigned int const&, unsigned int, Triple&&, bool) | third_party/externals/harfbuzz/src/hb-subset-input.cc (shared by several files) | match: exact
  (func $fn_1438 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=12
    i32.const 1
    i32.ne
    if  ;; label = @1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.get 0
      i32.load offset=20
      local.tee 4
      i32.const 1
      i32.shr_u
      local.get 4
      i32.add
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        call $fn_2860
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.tee 5
      local.get 2
      i32.const 1073741823
      i32.and
      local.tee 9
      local.get 0
      i32.load offset=28
      i32.rem_u
      local.tee 2
      i32.const 5
      i32.shl
      i32.add
      local.tee 6
      i32.load offset=4
      local.tee 7
      i32.const 2
      i32.and
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=24
        local.set 10
        local.get 1
        i32.load
        local.set 11
        i32.const -1
        local.set 4
        loop  ;; label = @3
          local.get 6
          i32.load
          local.get 11
          i32.ne
          if  ;; label = @4
            local.get 4
            local.get 4
            local.get 2
            local.get 4
            i32.const -1
            i32.ne
            select
            local.get 7
            i32.const 1
            i32.and
            select
            local.set 4
            local.get 5
            local.get 10
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 2
            i32.add
            i32.and
            local.tee 2
            i32.const 5
            i32.shl
            i32.add
            local.tee 6
            i32.load offset=4
            local.tee 7
            i32.const 2
            i32.and
            br_if 1 (;@3;)
          end
        end
        local.get 2
        local.get 4
        local.get 4
        i32.const -1
        i32.eq
        select
      else
        local.get 2
      end
      i32.const 5
      i32.shl
      local.get 5
      i32.add
      local.tee 2
      i32.load8_u offset=4
      i32.const 2
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=20
        i32.const 1
        i32.sub
        i32.store offset=20
        local.get 0
        local.get 0
        i32.load offset=16
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.and
        i32.sub
        i32.store offset=16
      end
      local.get 2
      local.get 1
      i32.load
      i32.store
      local.get 2
      local.get 3
      i64.load
      i64.store offset=8
      local.get 2
      local.get 3
      v128.load offset=8 align=8
      v128.store offset=16 align=8
      local.get 2
      local.get 9
      i32.const 2
      i32.shl
      i32.const 3
      i32.or
      i32.store offset=4
      local.get 0
      local.get 0
      i32.load offset=20
      i32.const 1
      i32.add
      local.tee 1
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load offset=16
      i32.const 1
      i32.add
      i32.store offset=16
      local.get 8
      local.get 0
      i32.load16_u offset=14
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 2
      local.get 1
      i32.const 3
      i32.shl
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.const 8
      i32.sub
      call $fn_2860
      drop
    end)
  ;; Function 1439
  ;; Public source: CFF::cff_subset_accelerator_t::~cff_subset_accelerator_t() | third_party/externals/harfbuzz/src/hb-subset-plan.cc (shared by several files) | match: close
  (func $fn_1439 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=40
    call $via_font_collection_clear_caches_210
    local.get 0
    i32.atomic.load offset=36
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.load
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 1
        i32.load offset=8
        call $free
      end
      local.get 1
      i32.const 0
      i32.store offset=8
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 1
      call $free
    end
    local.get 0
    i32.const 24
    i32.add
    call $fn_4134
    local.get 0
    i32.load offset=12
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=20
        local.get 2
        i32.const 5
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 28
          i32.sub
          local.tee 3
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 24
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 20
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 24
          i32.sub
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store
          local.get 1
          i32.const 20
          i32.sub
          i32.const 0
          i32.store
          local.get 1
          i32.const 32
          i32.sub
          local.set 1
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 0
      i32.load offset=20
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    i32.load
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 2
        i32.const 5
        i32.shl
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 28
          i32.sub
          local.tee 3
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 24
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i32.const 20
            i32.sub
            i32.load
            call $free
          end
          local.get 1
          i32.const 24
          i32.sub
          i32.const 0
          i32.store
          local.get 3
          i32.const 0
          i32.store
          local.get 1
          i32.const 20
          i32.sub
          i32.const 0
          i32.store
          local.get 1
          i32.const 32
          i32.sub
          local.set 1
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load offset=8
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0)
  ;; Function 1440
  (func $fn_1440 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 4
    i32.load
    local.tee 6
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        local.get 4
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      local.get 1
      i32.store
      return
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      call $fn_218
      local.set 7
    end
    local.get 3
    if  ;; label = @1
      local.get 3
      call $fn_218
      local.set 8
    end
    local.get 6
    i32.const 1
    i32.and
    local.set 11
    local.get 4
    i32.const 8
    i32.add
    local.set 10
    block  ;; label = @1
      local.get 6
      i32.const 1
      i32.eq
      if  ;; label = @2
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      local.get 10
      i32.const 1
      i32.add
      local.set 12
      local.get 6
      i32.const -2
      i32.and
      local.set 13
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.const 4
        i32.add
        local.get 4
        i32.const 3
        i32.add
        local.get 4
        local.get 5
        local.get 10
        i32.add
        i32.load8_u
        local.tee 4
        i32.const 60
        i32.eq
        select
        local.get 4
        i32.const 38
        i32.eq
        select
        local.tee 4
        i32.const 4
        i32.add
        local.get 4
        i32.const 3
        i32.add
        local.get 4
        local.get 5
        local.get 12
        i32.add
        i32.load8_u
        local.tee 4
        i32.const 60
        i32.eq
        select
        local.get 4
        i32.const 38
        i32.eq
        select
        local.set 4
        local.get 5
        i32.const 2
        i32.add
        local.set 5
        local.get 9
        i32.const 2
        i32.add
        local.tee 9
        local.get 13
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 11
    if (result i32)  ;; label = @1
      local.get 4
      i32.const 4
      i32.add
      local.get 4
      i32.const 3
      i32.add
      local.get 4
      local.get 5
      local.get 10
      i32.add
      i32.load8_u
      local.tee 0
      i32.const 60
      i32.eq
      select
      local.get 0
      i32.const 38
      i32.eq
      select
    else
      local.get 4
    end
    local.get 6
    local.get 7
    i32.add
    local.get 8
    i32.add
    i32.add
    call $via_image_encode_to_bytes_2124
    call $fn_364
    local.set 4
    local.get 2
    if  ;; label = @1
      local.get 4
      local.get 2
      local.get 7
      call $fn_1576
      local.get 7
      i32.add
      local.set 4
    end
    local.get 1
    i32.load
    local.tee 9
    i32.load
    if  ;; label = @1
      i32.const 0
      local.set 5
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 5
            local.get 9
            i32.add
            i32.load8_u offset=8
            local.tee 0
            i32.const 60
            i32.ne
            if  ;; label = @5
              local.get 0
              i32.const 38
              i32.ne
              br_if 1 (;@4;)
              local.get 4
              i32.const 84968
              i32.load align=1
              i32.store align=1
              local.get 4
              i32.const 84972
              i32.load8_u
              i32.store8 offset=4
              local.get 4
              i32.const 5
              i32.add
              br 2 (;@3;)
            end
            local.get 4
            i32.const 997485606
            i32.store align=1
            local.get 4
            i32.const 4
            i32.add
            br 1 (;@3;)
          end
          local.get 4
          local.get 0
          i32.store8
          local.get 4
          i32.const 1
          i32.add
        end
        local.set 4
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 1
        i32.load
        local.tee 9
        i32.load
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 3
    if (result i32)  ;; label = @1
      local.get 4
      local.get 3
      local.get 8
      call $fn_1576
      local.get 8
      i32.add
    else
      local.get 4
    end
    i32.const 0
    i32.store8)
  ;; Function 1441
  ;; Public source: SkPDFDict::insertName(char const*, SkString) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_1441 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 6
    i32.store8 offset=24
    local.get 3
    local.get 1
    i32.store offset=20
    local.get 3
    i32.const 12
    i32.add
    local.get 3
    i32.const 28
    i32.add
    local.get 3
    i32.const 8
    i32.add
    local.get 2
    call $fn_234
    local.tee 4
    call $fn_234
    local.tee 2
    call $fn_234
    local.tee 1
    i32.const 9
    i32.store8 offset=4
    local.get 2
    call $fn_209
    drop
    local.get 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.const 20
        i32.add
        local.get 1
        call $fn_773
        i32.const 16
        i32.add
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 3
      i32.const 20
      i32.add
      local.get 1
      call $fn_807
    end
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=4
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 1
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 1
      i32.load
      local.set 0
      local.get 1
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
    local.get 4
    call $fn_209
    drop
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.load8_u offset=24
          i32.const 9
          i32.sub
          br_table 0 (;@3;) 0 (;@3;) 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 3
        i32.const 20
        i32.add
        call $fn_209
        drop
        br 1 (;@1;)
      end
      local.get 3
      i32.load offset=20
      local.set 0
      local.get 3
      i32.const 0
      i32.store offset=20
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
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1442
  ;; Public source: SkPDFUtils::PaintPath(SkPaint::Style, SkPathFillType, SkWStream*) | src/pdf/SkPDFUtils.cpp | match: exact
  (func $fn_1442 (type 4) (param i32 i32 i32)
    (local i32 i32)
    i32.const 72629
    local.set 3
    i32.const 58004
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              br_table 1 (;@4;) 3 (;@2;) 0 (;@5;) 2 (;@3;)
            end
            i32.const 79628
            local.set 4
          end
          local.get 2
          local.get 4
          i32.const 1
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 1
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          i32.const 108471
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        i32.const 108471
        local.set 3
      end
      local.get 2
      local.get 3
      i32.const 1
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
    end
    local.get 2
    i32.const 126299
    i32.const 1
    local.get 2
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop)
  ;; Function 1443
  ;; Public source: SkOpSegment::addT(double) | src/pathops/SkOpSegment.cpp | match: exact
  (func $fn_1443 (type 90) (param i32 f64) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 8
    i32.add
    local.tee 3
    local.get 0
    i32.load offset=164
    local.get 0
    f32.load offset=184
    local.get 1
    local.get 0
    i32.load offset=196
    i32.const 2
    i32.shl
    i32.const 1833220
    i32.add
    i32.load
    call_indirect (type 27)
    local.get 0
    local.get 1
    local.get 3
    call $fn_2303
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1444
  ;; Public source: std::__2::__tree<std::__2::__value_type<unsigned long, skia::textlayout::StyleMetrics>, std::__2::__map_value_compare<unsigned long, std::__2::__value_type<unsigned long, skia::textlayout::StyleMetrics>, std::__2::less<unsigned long>, true>, std::__2::allocator<std::__2::__value_type<unsigned long, skia::textlayout::StyleMetrics>>>::destroy(std::__2::__tree_node<std::__2::__value_type<unsigned long, skia::textlayout::StyleMetrics>, void*>*) | modules/skparagraph/src/ParagraphImpl.cpp | match: exact
  (func $fn_1444 (type 2) (param i32 i32)
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load
      call $fn_1444
      local.get 0
      local.get 1
      i32.load offset=4
      call $fn_1444
      local.get 1
      call $free
    end)
  ;; Function 1445
  ;; Public source: SkCodec::SkCodec(SkEncodedInfo&&, skcms_PixelFormat, std::__2::unique_ptr<SkStream, std::__2::default_delete<SkStream>>, SkEncodedOrigin) | src/codec/SkCodec.cpp | match: exact
  (func $fn_1445 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 1830644
    i32.store
    local.get 0
    i32.const 4
    i32.add
    local.get 1
    call $via_image_encode_to_bytes_660
    drop
    local.get 0
    local.get 4
    i32.store offset=156
    local.get 0
    i32.const 0
    i32.store8 offset=152
    local.get 0
    local.get 3
    i32.store offset=148
    local.get 0
    local.get 2
    i32.store offset=144
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=160 align=4
    local.get 0
    i32.const 0
    i32.store offset=176
    local.get 0
    i32.const 160
    i32.add
    local.tee 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 0
    i32.const 0
    i32.store16 offset=1180
    local.get 0
    i64.const 4294967295
    i64.store offset=1172 align=4
    local.get 0
    local.get 0
    i32.const 208
    i32.add
    i32.store offset=1164
    local.get 0
    i32.const 0
    i32.store offset=196
    local.get 0
    i64.const -4294967296
    i64.store offset=188 align=4
    local.get 0
    i64.const 1
    i64.store offset=180 align=4
    local.get 0
    i64.const 0
    i64.store offset=172 align=4
    local.get 0)
  ;; Function 1446
  ;; Public source: jpeg_huff_decode | third_party/externals/libjpeg-turbo/src/jdhuff.c | match: exact
  (func $fn_1446 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 2
    local.get 4
    i32.lt_s
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      local.get 4
      call $fn_634
      i32.eqz
      if  ;; label = @2
        i32.const -1
        return
      end
      local.get 0
      i32.load offset=12
      local.set 2
      local.get 0
      i32.load offset=8
      local.set 1
    end
    i32.const -1
    local.get 4
    i32.shl
    i32.const -1
    i32.xor
    local.get 1
    local.get 2
    local.get 4
    i32.sub
    local.tee 2
    i32.shr_u
    i32.and
    local.tee 5
    local.get 3
    local.get 4
    i32.const 2
    i32.shl
    i32.add
    i32.load
    i32.gt_s
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          i32.const 1
          call $fn_634
          i32.eqz
          if  ;; label = @4
            i32.const -1
            return
          end
          local.get 0
          i32.load offset=12
          local.set 2
          local.get 0
          i32.load offset=8
          local.set 1
        end
        local.get 1
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        i32.shr_u
        i32.const 1
        i32.and
        local.get 5
        i32.const 1
        i32.shl
        i32.or
        local.tee 5
        local.get 3
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    local.get 1
    i32.store offset=8
    local.get 4
    i32.const 17
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.load
      local.tee 1
      i32.const 118
      i32.store offset=20
      local.get 0
      i32.const -1
      local.get 1
      i32.load offset=4
      call_indirect (type 2)
      i32.const 0
      return
    end
    local.get 3
    i32.load offset=144
    local.get 3
    local.get 4
    i32.const 2
    i32.shl
    i32.add
    i32.load offset=72
    local.get 5
    i32.add
    i32.add
    i32.load8_u offset=17)
  ;; Function 1447
  ;; Public source: SkSwizzler::swizzle(void*, unsigned char const*) | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5796
  (func $fn_1447 (type 4) (param i32 i32 i32)
    local.get 1
    local.get 0
    i32.load offset=36
    i32.add
    local.get 2
    local.get 0
    i32.load offset=48
    local.get 0
    i32.load offset=60
    local.tee 1
    local.get 1
    local.get 0
    i32.load offset=56
    i32.mul
    local.get 0
    i32.load offset=32
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=16
    call_indirect (type 13))
  ;; Function 1448
  ;; Public source: VP8LHuffmanTablesDeallocate | third_party/externals/libwebp/src/utils/huffman_utils.c | match: exact
  (func $fn_1448 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.set 1
      local.get 0
      i32.load
      call $free
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load
        call $free
        local.get 1
        call $free
        local.tee 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1449
  ;; Public source: VP8LColorCacheInit | third_party/externals/libwebp/src/utils/color_cache_utils.c | match: exact
  (func $fn_1449 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1
    local.get 1
    i32.shl
    i64.extend_i32_s
    i32.const 4
    call $via_image_encode_to_bytes_619
    local.tee 2
    i32.store
    local.get 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    i32.store offset=8
    local.get 0
    i32.const 32
    local.get 1
    i32.sub
    i32.store offset=4
    i32.const 1)
  ;; Function 1450
  (func $fn_1450 (type 109) (param i32 i32 f32 i32) (result i32)
    (local i32 i32 i32 f32)
    local.get 3
    local.get 0
    i32.load
    local.get 1
    i32.load
    i32.const 280
    i32.const 1
    local.get 0
    i32.load offset=3236
    local.tee 4
    i32.shl
    i32.const 280
    i32.add
    local.get 4
    i32.const 0
    i32.le_s
    select
    local.get 0
    i32.load8_u offset=3260
    local.get 1
    i32.load8_u offset=3260
    i32.const 0
    call $fn_1924
    local.get 3
    f32.load
    f32.add
    f32.store
    local.get 0
    i32.load
    i32.const 1024
    i32.add
    local.get 1
    i32.load
    i32.const 1024
    i32.add
    i32.const 24
    i32.const 1868100
    i32.load
    call_indirect (type 5)
    local.set 4
    local.get 3
    local.get 3
    f32.load
    local.get 4
    f32.convert_i32_u
    f32.add
    local.tee 7
    f32.store
    block  ;; label = @1
      local.get 2
      local.get 7
      f32.lt
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.const 4
      i32.add
      local.get 1
      i32.const 4
      i32.add
      i32.const 256
      local.get 0
      i32.load8_u offset=3261
      local.get 1
      i32.load8_u offset=3261
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 0
        i32.load offset=3240
        local.tee 5
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 5
        local.get 1
        i32.load offset=3240
        i32.ne
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 5
        i32.const 16777216
        i32.add
        i32.const 33554431
        i32.gt_u
        br_if 0 (;@2;)
        drop
        local.get 5
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        local.tee 4
        i32.const 255
        i32.ne
        if  ;; label = @3
          i32.const 0
          local.get 4
          br_if 1 (;@2;)
          drop
        end
        local.get 5
        i32.const 255
        i32.and
        local.tee 4
        i32.const 255
        i32.eq
        local.get 4
        i32.eqz
        i32.or
      end
      local.tee 4
      call $fn_1924
      local.get 3
      f32.load
      f32.add
      local.tee 7
      f32.store
      local.get 2
      local.get 7
      f32.lt
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.const 1028
      i32.add
      local.get 1
      i32.const 1028
      i32.add
      i32.const 256
      local.get 0
      i32.load8_u offset=3262
      local.get 1
      i32.load8_u offset=3262
      local.get 4
      call $fn_1924
      local.get 3
      f32.load
      f32.add
      local.tee 7
      f32.store
      local.get 2
      local.get 7
      f32.lt
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.const 2052
      i32.add
      local.get 1
      i32.const 2052
      i32.add
      i32.const 256
      local.get 0
      i32.load8_u offset=3263
      local.get 1
      i32.load8_u offset=3263
      local.get 4
      call $fn_1924
      local.get 3
      f32.load
      f32.add
      local.tee 7
      f32.store
      local.get 2
      local.get 7
      f32.lt
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.const 3076
      i32.add
      local.tee 4
      local.get 1
      i32.const 3076
      i32.add
      local.tee 5
      i32.const 40
      local.get 0
      i32.load8_u offset=3264
      local.get 1
      i32.load8_u offset=3264
      i32.const 0
      call $fn_1924
      local.get 3
      f32.load
      f32.add
      f32.store
      local.get 4
      local.get 5
      i32.const 40
      i32.const 1868100
      i32.load
      call_indirect (type 5)
      local.set 0
      local.get 3
      local.get 3
      f32.load
      local.get 0
      f32.convert_i32_u
      f32.add
      local.tee 7
      f32.store
      local.get 2
      local.get 7
      f32.lt
      i32.eqz
      local.set 6
    end
    local.get 6)
  ;; Function 1451
  ;; Public source: VP8BitWriterInit | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1451 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    v128.const i32x4 0x000000fe 0x00000000 0x00000000 0xfffffff8
    v128.store align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 1
    if  ;; label = @1
      i64.const 1
      i32.const 1024
      local.get 1
      local.get 1
      i32.const 1024
      i32.le_u
      select
      local.tee 3
      call $via_image_encode_to_bytes_282
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store offset=28
        i32.const 0
        return
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=16
        local.get 2
        memory.copy
      end
      local.get 0
      i32.load offset=16
      call $free
      local.get 0
      local.get 3
      i32.store offset=24
      local.get 0
      local.get 1
      i32.store offset=16
    end
    i32.const 1)
  ;; Function 1452
  ;; Public source: IsFlat_C | third_party/externals/libwebp/src/enc/quant_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1452 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    loop  ;; label = @1
      local.get 2
      local.get 3
      local.get 0
      i32.load16_u offset=2
      i32.const 0
      i32.ne
      i32.add
      local.tee 3
      i32.lt_s
      if  ;; label = @2
        i32.const 0
        return
      end
      i32.const 0
      local.set 4
      block  ;; label = @2
        local.get 3
        local.get 0
        i32.load16_u offset=4
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=6
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=8
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=10
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=12
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=14
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=16
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=18
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=20
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=22
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=24
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=26
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=28
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        i32.load16_u offset=30
        i32.const 0
        i32.ne
        i32.add
        local.tee 3
        local.get 2
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 32
        i32.add
        local.set 0
        i32.const 1
        local.set 4
        local.get 1
        i32.const 1
        i32.gt_u
        local.get 1
        i32.const 1
        i32.sub
        local.set 1
        br_if 1 (;@1;)
      end
    end
    local.get 4)
  ;; Function 1453
  ;; Public source: SharpYuvLinearToGamma | third_party/externals/libwebp/sharpyuv/sharpyuv_gamma.c | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_1453 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f64 f64)
    block  ;; label = @1
      local.get 1
      i32.const 13
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.const 7
        i32.shr_s
        i32.const 2
        i32.shl
        i32.const 1864160
        i32.add
        local.tee 1
        i32.load offset=4
        i32.const 6
        i32.shr_s
        local.get 1
        i32.load
        i32.const 6
        i32.shr_s
        local.tee 1
        i32.sub
        local.get 0
        i32.const 127
        i32.and
        i32.mul
        i32.const -64
        i32.sub
        i32.const 7
        i32.shr_u
        local.get 1
        i32.add
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      f32.convert_i32_u
      f32.const 0x1.fffep+15 (;=65535;)
      f32.div
      local.set 2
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
                              local.get 1
                              i32.const 1
                              i32.sub
                              br_table 0 (;@13;) 11 (;@2;) 11 (;@2;) 1 (;@12;) 2 (;@11;) 0 (;@13;) 3 (;@10;) 12 (;@1;) 4 (;@9;) 5 (;@8;) 6 (;@7;) 7 (;@6;) 11 (;@2;) 0 (;@13;) 0 (;@13;) 8 (;@5;) 9 (;@4;) 10 (;@3;) 11 (;@2;)
                            end
                            local.get 2
                            f32.const 0x1.27cbd6p-6 (;=0.018054;)
                            f32.lt
                            if  ;; label = @13
                              local.get 2
                              f32.const 0x1.2p+2 (;=4.5;)
                              f32.mul
                              local.set 3
                              br 11 (;@2;)
                            end
                            f32.const 0x1p+0 (;=1;)
                            local.set 3
                            local.get 2
                            f32.const 0x1p+0 (;=1;)
                            f32.lt
                            i32.eqz
                            br_if 10 (;@2;)
                            local.get 2
                            f64.promote_f32
                            f64.const 0x1.ccccccp-2 (;=0.45;)
                            call $via_image_encode_to_bytes_334
                            f32.demote_f64
                            f32.const 0x1.196b84p+0 (;=1.0993;)
                            f32.mul
                            f32.const -0x1.96b844p-4 (;=-0.0992968;)
                            f32.add
                            local.set 3
                            br 10 (;@2;)
                          end
                          f32.const 0x1p+0 (;=1;)
                          local.get 2
                          local.get 2
                          f32.const 0x1p+0 (;=1;)
                          f32.gt
                          select
                          f64.promote_f32
                          f64.const 0x1.d1745cp-2 (;=0.454545;)
                          call $via_image_encode_to_bytes_334
                          f32.demote_f64
                          local.set 3
                          br 9 (;@2;)
                        end
                        f32.const 0x1p+0 (;=1;)
                        local.get 2
                        local.get 2
                        f32.const 0x1p+0 (;=1;)
                        f32.gt
                        select
                        f64.promote_f32
                        f64.const 0x1.6db6dcp-2 (;=0.357143;)
                        call $via_image_encode_to_bytes_334
                        f32.demote_f64
                        local.set 3
                        br 8 (;@2;)
                      end
                      local.get 2
                      f32.const 0x1.75e8aap-6 (;=0.0228216;)
                      f32.lt
                      if  ;; label = @10
                        local.get 2
                        f32.const 0x1p+2 (;=4;)
                        f32.mul
                        local.set 3
                        br 8 (;@2;)
                      end
                      f32.const 0x1p+0 (;=1;)
                      local.set 3
                      local.get 2
                      f32.const 0x1p+0 (;=1;)
                      f32.lt
                      i32.eqz
                      br_if 7 (;@2;)
                      local.get 2
                      f64.promote_f32
                      f64.const 0x1.ccccccp-2 (;=0.45;)
                      call $via_image_encode_to_bytes_334
                      f32.demote_f64
                      f32.const 0x1.1c8ffep+0 (;=1.11157;)
                      f32.mul
                      f32.const -0x1.c8ffeep-4 (;=-0.111572;)
                      f32.add
                      local.set 3
                      br 7 (;@2;)
                    end
                    local.get 2
                    f32.const 0x1.47ae14p-7 (;=0.01;)
                    f32.lt
                    br_if 6 (;@2;)
                    local.get 2
                    f32.const 0x1p+0 (;=1;)
                    local.get 2
                    f32.const 0x1p+0 (;=1;)
                    f32.lt
                    select
                    f64.promote_f32
                    call $via_image_encode_to_bytes_1258
                    f32.demote_f64
                    f32.const 0x1p-1 (;=0.5;)
                    f32.mul
                    f32.const 0x1p+0 (;=1;)
                    f32.add
                    local.set 3
                    br 6 (;@2;)
                  end
                  local.get 2
                  f32.const 0x1.9e7c6ep-9 (;=0.00316228;)
                  f32.lt
                  br_if 5 (;@2;)
                  local.get 2
                  f32.const 0x1p+0 (;=1;)
                  local.get 2
                  f32.const 0x1p+0 (;=1;)
                  f32.lt
                  select
                  f64.promote_f32
                  call $via_image_encode_to_bytes_1258
                  f32.demote_f64
                  f32.const 0x1.4p+1 (;=2.5;)
                  f32.div
                  f32.const 0x1p+0 (;=1;)
                  f32.add
                  local.set 3
                  br 5 (;@2;)
                end
                local.get 2
                f32.const 0x1.27cbd6p-6 (;=0.018054;)
                f32.lt
                if  ;; label = @7
                  local.get 2
                  f32.const 0x1.2p+2 (;=4.5;)
                  f32.mul
                  local.set 3
                  br 5 (;@2;)
                end
                local.get 2
                f64.promote_f32
                f64.const 0x1.ccccccp-2 (;=0.45;)
                call $via_image_encode_to_bytes_334
                f32.demote_f64
                f32.const 0x1.196b84p+0 (;=1.0993;)
                f32.mul
                f32.const -0x1.96b844p-4 (;=-0.0992968;)
                f32.add
                local.set 3
                br 4 (;@2;)
              end
              local.get 2
              f32.const 0x1.27cbd6p-6 (;=0.018054;)
              f32.lt
              if  ;; label = @6
                local.get 2
                f32.const 0x1.2p+2 (;=4.5;)
                f32.mul
                local.set 3
                br 4 (;@2;)
              end
              f32.const 0x1p+0 (;=1;)
              local.set 3
              local.get 2
              f32.const 0x1p+0 (;=1;)
              f32.lt
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              f64.promote_f32
              f64.const 0x1.ccccccp-2 (;=0.45;)
              call $via_image_encode_to_bytes_334
              f32.demote_f64
              f32.const 0x1.196b84p+0 (;=1.0993;)
              f32.mul
              f32.const -0x1.96b844p-4 (;=-0.0992968;)
              f32.add
              local.set 3
              br 3 (;@2;)
            end
            local.get 2
            f32.const 0x0p+0 (;=0;)
            f32.gt
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            f64.promote_f32
            f64.const 0x1.468p-3 (;=0.159424;)
            call $via_image_encode_to_bytes_334
            f32.demote_f64
            local.tee 2
            f32.const 0x1.2dap+4 (;=18.8516;)
            f32.mul
            f32.const 0x1.acp-1 (;=0.835938;)
            f32.add
            local.get 2
            f32.const 0x1.2bp+4 (;=18.6875;)
            f32.mul
            f32.const 0x1p+0 (;=1;)
            f32.add
            f32.div
            f64.promote_f32
            f64.const 0x1.3b6p+6 (;=78.8438;)
            call $via_image_encode_to_bytes_334
            f32.demote_f64
            local.set 3
            br 2 (;@2;)
          end
          local.get 2
          f32.const 0x0p+0 (;=0;)
          local.get 2
          f32.const 0x0p+0 (;=0;)
          f32.gt
          select
          f32.const 0x1.d546bcp-1 (;=0.916555;)
          f32.mul
          f64.promote_f32
          f64.const 0x1.89d89ep-2 (;=0.384615;)
          call $via_image_encode_to_bytes_334
          f32.demote_f64
          local.set 3
          br 1 (;@2;)
        end
        local.get 2
        f64.promote_f32
        f64.const 0x1.aaaaaap-1 (;=0.833333;)
        call $via_image_encode_to_bytes_334
        f32.demote_f64
        local.tee 2
        f32.const 0x0p+0 (;=0;)
        f32.lt
        br_if 0 (;@2;)
        local.get 2
        f32.const 0x1.555556p-4 (;=0.0833333;)
        f32.le
        if  ;; label = @3
          local.get 2
          f32.const 0x1.8p+1 (;=3;)
          f32.mul
          f32.sqrt
          local.set 3
          br 1 (;@2;)
        end
        block (result f32)  ;; label = @3
          f32.const 0x0p+0 (;=0;)
          local.get 2
          f32.const 0x1.8p+3 (;=12;)
          f32.mul
          f32.const -0x1.23804p-2 (;=-0.284669;)
          f32.add
          local.tee 2
          i32.reinterpret_f32
          local.tee 0
          i32.const 1065353216
          i32.eq
          br_if 0 (;@3;)
          drop
          block  ;; label = @4
            local.get 0
            i32.const 2139095040
            i32.sub
            i32.const -2130706433
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.shl
              local.tee 1
              i32.eqz
              if  ;; label = @6
                global.get 0
                i32.const 16
                i32.sub
                local.tee 0
                f32.const -0x1p+0 (;=-1;)
                f32.store offset=12
                local.get 0
                f32.load offset=12
                f32.const 0x0p+0 (;=0;)
                f32.div
                br 3 (;@3;)
              end
              local.get 0
              i32.const 2139095040
              i32.eq
              br_if 1 (;@4;)
              local.get 1
              i32.const -16777216
              i32.lt_u
              local.get 0
              i32.const 0
              i32.ge_s
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 2
                f32.sub
                local.tee 2
                local.get 2
                f32.div
                br 3 (;@3;)
              end
              local.get 2
              f32.const 0x1p+23 (;=8.38861e+06;)
              f32.mul
              i32.reinterpret_f32
              i32.const 192937984
              i32.sub
              local.set 0
            end
            i32.const 888728
            f64.load
            local.get 0
            local.get 0
            i32.const 1060306944
            i32.sub
            local.tee 0
            i32.const -8388608
            i32.and
            i32.sub
            f32.reinterpret_i32
            f64.promote_f32
            local.get 0
            i32.const 15
            i32.shr_u
            i32.const 240
            i32.and
            local.tee 1
            f64.load offset=888464
            f64.mul
            f64.const -0x1p+0 (;=-1;)
            f64.add
            local.tee 4
            local.get 4
            f64.mul
            local.tee 5
            f64.mul
            i32.const 888736
            f64.load
            local.get 4
            f64.mul
            i32.const 888744
            f64.load
            f64.add
            f64.add
            local.get 5
            f64.mul
            local.get 0
            i32.const 23
            i32.shr_s
            f64.convert_i32_s
            i32.const 888720
            f64.load
            f64.mul
            local.get 1
            f64.load offset=888472
            f64.add
            local.get 4
            f64.add
            f64.add
            f32.demote_f64
            local.set 2
          end
          local.get 2
        end
        f32.const 0x1.6e3fep-3 (;=0.178833;)
        f32.mul
        f32.const 0x1.1eac9ep-1 (;=0.559911;)
        f32.add
        local.set 3
      end
      local.get 3
      f32.const 0x1.ff8p+9 (;=1023;)
      f32.mul
      local.tee 2
      f32.const -0x1p-1 (;=-0.5;)
      f32.add
      f32.ceil
      local.get 2
      f32.const 0x1p-1 (;=0.5;)
      f32.add
      f32.floor
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.lt
      select
      i32.trunc_sat_f32_u
      local.set 0
    end
    local.get 0
    i32.const 65535
    i32.and)
  ;; Function 1454
  ;; Public source: alloc_small | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: exact
  ;; Initial table slot: 4927
  (func $fn_1454 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 2
    i32.const 1000000001
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      i64.const 30064771126
      i64.store offset=20 align=4
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 2
    i32.const 7
    i32.add
    i32.const -8
    i32.and
    local.tee 3
    i32.const 19
    i32.add
    local.tee 6
    i32.const 1000000001
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      i64.const 4294967350
      i64.store offset=20 align=4
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 1
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.store offset=24
      local.get 2
      i32.const 14
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 5
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 8
        i32.load offset=52
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 3
          local.get 2
          local.tee 4
          i32.load offset=8
          local.tee 2
          i32.gt_u
          if  ;; label = @4
            local.get 4
            i32.load
            local.tee 2
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 4
        local.tee 1
        i32.load offset=4
        br 1 (;@1;)
      end
      local.get 1
      i32.const 2
      i32.shl
      i32.const 812664
      i32.const 812656
      local.get 4
      select
      i32.add
      i32.load
      local.tee 1
      i32.const 999999981
      local.get 3
      i32.sub
      local.tee 2
      local.get 1
      local.get 2
      i32.lt_u
      select
      local.tee 2
      local.get 6
      i32.add
      local.tee 7
      call $malloc
      local.tee 1
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 99
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load
            i64.const 8589934646
            i64.store offset=20 align=4
            local.get 0
            local.get 0
            i32.load
            i32.load
            call_indirect (type 0)
          end
          local.get 2
          i32.const 1
          i32.shr_u
          local.tee 2
          local.get 6
          i32.add
          local.tee 7
          call $malloc
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 5
      i32.load offset=76
      local.get 7
      i32.add
      i32.store offset=76
      local.get 1
      local.get 2
      local.get 3
      i32.add
      local.tee 2
      i32.store offset=8
      local.get 1
      i64.const 0
      i64.store align=4
      block  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          local.get 8
          local.get 1
          i32.store offset=52
          br 1 (;@2;)
        end
        local.get 4
        local.get 1
        i32.store
      end
      i32.const 0
    end
    local.set 0
    local.get 1
    local.get 2
    local.get 3
    i32.sub
    i32.store offset=8
    local.get 1
    local.get 0
    local.get 3
    i32.add
    i32.store offset=4
    local.get 0
    local.get 1
    i32.const 12
    i32.add
    local.tee 1
    i32.const 8
    local.get 1
    i32.const 7
    i32.and
    local.tee 1
    i32.sub
    i32.const 0
    local.get 1
    select
    i32.add
    i32.add)
  ;; Function 1455
  ;; Public source: SkRectPriv::Subtract(SkIRect const&, SkIRect const&, SkIRect*) | src/core/SkRect.cpp | match: exact
  (func $fn_1455 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 4
        i64.extend_i32_s
        local.get 0
        i32.load
        local.tee 5
        i64.extend_i32_s
        i64.sub
        local.tee 16
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=12
        local.tee 6
        i64.extend_i32_s
        local.get 0
        i32.load offset=4
        local.tee 7
        i64.extend_i32_s
        i64.sub
        local.tee 17
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 16
        local.get 17
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.tee 8
        i64.extend_i32_s
        local.get 1
        i32.load
        local.tee 9
        i64.extend_i32_s
        i64.sub
        local.tee 16
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        local.tee 10
        i64.extend_i32_s
        local.get 1
        i32.load offset=4
        local.tee 11
        i64.extend_i32_s
        i64.sub
        local.tee 17
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 16
        local.get 17
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 0 (;@2;)
        local.get 8
        local.get 4
        local.get 4
        local.get 8
        i32.gt_s
        select
        i64.extend_i32_s
        local.get 5
        local.get 9
        local.get 5
        local.get 9
        i32.gt_s
        select
        i64.extend_i32_s
        i64.sub
        local.tee 16
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 10
        local.get 6
        local.get 6
        local.get 10
        i32.gt_s
        select
        i64.extend_i32_s
        local.get 7
        local.get 11
        local.get 7
        local.get 11
        i32.gt_s
        select
        i64.extend_i32_s
        i64.sub
        local.tee 17
        i64.const 0
        i64.le_s
        br_if 0 (;@2;)
        local.get 16
        local.get 17
        i64.or
        i64.const 2147483648
        i64.lt_u
        br_if 1 (;@1;)
      end
      local.get 2
      local.get 0
      v128.load align=4
      v128.store align=4
      i32.const 1
      return
    end
    local.get 4
    local.get 5
    i32.sub
    f32.convert_i32_s
    local.set 12
    local.get 5
    local.get 9
    i32.lt_s
    if  ;; label = @1
      local.get 9
      local.get 5
      i32.sub
      f32.convert_i32_s
      local.get 12
      f32.div
      local.set 15
      i32.const 1
      local.set 3
    end
    local.get 4
    local.get 8
    i32.gt_s
    if  ;; label = @1
      local.get 4
      local.get 8
      i32.sub
      f32.convert_i32_s
      local.get 12
      f32.div
      local.set 14
      local.get 3
      i32.const 1
      i32.add
      local.set 3
    end
    local.get 6
    local.get 7
    i32.sub
    f32.convert_i32_s
    local.set 13
    f32.const 0x0p+0 (;=0;)
    local.set 12
    local.get 7
    local.get 11
    i32.lt_s
    if  ;; label = @1
      local.get 11
      local.get 7
      i32.sub
      f32.convert_i32_s
      local.get 13
      f32.div
      local.set 12
      local.get 3
      i32.const 1
      i32.add
      local.set 3
    end
    block  ;; label = @1
      local.get 6
      local.get 10
      i32.gt_s
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 6
        local.get 10
        i32.sub
        f32.convert_i32_s
        local.get 13
        f32.div
        local.set 13
        br 1 (;@1;)
      end
      f32.const 0x0p+0 (;=0;)
      local.set 13
      local.get 3
      br_if 0 (;@1;)
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      i32.const 1
      return
    end
    local.get 2
    local.get 0
    v128.load align=4
    v128.store align=4
    block  ;; label = @1
      block  ;; label = @2
        local.get 14
        local.get 15
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 12
        local.get 15
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 13
        local.get 15
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.load
        i32.store offset=8
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 12
        local.get 14
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 13
        local.get 14
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.load offset=8
        i32.store
        br 1 (;@1;)
      end
      local.get 12
      local.get 13
      f32.gt
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.load offset=4
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 2
      local.get 1
      i32.load offset=12
      i32.store offset=4
    end
    local.get 3
    i32.const 1
    i32.eq)
  ;; Function 1456
  ;; Public source: hb_buffer_append | third_party/externals/harfbuzz/src/hb-buffer.cc | match: close
  (func $fn_1456 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      local.get 1
      i32.load offset=72
      local.tee 6
      local.get 3
      local.get 6
      i32.lt_u
      select
      local.tee 3
      local.get 2
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      local.tee 6
      local.get 3
      local.get 2
      local.get 3
      local.get 2
      local.get 3
      i32.lt_u
      select
      local.tee 7
      i32.sub
      local.tee 9
      i32.add
      local.tee 5
      local.get 6
      i32.lt_u
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8 offset=64
        return
      end
      block  ;; label = @2
        local.get 0
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 5
          block (result i32)  ;; label = @4
            local.get 6
            local.tee 4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 4
            local.get 5
            local.get 0
            i32.load offset=80
            i32.lt_u
            br_if 0 (;@4;)
            drop
            local.get 0
            local.get 5
            call $fn_290
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=72
          end
          local.tee 4
          i32.gt_u
          if  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 4
              i32.sub
              i32.const 20
              i32.mul
              local.tee 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=84
              local.get 4
              i32.const 20
              i32.mul
              i32.add
              i32.const 0
              local.get 8
              memory.fill
            end
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=66
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              local.get 0
              i32.load offset=72
              local.tee 8
              i32.sub
              i32.const 20
              i32.mul
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=92
              local.get 8
              i32.const 20
              i32.mul
              i32.add
              i32.const 0
              local.get 4
              memory.fill
            end
            local.get 0
            local.get 5
            i32.store offset=72
            br 1 (;@3;)
          end
          local.get 0
          local.get 5
          i32.store offset=72
          local.get 5
          br_if 0 (;@3;)
          local.get 0
          i32.const 0
          i32.store offset=136
          local.get 0
          i32.const 0
          i32.store offset=40
        end
        local.get 0
        i32.const 0
        i32.store offset=140
      end
      local.get 0
      i32.load8_u offset=64
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=40
        i32.store offset=40
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=66
        br_if 0 (;@2;)
        local.get 1
        i32.load8_u offset=66
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store offset=76
        local.get 0
        i32.const 256
        i32.store16 offset=65 align=1
        local.get 0
        local.get 0
        i32.load offset=84
        i32.store offset=88
        local.get 0
        i32.load offset=72
        i32.const 20
        i32.mul
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=92
        i32.const 0
        local.get 4
        memory.fill
      end
      local.get 1
      i32.load offset=44
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=44
          local.tee 5
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.store offset=44
            br 1 (;@3;)
          end
          local.get 4
          local.get 5
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=48
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load offset=48
          local.tee 5
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.store offset=48
            br 1 (;@3;)
          end
          local.get 4
          local.get 5
          i32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=52
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=52
        i32.store offset=52
      end
      block  ;; label = @2
        local.get 9
        i32.const 20
        i32.mul
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        local.tee 5
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=84
          local.get 6
          i32.const 20
          i32.mul
          i32.add
          local.get 1
          i32.load offset=84
          local.get 7
          i32.const 20
          i32.mul
          i32.add
          local.get 4
          memory.copy
        end
        local.get 0
        i32.load8_u offset=66
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=92
        local.get 6
        i32.const 20
        i32.mul
        i32.add
        local.get 1
        i32.load offset=92
        local.get 7
        i32.const 20
        i32.mul
        i32.add
        local.get 4
        memory.copy
      end
      local.get 1
      i32.load offset=40
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        br_if 0 (;@2;)
        local.get 7
        i32.const 0
        local.get 1
        i32.load offset=136
        i32.sub
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store offset=136
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 96
          i32.add
          local.set 4
          local.get 1
          i32.load offset=84
          local.set 5
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 5
            local.get 7
            i32.const 1
            i32.sub
            local.tee 7
            i32.const 20
            i32.mul
            i32.add
            i32.load
            local.set 8
            local.get 0
            local.get 2
            i32.const 1
            i32.add
            local.tee 6
            i32.store offset=136
            local.get 4
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.get 8
            i32.store
            local.get 7
            i32.eqz
            br_if 1 (;@3;)
            local.get 6
            local.tee 2
            i32.const 5
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.load offset=136
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 96
        i32.add
        local.set 4
        local.get 1
        i32.const 96
        i32.add
        local.set 5
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=136
          local.tee 6
          i32.const 4
          i32.gt_u
          br_if 1 (;@2;)
          local.get 5
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 7
          local.get 0
          local.get 6
          i32.const 1
          i32.add
          i32.store offset=136
          local.get 4
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          i32.store
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 1
          i32.load offset=136
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=140
      block  ;; label = @2
        local.get 3
        local.get 1
        i32.load offset=72
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        i32.const 116
        i32.add
        local.set 6
        local.get 1
        i32.load offset=84
        local.set 4
        loop  ;; label = @3
          local.get 4
          local.get 3
          i32.const 20
          i32.mul
          i32.add
          i32.load
          local.set 5
          local.get 0
          local.get 2
          i32.const 1
          i32.add
          i32.store offset=140
          local.get 6
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.get 5
          i32.store
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=72
          i32.ge_u
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=140
          local.tee 2
          i32.const 4
          i32.le_u
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load offset=140
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 116
      i32.add
      local.set 6
      local.get 1
      i32.const 116
      i32.add
      local.set 4
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 0
        i32.load offset=140
        local.tee 2
        i32.const 4
        i32.gt_u
        br_if 1 (;@1;)
        local.get 4
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 5
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        i32.store offset=140
        local.get 6
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 5
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 1
        i32.load offset=140
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1457
  ;; Public source: OT::cmap::find_subtable(unsigned int, unsigned int) const | third_party/externals/harfbuzz/src/hb-face.cc (shared by several files) | match: close
  (func $fn_1457 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    block (result i32)  ;; label = @1
      i32.const 810032
      local.get 0
      i32.load16_u offset=2 align=1
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 1
      i32.const 8
      i32.shl
      local.get 1
      i32.const 65280
      i32.and
      i32.const 8
      i32.shr_u
      i32.or
      local.set 6
      local.get 0
      i32.const 4
      i32.add
      local.set 7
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
      local.set 5
      i32.const 0
      local.set 4
      block  ;; label = @2
        local.get 2
        i32.const 65535
        i32.and
        local.tee 9
        i32.const 65535
        i32.eq
        if  ;; label = @3
          local.get 6
          i32.const 65535
          i32.and
          local.set 6
          loop  ;; label = @4
            local.get 6
            local.get 7
            local.get 4
            local.get 5
            i32.add
            i32.const 1
            i32.shr_u
            local.tee 2
            i32.const 3
            i32.shl
            i32.add
            i32.load16_u align=1
            local.tee 3
            i32.eq
            br_if 2 (;@2;)
            local.get 4
            local.get 2
            i32.const 1
            i32.add
            local.get 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.get 1
            i32.const 65535
            i32.and
            i32.gt_u
            local.tee 3
            select
            local.tee 4
            local.get 2
            i32.const 1
            i32.sub
            local.get 5
            local.get 3
            select
            local.tee 5
            i32.le_s
            br_if 0 (;@4;)
          end
          i32.const 810032
          br 2 (;@1;)
        end
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 10
        loop  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 7
              local.get 4
              local.get 5
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 2
              i32.const 3
              i32.shl
              i32.add
              local.tee 8
              i32.load16_u align=1
              local.tee 3
              local.get 6
              i32.const 65535
              i32.and
              i32.ne
              if  ;; label = @6
                local.get 1
                i32.const 65535
                i32.and
                local.tee 8
                local.get 3
                i32.const 8
                i32.shl
                local.get 3
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.tee 3
                i32.gt_u
                local.get 3
                local.get 8
                i32.gt_u
                i32.sub
                br 1 (;@5;)
              end
              local.get 10
              local.get 8
              i32.load16_u offset=2 align=1
              local.tee 3
              i32.eq
              br_if 3 (;@2;)
              local.get 9
              local.get 3
              i32.const 8
              i32.shl
              local.get 3
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 3
              i32.gt_u
              local.get 3
              local.get 9
              i32.gt_u
              i32.sub
            end
            local.tee 3
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.sub
              local.set 5
              br 1 (;@4;)
            end
            local.get 3
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            i32.const 1
            i32.add
            local.set 4
          end
          local.get 4
          local.get 5
          i32.le_s
          br_if 0 (;@3;)
        end
        i32.const 810032
        br 1 (;@1;)
      end
      local.get 7
      local.get 2
      i32.const 3
      i32.shl
      i32.add
    end
    i32.load offset=4 align=1
    local.tee 1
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
    i32.const 0
    local.get 1
    select)
  ;; Function 1458
  ;; Public source: OT::hb_ot_apply_context_t::_set_glyph_class(unsigned int, unsigned int, bool, bool) | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: close
  (func $fn_1458 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=96
    local.tee 5
    local.get 5
    i64.load offset=152
    i64.const 1
    local.get 1
    i32.const 63
    i32.and
    i64.extend_i32_u
    i64.shl
    i64.or
    i64.store offset=152
    local.get 5
    local.get 5
    i64.load offset=144
    i64.const 1
    local.get 1
    i32.const 4
    i32.shr_u
    i32.const 63
    i32.and
    i64.extend_i32_u
    i64.shl
    i64.or
    i64.store offset=144
    local.get 5
    local.get 5
    i64.load offset=160
    i64.const 1
    local.get 1
    i32.const 6
    i32.shr_u
    i32.const 63
    i32.and
    i64.extend_i32_u
    i64.shl
    i64.or
    i64.store offset=160
    local.get 0
    i32.load offset=196
    local.tee 6
    i32.const -1
    i32.ne
    if  ;; label = @1
      local.get 5
      i32.load offset=84
      local.get 5
      i32.load offset=68
      i32.const 20
      i32.mul
      i32.add
      local.get 6
      i32.store8 offset=15
      local.get 0
      i32.load offset=96
      local.set 5
    end
    local.get 5
    i32.load offset=84
    local.get 5
    i32.load offset=68
    i32.const 20
    i32.mul
    i32.add
    local.tee 6
    i32.const 12
    i32.add
    i32.load16_u
    local.tee 5
    i32.const 65423
    i32.and
    i32.const 48
    i32.or
    local.get 5
    i32.const 16
    i32.or
    local.get 3
    select
    local.tee 3
    i32.const 64
    i32.or
    local.get 3
    local.get 4
    select
    local.set 4
    local.get 0
    i32.load8_u offset=188
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=152
          local.tee 0
          local.get 1
          i32.const 255
          i32.and
          i32.const 1
          i32.shl
          i32.add
          local.tee 3
          i32.atomic.load16_u offset=16
          local.tee 2
          i32.const 65535
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          i32.const 3
          i32.shr_u
          local.get 1
          i32.const 8
          i32.shr_u
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.const 7
          i32.and
          local.set 5
          br 1 (;@2;)
        end
        i32.const 0
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                i32.const 810032
                local.get 0
                i32.load
                local.tee 2
                i32.const 810032
                local.get 2
                select
                local.tee 2
                i32.load offset=12
                local.get 2
                i32.load offset=16
                i32.const 4
                i32.lt_u
                select
                local.tee 2
                local.get 1
                call $fn_1685
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;)
              end
              i32.const 2
              local.set 5
              br 2 (;@3;)
            end
            i32.const 4
            local.set 5
            br 1 (;@3;)
          end
          local.get 2
          local.get 1
          call $fn_1684
          i32.const 8
          i32.shl
          i32.const 8
          i32.or
          local.set 5
        end
        local.get 0
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 2097151
        i32.gt_u
        br_if 0 (;@2;)
        local.get 5
        i32.const 7
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 5
        local.get 1
        i32.const 5
        i32.shr_u
        i32.const 65528
        i32.and
        i32.or
        i32.atomic.store16 offset=16
      end
      local.get 6
      local.get 5
      local.get 4
      i32.const 112
      i32.and
      i32.or
      i32.store16 offset=12
      return
    end
    local.get 6
    local.get 4
    i32.const 112
    i32.and
    local.get 2
    i32.or
    local.get 4
    local.get 2
    select
    i32.store16 offset=12)
  ;; Function 1459
  ;; Public source: OT::Layout::GPOS_impl::AnchorFormat3::sanitize(hb_sanitize_context_t*) const | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: close
  (func $fn_1459 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 3
      local.get 0
      local.get 1
      i32.load offset=4
      local.tee 5
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 6
      local.get 0
      i32.sub
      i32.const 10
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.const 6
      i32.add
      local.tee 2
      local.get 5
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 6
      local.get 2
      i32.sub
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.set 3
      local.get 1
      i32.load offset=12
      local.set 5
      local.get 1
      i32.load offset=4
      local.set 6
      block  ;; label = @2
        local.get 2
        i32.load16_u align=1
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 0
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
        local.tee 2
        i32.const 4
        i32.add
        local.tee 4
        local.get 6
        i32.sub
        i32.lt_u
        br_if 1 (;@1;)
        local.get 3
        local.get 4
        i32.sub
        i32.const 2
        i32.lt_u
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load16_u align=1
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 4
            i32.const 1
            i32.sub
            i32.const 3
            i32.ge_u
            if  ;; label = @5
              local.get 4
              i32.const 32768
              i32.ne
              br_if 3 (;@2;)
              local.get 2
              local.get 6
              i32.sub
              local.get 5
              i32.le_u
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
            local.get 5
            local.get 2
            local.get 6
            i32.sub
            i32.lt_u
            br_if 3 (;@1;)
            i32.const 6
            local.set 8
            local.get 3
            local.get 2
            i32.sub
            local.tee 9
            i32.const 6
            i32.lt_u
            br_if 3 (;@1;)
            local.get 2
            i32.load16_u offset=2 align=1
            local.tee 7
            i32.const 8
            i32.shl
            local.get 7
            i32.const 8
            i32.shr_u
            i32.or
            local.tee 7
            i32.const 65535
            i32.and
            local.get 2
            i32.load16_u align=1
            local.tee 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            local.tee 2
            i32.const 65535
            i32.and
            i32.lt_u
            br_if 1 (;@3;)
            local.get 9
            local.get 7
            local.get 2
            i32.sub
            i32.const 65535
            i32.and
            i32.const 4
            local.get 4
            i32.sub
            i32.shr_u
            i32.const 1
            i32.shl
            i32.const 8
            i32.add
            local.tee 8
            i32.ge_u
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 3
          local.get 2
          i32.sub
          i32.const 5
          i32.gt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        local.get 1
        i32.load offset=16
        local.get 8
        i32.sub
        local.tee 2
        i32.store offset=16
        local.get 2
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        br 1 (;@1;)
      end
      local.get 5
      local.get 0
      i32.const 8
      i32.add
      local.tee 4
      local.get 6
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.sub
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      i32.const 1
      local.set 2
      block  ;; label = @2
        local.get 4
        i32.load16_u align=1
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        local.tee 5
        local.get 0
        local.get 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
        local.tee 0
        i32.const 4
        i32.add
        local.tee 3
        local.get 1
        i32.load offset=4
        local.tee 6
        i32.sub
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=8
        local.tee 4
        local.get 3
        i32.sub
        i32.const 2
        i32.lt_u
        br_if 1 (;@1;)
        local.get 3
        i32.load16_u align=1
        local.tee 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 3
        i32.const 1
        i32.sub
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const 32768
          i32.ne
          br_if 1 (;@2;)
          local.get 0
          local.get 6
          i32.sub
          local.get 5
          i32.le_u
          local.get 4
          local.get 0
          i32.sub
          i32.const 5
          i32.gt_u
          i32.and
          return
        end
        local.get 5
        local.get 0
        local.get 6
        i32.sub
        i32.lt_u
        br_if 1 (;@1;)
        i32.const 6
        local.set 5
        local.get 4
        local.get 0
        i32.sub
        local.tee 6
        i32.const 6
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        i32.load16_u offset=2 align=1
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 4
        i32.const 65535
        i32.and
        local.get 0
        i32.load16_u align=1
        local.tee 0
        i32.const 8
        i32.shl
        local.get 0
        i32.const 8
        i32.shr_u
        i32.or
        local.tee 0
        i32.const 65535
        i32.and
        i32.ge_u
        if  ;; label = @3
          i32.const 0
          local.set 2
          local.get 6
          local.get 4
          local.get 0
          i32.sub
          i32.const 65535
          i32.and
          i32.const 4
          local.get 3
          i32.sub
          i32.shr_u
          i32.const 1
          i32.shl
          i32.const 8
          i32.add
          local.tee 5
          i32.lt_u
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 1
        i32.load offset=16
        local.get 5
        i32.sub
        local.tee 0
        i32.store offset=16
        local.get 0
        i32.const 0
        i32.gt_s
        local.set 2
      end
      local.get 2
      return
    end
    i32.const 0)
  ;; Function 1460
  ;; Public source: void hb_bit_set_invertible_t::add_array<OT::Index>(OT::Index const*, unsigned int, unsigned int) | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: close
  (func $fn_1460 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=36
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.set 4
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.store offset=4
        local.get 1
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
        local.set 5
        local.get 0
        i32.load offset=16
        local.tee 11
        i32.const 1
        i32.sub
        local.set 9
        local.get 0
        i32.load offset=20
        local.set 12
        local.get 11
        i32.const 0
        i32.le_s
        local.set 13
        loop  ;; label = @3
          local.get 5
          i32.const 9
          i32.shr_u
          local.set 6
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.atomic.load offset=8
                local.tee 1
                local.get 11
                i32.ge_u
                br_if 0 (;@6;)
                local.get 12
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                local.tee 1
                i32.load
                local.get 6
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=32
                local.get 1
                i32.load offset=4
                i32.const 72
                i32.mul
                i32.add
                br 1 (;@5;)
              end
              i32.const 0
              local.set 7
              local.get 9
              local.set 1
              block  ;; label = @6
                local.get 13
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 12
                      local.get 1
                      local.get 7
                      i32.add
                      i32.const 1
                      i32.shr_u
                      local.tee 8
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 10
                      i32.load
                      local.tee 14
                      local.get 6
                      i32.gt_s
                      if  ;; label = @10
                        local.get 8
                        i32.const 1
                        i32.sub
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 6
                      local.get 14
                      i32.eq
                      br_if 3 (;@6;)
                      local.get 8
                      i32.const 1
                      i32.add
                      local.set 7
                    end
                    local.get 1
                    local.get 7
                    i32.ge_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 5
                i32.const -512
                i32.and
                local.tee 1
                i32.const 512
                i32.add
                local.set 7
                br 2 (;@4;)
              end
              local.get 0
              local.get 8
              i32.atomic.store offset=8
              local.get 0
              i32.load offset=32
              local.get 10
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
            end
            local.set 6
            local.get 5
            i32.const -512
            i32.and
            local.tee 1
            i32.const 512
            i32.add
            local.set 7
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 8
            i32.add
            local.set 8
            block  ;; label = @5
              loop  ;; label = @6
                local.get 8
                local.get 5
                i32.const 3
                i32.shr_u
                i32.const 56
                i32.and
                i32.add
                local.tee 10
                local.get 10
                i64.load
                i64.const -2
                local.get 5
                i64.extend_i32_u
                i64.rotl
                i64.and
                i64.store
                local.get 2
                i32.const 1
                i32.sub
                local.tee 2
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                local.get 4
                i32.add
                local.tee 4
                i32.load16_u align=1
                local.tee 5
                i32.const 8
                i32.shl
                local.get 5
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.tee 5
                local.get 1
                i32.ge_u
                local.get 5
                local.get 7
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
              end
              local.get 6
              i32.const -1
              i32.store
              br 2 (;@3;)
            end
            local.get 6
            i32.const -1
            i32.store
            br 2 (;@2;)
          end
          loop  ;; label = @4
            local.get 2
            i32.const 1
            i32.sub
            local.tee 2
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            local.get 3
            local.get 4
            i32.add
            local.tee 4
            i32.load16_u align=1
            local.tee 5
            i32.const 8
            i32.shl
            local.get 5
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 5
            i32.gt_u
            br_if 1 (;@3;)
            local.get 5
            local.get 7
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 0 (;@3;)
        end
        unreachable
      end
      return
    end
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.store offset=4
      local.get 0
      local.get 1
      i32.load16_u align=1
      local.tee 4
      i32.const 8
      i32.shl
      local.get 4
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 4
      call $fn_243
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 9
        i32.const 8
        i32.add
        local.set 5
        local.get 4
        i32.const 65024
        i32.and
        local.tee 7
        i32.const 512
        i32.add
        local.set 6
        block  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 4
            i32.const 3
            i32.shr_u
            i32.const 56
            i32.and
            i32.add
            local.tee 8
            local.get 8
            i64.load
            i64.const 1
            local.get 4
            i32.const 63
            i32.and
            i64.extend_i32_u
            i64.shl
            i64.or
            i64.store
            local.get 2
            i32.const 1
            i32.sub
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.get 3
            i32.add
            local.tee 1
            i32.load16_u align=1
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 4
            local.get 7
            i32.ge_u
            local.get 4
            local.get 6
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
          end
          local.get 9
          i32.const -1
          i32.store
          local.get 0
          local.get 4
          call $fn_243
          local.tee 9
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 9
      i32.const -1
      i32.store
    end)
  ;; Function 1461
  ;; Public source: _hb_glyph_info_set_unicode_props(hb_glyph_info_t*, hb_buffer_t*) | third_party/externals/harfbuzz/src/hb-ot-shape-normalize.cc (shared by several files) | match: likely
  (func $fn_1461 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=12
    local.tee 5
    local.get 0
    i32.load
    local.tee 2
    local.get 5
    i32.load offset=56
    local.get 5
    i32.load offset=24
    call_indirect (type 5)
    local.set 3
    local.get 0
    local.get 2
    i32.const 128
    i32.ge_u
    if (result i32)  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 3
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 65535
            i32.le_u
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                i32.const 8
                                i32.shr_u
                                local.tee 4
                                br_table 1 (;@13;) 10 (;@4;) 10 (;@4;) 2 (;@12;) 10 (;@4;) 10 (;@4;) 3 (;@11;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 4 (;@10;) 5 (;@9;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 6 (;@8;) 0 (;@14;)
                              end
                              local.get 4
                              i32.const 254
                              i32.sub
                              br_table 6 (;@7;) 7 (;@6;) 9 (;@4;)
                            end
                            local.get 2
                            i32.const 173
                            i32.eq
                            br 9 (;@3;)
                          end
                          local.get 2
                          i32.const 847
                          i32.eq
                          br 8 (;@3;)
                        end
                        local.get 2
                        i32.const 1564
                        i32.eq
                        br 7 (;@3;)
                      end
                      local.get 2
                      i32.const 65534
                      i32.and
                      i32.const 6068
                      i32.eq
                      br 6 (;@3;)
                    end
                    local.get 2
                    i32.const 6155
                    i32.sub
                    i32.const 4
                    i32.lt_u
                    br 5 (;@3;)
                  end
                  i32.const 1
                  local.get 2
                  i32.const 8203
                  i32.sub
                  i32.const 5
                  i32.lt_u
                  br_if 4 (;@3;)
                  drop
                  local.get 2
                  i32.const 65520
                  i32.and
                  i32.const 8288
                  i32.eq
                  local.get 2
                  i32.const 8234
                  i32.sub
                  i32.const 5
                  i32.lt_u
                  i32.or
                  br 4 (;@3;)
                end
                local.get 2
                i32.const 65279
                i32.eq
                local.get 2
                i32.const 65520
                i32.and
                i32.const 65024
                i32.eq
                i32.or
                br 3 (;@3;)
              end
              local.get 2
              i32.const 65520
              i32.sub
              i32.const 9
              i32.lt_u
              br 2 (;@3;)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.const 16
                i32.shr_u
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 1 (;@5;) 2 (;@4;)
              end
              local.get 2
              i32.const 119155
              i32.sub
              i32.const 8
              i32.lt_u
              br 2 (;@3;)
            end
            local.get 2
            i32.const -4096
            i32.and
            i32.const 917504
            i32.eq
            local.set 6
          end
          local.get 6
        end
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 1
        local.get 1
        i32.load offset=176
        local.tee 6
        i32.const 2
        i32.or
        i32.store offset=176
        block  ;; label = @3
          local.get 2
          i32.const 6155
          i32.sub
          local.tee 4
          i32.const 4
          i32.gt_u
          br_if 0 (;@3;)
          local.get 4
          i32.const 3
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          i32.const 96
          i32.or
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.const 8204
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;)
            end
            local.get 3
            i32.const 544
            i32.or
            br 2 (;@2;)
          end
          local.get 3
          i32.const 288
          i32.or
          br 1 (;@2;)
        end
        local.get 3
        i32.const 96
        i32.or
        local.tee 4
        local.get 2
        i32.const 917536
        i32.sub
        i32.const 95
        i32.le_u
        br_if 0 (;@2;)
        drop
        local.get 3
        i32.const 32
        i32.or
        local.get 2
        i32.const 847
        i32.ne
        br_if 0 (;@2;)
        drop
        local.get 1
        local.get 6
        i32.const 18
        i32.or
        i32.store offset=176
        local.get 4
      end
      local.set 4
      local.get 3
      i32.const 31
      i32.gt_u
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.store16 offset=16
        return
      end
      i32.const 1
      local.get 3
      i32.shl
      i32.const 7168
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.store16 offset=16
        return
      end
      local.get 1
      local.get 1
      i32.load offset=176
      i32.const 128
      i32.or
      i32.store offset=176
      i32.const 65024
      local.set 0
      block  ;; label = @2
        local.get 2
        i32.const 6752
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.const 4038
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.const 3897
        i32.eq
        if  ;; label = @3
          i32.const 32512
          local.set 0
          br 1 (;@2;)
        end
        local.get 5
        local.get 2
        local.get 5
        i32.load offset=48
        local.get 5
        i32.load offset=16
        call_indirect (type 5)
        i32.const 810720
        i32.add
        i32.load8_u
        i32.const 8
        i32.shl
        local.set 0
      end
      local.get 0
      local.get 4
      i32.or
      i32.const 128
      i32.or
    else
      local.get 3
    end
    i32.store16 offset=16)
  ;; Function 1462
  ;; Public source: hb_font_t::changed() | third_party/externals/harfbuzz/src/hb-font.cc | match: close
  (func $fn_1462 (type 0) (param i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32)
    local.get 0
    i32.load offset=24
    local.tee 2
    i32.atomic.load offset=16
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 2
      call $fn_950
      local.set 1
    end
    local.get 0
    local.get 0
    i32.load offset=28
    local.tee 2
    f32.convert_i32_s
    local.tee 6
    local.get 1
    f32.convert_i32_u
    local.tee 4
    f32.div
    f32.store offset=68
    local.get 0
    local.get 0
    i32.load offset=32
    local.tee 1
    f32.convert_i32_s
    local.tee 7
    local.get 4
    f32.div
    f32.store offset=72
    local.get 0
    i64.const 0
    i32.const 0
    local.get 1
    i32.sub
    i64.extend_i32_u
    i64.const 16
    i64.shl
    i64.sub
    local.get 1
    i64.extend_i32_u
    i64.const 16
    i64.shl
    local.get 1
    i32.const 0
    i32.lt_s
    select
    f32.convert_i64_s
    local.get 4
    f32.div
    i64.trunc_sat_f32_s
    i64.store offset=88
    local.get 0
    i64.const 0
    i32.const 0
    local.get 2
    i32.sub
    i64.extend_i32_u
    i64.const 16
    i64.shl
    i64.sub
    local.get 2
    i64.extend_i32_u
    i64.const 16
    i64.shl
    local.get 2
    i32.const 0
    i32.lt_s
    select
    f32.convert_i64_s
    local.get 4
    f32.div
    i64.trunc_sat_f32_s
    i64.store offset=80
    f32.const 0x0p+0 (;=0;)
    local.set 4
    local.get 0
    f32.load offset=44
    local.set 5
    i32.const 1
    local.set 3
    block  ;; label = @1
      local.get 0
      f32.load offset=40
      local.tee 8
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 5
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=60
      f32.const 0x0p+0 (;=0;)
      f32.ne
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store8 offset=36
    local.get 0
    local.get 5
    local.get 1
    local.get 1
    i32.const 31
    i32.shr_s
    local.tee 3
    i32.xor
    local.get 3
    i32.sub
    f32.convert_i32_u
    f32.mul
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    f32.floor
    i32.trunc_sat_f32_s
    i32.store offset=56
    local.get 0
    local.get 8
    local.get 2
    local.get 2
    i32.const 31
    i32.shr_s
    local.tee 3
    i32.xor
    local.get 3
    i32.sub
    f32.convert_i32_u
    f32.mul
    f32.const 0x1p-1 (;=0.5;)
    f32.add
    f32.floor
    i32.trunc_sat_f32_s
    i32.store offset=52
    local.get 0
    local.get 1
    if (result f32)  ;; label = @1
      local.get 0
      f32.load offset=60
      local.get 6
      f32.mul
      local.get 7
      f32.div
    else
      f32.const 0x0p+0 (;=0;)
    end
    f32.store offset=64
    local.get 0
    i32.atomic.load offset=144
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $via_font_collection_clear_caches_1953
    end
    local.get 0
    i32.const 0
    i32.atomic.store offset=144
    local.get 0
    i32.const 1
    i32.atomic.rmw.add offset=12
    drop)
  ;; Function 1463
  ;; Public source: CFF::Charset::get_glyph(unsigned int, unsigned int) const | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc (shared by several files) | match: exact
  (func $fn_1463 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 3 (;@2;)
            end
            local.get 1
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            i32.const 2
            i32.lt_u
            br_if 2 (;@2;)
            i32.const 1
            local.set 4
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            loop  ;; label = @5
              local.get 4
              i32.const 1
              i32.shl
              local.get 0
              i32.add
              i32.const 2
              i32.sub
              i32.load16_u align=1
              local.tee 5
              i32.const 8
              i32.shl
              local.get 5
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.get 1
              i32.eq
              if  ;; label = @6
                local.get 4
                return
              end
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.const 2
          i32.lt_u
          br_if 1 (;@2;)
          i32.const 1
          local.set 5
          local.get 0
          i32.const 1
          i32.add
          local.set 6
          loop  ;; label = @4
            local.get 6
            local.get 4
            i32.const 3
            i32.mul
            i32.add
            local.tee 3
            i32.load8_u offset=2
            local.set 0
            block  ;; label = @5
              local.get 1
              local.get 3
              i32.load16_u align=1
              local.tee 3
              i32.const 8
              i32.shl
              local.get 3
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 3
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              local.get 0
              local.get 3
              i32.add
              i32.gt_u
              br_if 0 (;@5;)
              br 4 (;@1;)
            end
            local.get 4
            i32.const 1
            i32.add
            local.set 4
            local.get 0
            local.get 5
            i32.add
            i32.const 1
            i32.add
            local.tee 5
            local.get 2
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        i32.const 1
        local.set 5
        local.get 0
        i32.const 1
        i32.add
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.tee 3
          i32.load16_u offset=2 align=1
          local.tee 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.set 0
          block  ;; label = @4
            local.get 1
            local.get 3
            i32.load16_u align=1
            local.tee 3
            i32.const 8
            i32.shl
            local.get 3
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 3
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            local.get 3
            i32.add
            i32.gt_u
            br_if 0 (;@4;)
            br 3 (;@1;)
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          local.get 5
          i32.add
          i32.const 1
          i32.add
          local.tee 5
          local.get 2
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      return
    end
    local.get 1
    local.get 5
    i32.add
    local.get 3
    i32.sub)
  ;; Function 1464
  ;; Public source: CFF::opset_t<CFF::number_t>::process_op(unsigned int, CFF::interp_env_t<CFF::number_t>&) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: close
  (func $fn_1464 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.const 247
              i32.sub
              br_table 1 (;@4;) 1 (;@4;) 1 (;@4;) 1 (;@4;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 0 (;@5;)
            end
            local.get 0
            i32.const 28
            i32.ne
            br_if 2 (;@2;)
            block (result i32)  ;; label = @5
              local.get 1
              i32.load offset=8
              local.tee 0
              local.get 1
              i32.load offset=4
              local.tee 2
              i32.ge_u
              if  ;; label = @6
                local.get 1
                local.get 2
                i32.const 1
                i32.add
                local.tee 0
                i32.store offset=8
                i32.const 810032
                br 1 (;@5;)
              end
              local.get 1
              i32.load
              local.get 0
              i32.add
            end
            i32.load8_u
            i32.const 8
            i32.shl
            block (result i32)  ;; label = @5
              local.get 2
              local.get 0
              i32.const 1
              i32.add
              i32.le_u
              if  ;; label = @6
                local.get 1
                local.get 2
                i32.const 1
                i32.add
                local.tee 0
                i32.store offset=8
                i32.const 810032
                br 1 (;@5;)
              end
              local.get 1
              i32.load
              local.get 0
              i32.add
              i32.const 1
              i32.add
            end
            i32.load8_u
            i32.or
            local.set 3
            block  ;; label = @5
              local.get 1
              i32.load offset=20
              local.tee 2
              i32.const 512
              i32.le_u
              if  ;; label = @6
                local.get 1
                local.get 2
                i32.const 1
                i32.add
                i32.store offset=20
                local.get 1
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                i32.const 24
                i32.add
                local.set 2
                br 1 (;@5;)
              end
              local.get 1
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.tee 2
              i32.const 810032
              i64.load
              i64.store
            end
            local.get 2
            local.get 3
            i32.extend16_s
            f64.convert_i32_s
            f64.store
            local.get 1
            local.get 0
            i32.const 2
            i32.add
            i32.store offset=8
            return
          end
          local.get 0
          i32.const 8
          i32.shl
          block (result i32)  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 0
            local.get 1
            i32.load offset=4
            local.tee 3
            i32.ge_u
            if  ;; label = @5
              local.get 1
              local.get 3
              i32.const 1
              i32.add
              local.tee 0
              i32.store offset=8
              i32.const 810032
              br 1 (;@4;)
            end
            local.get 1
            i32.load
            local.get 0
            i32.add
          end
          i32.load8_u
          i32.add
          i32.const 2412
          i32.add
          i32.const 65535
          i32.and
          local.set 3
          block  ;; label = @4
            local.get 1
            i32.load offset=20
            local.tee 2
            i32.const 512
            i32.le_u
            if  ;; label = @5
              local.get 1
              local.get 2
              i32.const 1
              i32.add
              i32.store offset=20
              local.get 1
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              i32.const 24
              i32.add
              local.set 2
              br 1 (;@4;)
            end
            local.get 1
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.tee 2
            i32.const 810032
            i64.load
            i64.store
          end
          local.get 2
          local.get 3
          f64.convert_i32_u
          f64.store
          br 2 (;@1;)
        end
        local.get 0
        i32.const 16
        i32.shl
        i32.const 16449536
        i32.sub
        i32.const 8
        i32.shr_u
        local.set 2
        i32.const -108
        local.get 2
        block (result i32)  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 0
          local.get 1
          i32.load offset=4
          local.tee 3
          i32.ge_u
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.const 1
            i32.add
            local.tee 0
            i32.store offset=8
            i32.const 810032
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.get 0
          i32.add
        end
        i32.load8_u
        i32.or
        i32.sub
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 2
          i32.const 512
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            i32.store offset=20
            local.get 1
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            i32.const 24
            i32.add
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          local.tee 2
          i32.const 810032
          i64.load
          i64.store
        end
        local.get 2
        local.get 3
        f64.convert_i32_s
        f64.store
        br 1 (;@1;)
      end
      local.get 0
      i32.const 32
      i32.sub
      i32.const 214
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 139
        i32.sub
        local.set 0
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 3
          i32.const 512
          i32.le_u
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.const 1
            i32.add
            i32.store offset=20
            local.get 1
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            i32.const 24
            i32.add
            local.set 1
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          local.tee 1
          i32.const 810032
          i64.load
          i64.store
        end
        local.get 1
        local.get 0
        f64.convert_i32_s
        f64.store
        return
      end
      local.get 1
      i32.const 0
      i32.store offset=20
      return
    end
    local.get 1
    local.get 0
    i32.const 1
    i32.add
    i32.store offset=8)
  ;; Function 1465
  (func $fn_1465 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      local.tee 4
      local.get 2
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.store
      local.get 3
      i32.load8_s
      local.tee 4
      i32.const 255
      i32.and
      local.set 7
      local.get 4
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 3
        i32.const 2
        i32.add
        local.tee 4
        local.get 2
        i32.gt_u
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        i32.store
        local.get 3
        i32.load8_u offset=1
        local.get 7
        i32.const 8
        i32.shl
        i32.const 32512
        i32.and
        i32.or
        local.set 7
      end
      local.get 1
      local.get 7
      i32.const 0
      call $fn_242
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 7
      i32.store offset=4
      local.get 7
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        local.tee 9
        i32.const 12
        i32.add
        local.set 12
        local.get 9
        i32.const 8
        i32.add
        local.set 13
        local.get 9
        i32.const 4
        i32.add
        local.set 14
        local.get 0
        i32.load
        local.set 1
        loop  ;; label = @3
          local.get 8
          local.set 4
          local.get 1
          i32.const 1
          i32.add
          local.tee 3
          local.get 2
          i32.gt_u
          br_if 2 (;@1;)
          local.get 0
          local.get 3
          i32.store
          local.get 4
          local.get 1
          i32.load8_u
          local.tee 15
          i32.const 127
          i32.and
          local.tee 16
          i32.const 1
          i32.add
          local.tee 10
          i32.add
          local.tee 8
          local.get 7
          i32.gt_u
          br_if 2 (;@1;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 15
                i32.extend8_s
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 3
                  local.get 10
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 2
                  i32.gt_u
                  br_if 6 (;@1;)
                  local.get 4
                  local.get 8
                  i32.ge_u
                  br_if 2 (;@5;)
                  i32.const 0
                  local.set 6
                  local.get 3
                  local.set 1
                  local.get 10
                  i32.const 3
                  i32.and
                  local.tee 3
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 9
                      local.get 4
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 5
                      local.get 1
                      i32.load16_u align=1
                      local.tee 10
                      i32.const 8
                      i32.shl
                      local.get 10
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.add
                      local.tee 5
                      i32.store
                      local.get 4
                      i32.const 1
                      i32.add
                      local.set 4
                      local.get 1
                      i32.const 2
                      i32.add
                      local.set 1
                      local.get 6
                      i32.const 1
                      i32.add
                      local.tee 6
                      local.get 3
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 16
                  i32.const 3
                  i32.lt_u
                  br_if 1 (;@6;)
                  loop  ;; label = @8
                    local.get 9
                    local.get 4
                    i32.const 2
                    i32.shl
                    local.tee 3
                    i32.add
                    local.get 5
                    local.get 1
                    i32.load16_u align=1
                    local.tee 6
                    i32.const 8
                    i32.shl
                    local.get 6
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.add
                    local.tee 5
                    i32.store
                    local.get 3
                    local.get 14
                    i32.add
                    local.get 5
                    local.get 1
                    i32.load16_u offset=2 align=1
                    local.tee 6
                    i32.const 8
                    i32.shl
                    local.get 6
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.add
                    local.tee 5
                    i32.store
                    local.get 3
                    local.get 13
                    i32.add
                    local.get 5
                    local.get 1
                    i32.load16_u offset=4 align=1
                    local.tee 6
                    i32.const 8
                    i32.shl
                    local.get 6
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.add
                    local.tee 5
                    i32.store
                    local.get 3
                    local.get 12
                    i32.add
                    local.get 5
                    local.get 1
                    i32.load16_u offset=6 align=1
                    local.tee 3
                    i32.const 8
                    i32.shl
                    local.get 3
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.add
                    local.tee 5
                    i32.store
                    local.get 1
                    i32.const 8
                    i32.add
                    local.set 1
                    local.get 4
                    i32.const 4
                    i32.add
                    local.tee 4
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                local.get 3
                local.get 10
                i32.add
                local.get 2
                i32.gt_u
                br_if 5 (;@1;)
                local.get 4
                local.get 8
                i32.ge_u
                br_if 1 (;@5;)
                i32.const 0
                local.set 6
                local.get 3
                local.set 1
                local.get 10
                i32.const 3
                i32.and
                local.tee 3
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 9
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 5
                    local.get 1
                    i32.load8_u
                    i32.add
                    local.tee 5
                    i32.store
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 1
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 6
                    local.get 3
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 15
                i32.const 3
                i32.lt_u
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 9
                  local.get 4
                  i32.const 2
                  i32.shl
                  local.tee 3
                  i32.add
                  local.get 5
                  local.get 1
                  i32.load8_u
                  i32.add
                  local.tee 5
                  i32.store
                  local.get 3
                  local.get 14
                  i32.add
                  local.get 5
                  local.get 1
                  i32.load8_u offset=1
                  i32.add
                  local.tee 5
                  i32.store
                  local.get 3
                  local.get 13
                  i32.add
                  local.get 5
                  local.get 1
                  i32.load8_u offset=2
                  i32.add
                  local.tee 5
                  i32.store
                  local.get 3
                  local.get 12
                  i32.add
                  local.get 5
                  local.get 1
                  i32.load8_u offset=3
                  i32.add
                  local.tee 5
                  i32.store
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 4
                  i32.const 4
                  i32.add
                  local.tee 4
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.get 1
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            local.set 1
            local.get 4
            local.set 8
          end
          local.get 7
          local.get 8
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      i32.const 1
      local.set 11
    end
    local.get 11)
  ;; Function 1466
  ;; Public source: hb_blob_t* hb_data_wrapper_t<hb_face_t, 11u>::call_create<hb_blob_t, hb_table_lazy_loader_t<OT::vhea, 11u, true>>() const | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_1466 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 44
    i32.sub
    i32.load
    local.set 0
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 1
    i64.const 0
    i64.store offset=21 align=1
    local.get 1
    i64.const 0
    i64.store
    local.get 1
    i64.const 0
    i64.store offset=32
    local.get 1
    i32.const 1
    i32.store16 offset=40
    local.get 1
    local.get 0
    i32.const 1986553185
    call $fn_288
    call $fn_2381
    local.get 1
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 2
      call $via_font_collection_clear_caches_210
    end
    local.get 1
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1467
  ;; Public source: hb_blob_t* hb_data_wrapper_t<hb_face_t, 4u>::call_create<hb_blob_t, hb_table_lazy_loader_t<OT::hhea, 4u, true>>() const | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_1467 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 16
    i32.sub
    i32.load
    local.set 0
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    local.get 1
    i64.const 0
    i64.store offset=21 align=1
    local.get 1
    i64.const 0
    i64.store
    local.get 1
    i64.const 0
    i64.store offset=32
    local.get 1
    i32.const 1
    i32.store16 offset=40
    local.get 1
    local.get 0
    i32.const 1751672161
    call $fn_288
    call $fn_2381
    local.get 1
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 2
      call $via_font_collection_clear_caches_210
    end
    local.get 1
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1468
  (func $fn_1468 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.atomic.load offset=28
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $via_font_collection_clear_caches_852
        call $free
      end
      local.get 0
      i32.load offset=24
      call $via_font_collection_clear_caches_210
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      call $free
    end)
  ;; Function 1469
  ;; Public source: OT::glyf_accelerator_t* hb_data_wrapper_t<hb_face_t, 15u>::call_create<OT::glyf_accelerator_t, hb_face_lazy_loader_t<OT::glyf_accelerator_t, 15u>>() const | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_1469 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 60
    i32.sub
    i32.load
    local.set 1
    i32.const 1
    i32.const 32
    call $fn_289
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      call $fn_2380
      drop
    end
    local.get 0)
  ;; Function 1470
  ;; Public source: hb_lazy_loader_t<OT::gvar_accelerator_t, hb_face_lazy_loader_t<OT::gvar_accelerator_t, 21u>, hb_face_t, 21u, OT::gvar_accelerator_t>::do_destroy(OT::gvar_accelerator_t*) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_1470 (type 0) (param i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load
      call $via_font_collection_clear_caches_210
      local.get 0
      i32.const 0
      i32.store
      local.get 0
      call $free
    end)
  ;; Function 1471
  ;; Public source: CFF::CFF2FDSelect::get_fd(unsigned int) const | third_party/externals/harfbuzz/src/hb-ot-cff2-table.cc (shared by several files) | match: close
  (func $fn_1471 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.const 810032
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u
            br_table 0 (;@4;) 3 (;@1;) 3 (;@1;) 1 (;@3;) 2 (;@2;) 3 (;@1;)
          end
          local.get 0
          local.get 1
          i32.add
          i32.load8_u offset=1
          return
        end
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 0
            i32.load16_u offset=1 align=1
            i32.eqz
            if  ;; label = @5
              i32.const 810032
              local.set 7
              i32.const 0
              br 1 (;@4;)
            end
            local.get 0
            i32.const 3
            i32.add
            local.set 7
            local.get 0
            i32.load16_u offset=1 align=1
          end
          local.tee 5
          i32.const 8
          i32.shl
          local.get 5
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 6
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 6
            i32.const 2
            i32.sub
            local.set 2
            loop  ;; label = @5
              block  ;; label = @6
                local.get 7
                local.get 2
                local.get 4
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 8
                i32.const 3
                i32.mul
                i32.add
                local.tee 3
                i32.load16_u align=1
                local.tee 9
                i32.const 8
                i32.shl
                local.get 9
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.get 1
                i32.le_u
                if  ;; label = @7
                  local.get 1
                  local.get 3
                  i32.load16_u offset=3 align=1
                  local.tee 4
                  i32.const 8
                  i32.shl
                  local.get 4
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  i32.lt_u
                  br_if 4 (;@3;)
                  local.get 8
                  i32.const 1
                  i32.add
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 8
                i32.const 1
                i32.sub
                local.set 2
              end
              local.get 2
              local.get 4
              i32.ge_s
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.const 65535
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 810034
            i32.load8_u
            return
          end
          local.get 6
          i32.const 3
          i32.mul
          local.get 0
          i32.add
          local.set 3
        end
        local.get 3
        i32.load8_u offset=2
        return
      end
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 0
          i32.load offset=1 align=1
          i32.eqz
          if  ;; label = @4
            i32.const 810032
            local.set 7
            i32.const 0
            br 1 (;@3;)
          end
          local.get 0
          i32.const 5
          i32.add
          local.set 7
          local.get 0
          i32.load offset=1 align=1
        end
        local.tee 5
        i32.const 24
        i32.shl
        local.get 5
        i32.const 65280
        i32.and
        i32.const 8
        i32.shl
        i32.or
        local.get 5
        i32.const 8
        i32.shr_u
        i32.const 65280
        i32.and
        local.get 5
        i32.const 24
        i32.shr_u
        i32.or
        i32.or
        local.tee 3
        i32.const 1
        i32.sub
        local.tee 9
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 3
          i32.const 2
          i32.sub
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 7
              local.get 2
              local.get 4
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 8
              i32.const 6
              i32.mul
              i32.add
              local.tee 3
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
              local.get 1
              i32.le_u
              if  ;; label = @6
                local.get 1
                local.get 3
                i32.load offset=6 align=1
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
                i32.lt_u
                br_if 4 (;@2;)
                local.get 8
                i32.const 1
                i32.add
                local.set 2
                br 1 (;@5;)
              end
              local.get 8
              i32.const 1
              i32.sub
              local.set 4
            end
            local.get 2
            local.get 4
            i32.le_s
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        local.get 9
        i32.const 6
        i32.mul
        i32.add
        i32.const 5
        i32.add
        local.set 3
      end
      local.get 3
      i32.load16_u offset=4 align=1
      local.tee 0
      i32.const 8
      i32.shl
      local.get 0
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.set 2
    end
    local.get 2)
  ;; Function 1472
  ;; Public source: hb_vector_t<CFF::cff1_top_dict_val_t, false>::alloc(unsigned int, bool) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  (func $fn_1472 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=4
          local.tee 2
          local.get 1
          local.get 2
          i32.gt_u
          select
          local.tee 2
          local.get 3
          i32.gt_u
          br_if 1 (;@2;)
          local.get 2
          local.get 3
          i32.const 2
          i32.shr_u
          i32.lt_u
          br_if 1 (;@2;)
          i32.const 1
          return
        end
        local.get 1
        local.get 3
        i32.le_u
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 3
        local.set 2
        loop  ;; label = @3
          local.get 1
          local.get 2
          local.get 2
          i32.const 1
          i32.shr_u
          i32.add
          i32.const 8
          i32.add
          local.tee 2
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 268435456
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const -1
          i32.xor
          local.set 2
          i32.const 0
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              local.get 3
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
            local.set 1
            block  ;; label = @5
              local.get 3
              if (result i32)  ;; label = @6
                local.get 1
              else
                local.get 1
                br_if 1 (;@5;)
                i32.const 0
              end
              local.get 2
              i32.const 4
              i32.shl
              call $fn_229
              local.tee 1
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 4
            i32.shl
            call $malloc
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            i32.const 4
            i32.shl
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.load offset=8
            local.get 3
            memory.copy
          end
          local.get 0
          local.get 1
          i32.store offset=8
          i32.const 1
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.tee 1
        local.get 2
        i32.ge_u
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 1
        i32.const -1
        i32.xor
        local.set 2
        i32.const 0
      end
      local.set 4
      local.get 0
      local.get 2
      i32.store
    end
    local.get 4)
  ;; Function 1473
  (func $fn_1473 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load
      i32.const 0
      i32.le_s
      if (result i32)  ;; label = @2
        local.get 0
        i32.const 4096
        i32.sub
        i32.const 26
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 12
          i32.mul
          i32.const 1808144
          i32.add
          local.tee 3
          i32.atomic.load offset=4
          i32.const 2
          i32.eq
          br_if 2 (;@1;)
          local.get 3
          i32.const 4
          i32.add
          local.tee 9
          call $fn_467
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          call $fn_4925
          local.get 1
          call $fn_4923
          local.set 6
          block  ;; label = @4
            local.get 1
            i32.load
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            i32.const 152
            call $fn_228
            local.tee 2
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 7
              i32.store
              br 1 (;@4;)
            end
            local.get 2
            i32.const 0
            call $fn_4971
            local.set 4
            local.get 6
            i32.load offset=16
            i32.const 2
            i32.div_s
            local.tee 10
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 6
                i32.load offset=8
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                local.tee 2
                i32.load
                local.tee 5
                local.get 2
                i32.load offset=4
                i32.const 1
                i32.sub
                local.tee 11
                i32.le_s
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 8
                    local.get 5
                    local.get 0
                    call $fn_2412
                    local.tee 2
                    i32.ne
                    if  ;; label = @9
                      local.get 4
                      local.get 5
                      call $fn_683
                      local.get 2
                      local.set 8
                    end
                    local.get 5
                    local.get 11
                    i32.eq
                    local.get 5
                    i32.const 1
                    i32.add
                    local.set 5
                    i32.eqz
                    br_if 0 (;@8;)
                  end
                end
                local.get 7
                i32.const 1
                i32.add
                local.tee 7
                local.get 10
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.load8_u offset=20
            i32.const 1
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 4
              call $fn_640
              drop
              local.get 3
              local.get 4
              i32.store
              i32.const 16
              i32.const 4073
              call $fn_490
              br 1 (;@4;)
            end
            local.get 1
            i32.const 7
            i32.store
            local.get 4
            call $fn_336
            call $fn_222
          end
          local.get 3
          local.get 1
          i32.load
          i32.store offset=8
          i32.const 1856424
          i32.load
          drop
          local.get 9
          i32.const 2
          i32.atomic.store
          i32.const 1856432
          i32.load
          drop
          local.get 3
          i32.load
          return
        end
        local.get 0
        call $fn_4925
        local.get 1
        call $fn_4923
      else
        i32.const 0
      end
      return
    end
    local.get 3
    i32.load offset=8
    local.tee 0
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.store
    end
    local.get 3
    i32.load)
  ;; Function 1474
  (func $fn_1474 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=24
    local.get 0
    i32.load offset=48
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      i32.const 1114112
      i32.store
      local.get 0
      i32.const 1
      i32.store offset=16
      local.get 0
      i32.load offset=36
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_214
        local.get 0
        i64.const 0
        i64.store offset=36 align=4
      end
      local.get 0
      i32.load offset=44
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_780
      end
      local.get 0
      i32.const 0
      i32.store8 offset=20
    end)
  ;; Function 1475
  ;; Public source: icu::UnicodeSet::ensureCapacity(int) | third_party/externals/icu/source/common/uniset.cpp | match: close
  (func $fn_1475 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 1114113
    local.get 1
    local.get 1
    i32.const 1114113
    i32.ge_s
    select
    local.tee 2
    local.get 0
    i32.load offset=12
    i32.gt_s
    if  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 25
        i32.add
        local.get 1
        i32.const 24
        i32.le_s
        br_if 0 (;@2;)
        drop
        local.get 2
        i32.const 5
        i32.mul
        local.get 1
        i32.const 2500
        i32.le_u
        br_if 0 (;@2;)
        drop
        i32.const 1114113
        local.get 2
        i32.const 1
        i32.shl
        local.tee 1
        local.get 1
        i32.const 1114113
        i32.ge_u
        select
      end
      local.tee 1
      i32.const 2
      i32.shl
      call $fn_228
      local.tee 3
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=24
          local.get 0
          i32.load offset=48
          i32.or
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          i32.const 1114112
          i32.store
          local.get 0
          i32.const 1
          i32.store offset=16
          local.get 0
          i32.load offset=36
          local.tee 1
          if  ;; label = @4
            local.get 1
            call $fn_214
            local.get 0
            i64.const 0
            i64.store offset=36 align=4
          end
          local.get 0
          i32.load offset=44
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          call $fn_780
        end
        local.get 0
        i32.const 1
        i32.store8 offset=20
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=8
      local.set 2
      local.get 0
      i32.load offset=16
      i32.const 2
      i32.shl
      local.tee 4
      if  ;; label = @2
        local.get 3
        local.get 2
        local.get 4
        memory.copy
      end
      local.get 0
      i32.const 52
      i32.add
      local.get 2
      i32.ne
      if  ;; label = @2
        local.get 2
        call $fn_214
      end
      local.get 0
      local.get 1
      i32.store offset=12
      local.get 0
      local.get 3
      i32.store offset=8
    end
    i32.const 1)
  ;; Function 1476
  ;; Public source: ulocimp_getSubtags(std::__2::basic_string_view<char, std::__2::char_traits<char>>, icu::ByteSink*, icu::ByteSink*, icu::ByteSink*, icu::ByteSink*, char const**, UErrorCode&) | third_party/externals/icu/source/common/uloc.cpp | match: exact
  (func $fn_1476 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 13
    global.set 0
    block  ;; label = @1
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 5
          local.get 0
          i32.load
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        br_if 0 (;@2;)
        local.get 2
        br_if 0 (;@2;)
        local.get 3
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i64.load align=4
      local.tee 17
      i64.const 32
      i64.shr_u
      local.tee 18
      i32.wrap_i64
      local.set 12
      local.get 17
      i32.wrap_i64
      local.set 7
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 18
                      i64.const 4
                      i64.eq
                      if  ;; label = @10
                        local.get 7
                        i32.const 29396
                        i32.const 4
                        call $fn_1720
                        br_if 1 (;@9;)
                        i32.const 4
                        br 8 (;@2;)
                      end
                      local.get 17
                      i64.const 12884901888
                      i64.lt_u
                      if  ;; label = @10
                        local.get 12
                        local.set 10
                        local.get 7
                        br 5 (;@5;)
                      end
                      local.get 7
                      i32.const 64149
                      i32.const 3
                      call $fn_1720
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 12
                      local.set 10
                      local.get 7
                      local.set 9
                      br 5 (;@4;)
                    end
                    local.get 7
                    i32.const 64149
                    i32.const 3
                    call $fn_1720
                    i32.eqz
                    br_if 1 (;@7;)
                    i32.const 4
                    local.set 10
                    local.get 7
                    local.set 9
                    br 4 (;@4;)
                  end
                  local.get 18
                  i64.const 3
                  i64.eq
                  br_if 1 (;@6;)
                end
                local.get 12
                local.set 10
                local.get 7
                local.set 9
                block  ;; label = @7
                  local.get 7
                  i32.load8_u offset=3
                  local.tee 8
                  i32.const 45
                  i32.sub
                  br_table 1 (;@6;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 3 (;@4;) 1 (;@6;) 0 (;@7;)
                end
                local.get 8
                i32.const 95
                i32.ne
                br_if 2 (;@4;)
              end
              local.get 12
              i32.const 3
              i32.sub
              local.set 10
              i32.const 3
              local.set 15
              local.get 7
              i32.const 3
              i32.add
            end
            local.set 9
            local.get 10
            i32.const 2
            i32.lt_u
            br_if 1 (;@3;)
          end
          i32.const 1
          local.set 14
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.load8_u
              local.tee 8
              i32.const 73
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 0 (;@5;)
            end
            local.get 8
            i32.const 105
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 0 (;@4;) 1 (;@3;)
          end
          i32.const 2
          i32.const 0
          local.get 9
          i32.load8_u offset=1
          local.tee 11
          i32.const 95
          i32.eq
          local.get 11
          i32.const 45
          i32.eq
          i32.or
          select
          local.set 11
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 10
              local.get 11
              i32.le_u
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 9
                local.get 11
                i32.add
                i32.load8_u
                local.tee 8
                i32.const 45
                i32.sub
                i32.const 2
                i32.lt_u
                br_if 1 (;@5;)
                local.get 8
                i32.const 64
                i32.eq
                br_if 1 (;@5;)
                local.get 8
                i32.const 95
                i32.eq
                br_if 1 (;@5;)
                local.get 11
                i32.const 11
                i32.eq
                br_if 2 (;@4;)
                local.get 11
                i32.const 1
                i32.add
                local.tee 11
                local.get 10
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 10
              local.set 11
            end
            local.get 11
            local.get 15
            i32.add
            local.get 1
            i32.const 0
            local.get 11
            select
            i32.eqz
            br_if 2 (;@2;)
            drop
            i32.const 0
            local.set 8
            local.get 13
            i32.const 0
            i32.store offset=16
            local.get 1
            i32.const 4
            local.get 11
            local.get 11
            i32.const 4
            i32.le_s
            select
            local.tee 10
            local.get 10
            local.get 13
            i32.const 32
            i32.add
            i32.const 11
            local.get 13
            i32.const 16
            i32.add
            local.get 1
            i32.load
            i32.load offset=12
            call_indirect (type 12)
            local.set 16
            loop  ;; label = @5
              local.get 8
              local.get 16
              i32.add
              local.get 8
              local.get 9
              i32.add
              i32.load8_s
              local.tee 10
              i32.const 32
              i32.or
              local.get 10
              local.get 10
              i32.const 65
              i32.sub
              i32.const 255
              i32.and
              i32.const 26
              i32.lt_u
              select
              i32.store8
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            block  ;; label = @5
              local.get 14
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              i32.load8_u offset=1
              local.tee 9
              i32.const 95
              i32.ne
              local.get 9
              i32.const 45
              i32.ne
              i32.and
              br_if 0 (;@5;)
              local.get 16
              i32.const 45
              i32.store8 offset=1
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 11
                i32.const 3
                i32.ne
                br_if 0 (;@6;)
                local.get 16
                i32.const 0
                i32.store8 offset=3
                i32.const 1813328
                local.set 9
                i32.const 42686
                local.set 14
                loop  ;; label = @7
                  local.get 9
                  local.set 8
                  local.get 16
                  local.get 14
                  call $fn_235
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 8
                  i32.const 4
                  i32.add
                  local.set 9
                  local.get 8
                  i32.load offset=4
                  local.tee 14
                  br_if 0 (;@7;)
                end
                local.get 8
                i32.load offset=8
                local.tee 9
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.const 8
                i32.add
                local.set 8
                loop  ;; label = @7
                  local.get 16
                  local.get 9
                  call $fn_235
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 8
                  i32.load offset=4
                  local.set 9
                  local.get 8
                  i32.const 4
                  i32.add
                  local.set 8
                  local.get 9
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              local.get 16
              local.get 11
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 4)
              br 2 (;@3;)
            end
            local.get 1
            local.get 8
            i32.const 1813328
            i32.sub
            i32.const 14
            i32.shl
            i32.const 16
            i32.shr_s
            i32.const 2
            i32.shl
            i32.const 1810880
            i32.add
            i32.load
            local.tee 9
            local.get 9
            call $fn_218
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 4)
            i32.const 3
            local.set 11
            br 1 (;@3;)
          end
          local.get 6
          i32.const 1
          i32.store
          br 2 (;@1;)
        end
        local.get 11
        local.get 15
        i32.add
      end
      local.set 1
      local.get 6
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      if  ;; label = @2
        local.get 0
        local.get 12
        local.get 1
        i32.sub
        local.tee 12
        i32.store offset=4
        local.get 0
        local.get 1
        local.get 7
        i32.add
        local.tee 7
        i32.store
      end
      block  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 5
          local.get 7
          i32.store
          local.get 12
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        i32.or
        local.get 4
        i32.or
        i32.eqz
        br_if 1 (;@1;)
        local.get 12
        i32.eqz
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.load8_u
          local.tee 1
          i32.const 95
          i32.ne
          local.get 1
          i32.const 45
          i32.ne
          i32.and
          br_if 0 (;@3;)
          i32.const 0
          local.set 10
          global.get 0
          i32.const 16
          i32.sub
          local.tee 11
          global.set 0
          block  ;; label = @4
            local.get 12
            i32.const 1
            i32.sub
            local.tee 9
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.load8_u offset=1
            local.tee 1
            i32.const 45
            i32.sub
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            i32.const 64
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.const 95
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.extend8_s
            i32.const 223
            i32.and
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.ge_u
            br_if 0 (;@4;)
            local.get 9
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            local.get 7
            i32.load8_u offset=2
            local.tee 1
            i32.const 45
            i32.sub
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            i32.const 64
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.const 95
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.extend8_s
            i32.const 223
            i32.and
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.ge_u
            br_if 0 (;@4;)
            local.get 9
            i32.const 2
            i32.eq
            br_if 0 (;@4;)
            local.get 7
            i32.load8_u offset=3
            local.tee 1
            i32.const 45
            i32.sub
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            i32.const 64
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.const 95
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.extend8_s
            i32.const 223
            i32.and
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.ge_u
            br_if 0 (;@4;)
            local.get 9
            i32.const 3
            i32.eq
            br_if 0 (;@4;)
            local.get 7
            i32.load8_u offset=4
            local.tee 1
            i32.const 45
            i32.sub
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            i32.const 64
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.const 95
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.extend8_s
            i32.const 223
            i32.and
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.ge_u
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 9
              i32.const 4
              i32.eq
              br_if 0 (;@5;)
              local.get 7
              i32.load8_u offset=5
              local.tee 1
              i32.const 45
              i32.sub
              i32.const 2
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              i32.const 64
              i32.eq
              br_if 0 (;@5;)
              local.get 1
              i32.const 95
              i32.eq
              br_if 0 (;@5;)
              local.get 1
              i32.extend8_s
              i32.const 223
              i32.and
              i32.const 65
              i32.sub
              i32.const 255
              i32.and
              i32.const 26
              i32.lt_u
              br_if 1 (;@4;)
            end
            i32.const 4
            local.set 10
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.const 4
            i32.const 4
            local.get 11
            i32.const 12
            i32.add
            i32.const 4
            local.get 11
            i32.const 8
            i32.add
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 12)
            local.tee 9
            local.get 7
            i32.load8_s offset=1
            local.tee 1
            i32.const 32
            i32.sub
            local.get 1
            local.get 1
            i32.const 97
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.lt_u
            select
            i32.extend8_s
            i32.store8
            local.get 9
            local.get 7
            i32.load8_s offset=2
            local.tee 1
            i32.const 32
            i32.or
            local.get 1
            local.get 1
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.lt_u
            select
            i32.store8 offset=1
            local.get 9
            local.get 7
            i32.load8_s offset=3
            local.tee 1
            i32.const 32
            i32.or
            local.get 1
            local.get 1
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.lt_u
            select
            i32.store8 offset=2
            local.get 9
            local.get 7
            i32.load8_s offset=4
            local.tee 1
            i32.const 32
            i32.or
            local.get 1
            local.get 1
            i32.const 65
            i32.sub
            i32.const 255
            i32.and
            i32.const 26
            i32.lt_u
            select
            i32.store8 offset=3
            local.get 2
            local.get 9
            i32.const 4
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 4)
          end
          local.get 11
          i32.const 16
          i32.add
          global.set 0
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 12
          local.get 10
          i32.const 1
          i32.add
          local.tee 1
          i32.sub
          local.tee 12
          i32.store offset=4
          local.get 0
          local.get 1
          local.get 7
          i32.add
          local.tee 7
          i32.store
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 7
          i32.store
          local.get 4
          i32.eqz
          local.set 11
          br 1 (;@2;)
        end
        local.get 4
        i32.eqz
        local.set 11
        local.get 3
        br_if 0 (;@2;)
        local.get 4
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 12
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.load8_u
              local.tee 1
              i32.const 95
              i32.eq
              br_if 0 (;@5;)
              local.get 1
              i32.const 45
              i32.eq
              br_if 0 (;@5;)
              i32.const 1
              br 1 (;@4;)
            end
            local.get 7
            i32.const 1
            i32.add
            local.set 14
            i32.const 0
            local.set 1
            i32.const 0
            local.set 10
            global.get 0
            i32.const 16
            i32.sub
            local.tee 15
            global.set 0
            block  ;; label = @5
              local.get 12
              i32.const 1
              i32.sub
              local.tee 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 14
              i32.load8_u
              local.tee 2
              i32.const 45
              i32.sub
              i32.const 2
              i32.lt_u
              br_if 0 (;@5;)
              local.get 2
              i32.const 64
              i32.eq
              br_if 0 (;@5;)
              local.get 2
              i32.const 95
              i32.eq
              br_if 0 (;@5;)
              local.get 8
              i32.const 1
              i32.eq
              br_if 0 (;@5;)
              local.get 14
              i32.load8_u offset=1
              local.tee 2
              i32.const 45
              i32.sub
              i32.const 2
              i32.lt_u
              br_if 0 (;@5;)
              local.get 2
              i32.const 64
              i32.eq
              br_if 0 (;@5;)
              local.get 2
              i32.const 95
              i32.eq
              br_if 0 (;@5;)
              i32.const 2
              local.set 9
              block  ;; label = @6
                local.get 8
                i32.const 2
                i32.eq
                br_if 0 (;@6;)
                local.get 14
                i32.load8_u offset=2
                local.tee 1
                i32.const 45
                i32.sub
                i32.const 2
                i32.lt_u
                br_if 0 (;@6;)
                local.get 1
                i32.const 64
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                i32.const 95
                i32.eq
                br_if 0 (;@6;)
                i32.const 3
                local.set 9
                i32.const 1
                local.set 10
                local.get 8
                i32.const 3
                i32.eq
                br_if 0 (;@6;)
                local.get 14
                i32.load8_u offset=3
                local.tee 2
                i32.const 45
                i32.sub
                i32.const 2
                i32.lt_u
                br_if 0 (;@6;)
                local.get 2
                i32.const 95
                i32.eq
                br_if 0 (;@6;)
                i32.const 0
                local.set 1
                local.get 2
                i32.const 64
                i32.ne
                br_if 1 (;@5;)
              end
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                i32.const 0
                local.set 1
                local.get 15
                i32.const 0
                i32.store offset=8
                local.get 3
                i32.const 4
                i32.const 4
                local.get 15
                i32.const 12
                i32.add
                i32.const 4
                local.get 15
                i32.const 8
                i32.add
                local.get 3
                i32.load
                i32.load offset=12
                call_indirect (type 12)
                local.set 8
                loop  ;; label = @7
                  local.get 1
                  local.get 8
                  i32.add
                  local.get 1
                  local.get 14
                  i32.add
                  i32.load8_s
                  local.tee 2
                  i32.const 32
                  i32.sub
                  local.get 2
                  local.get 2
                  i32.const 97
                  i32.sub
                  i32.const 255
                  i32.and
                  i32.const 26
                  i32.lt_u
                  select
                  i32.extend8_s
                  i32.store8
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 10
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    i32.const 0
                    i32.store8 offset=3
                    i32.const 1816848
                    local.set 2
                    i32.const 78988
                    local.set 10
                    loop  ;; label = @9
                      local.get 2
                      local.set 1
                      local.get 8
                      local.get 10
                      call $fn_235
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 1
                      i32.const 4
                      i32.add
                      local.set 2
                      local.get 1
                      i32.load offset=4
                      local.tee 10
                      br_if 0 (;@9;)
                    end
                    local.get 1
                    i32.load offset=8
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 8
                    i32.add
                    local.set 1
                    loop  ;; label = @9
                      local.get 8
                      local.get 2
                      call $fn_235
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 1
                      i32.load offset=4
                      local.set 2
                      local.get 1
                      i32.const 4
                      i32.add
                      local.set 1
                      local.get 2
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  local.get 8
                  local.get 9
                  local.get 3
                  i32.load
                  i32.load offset=8
                  call_indirect (type 4)
                  br 1 (;@6;)
                end
                local.get 3
                local.get 1
                i32.const 1816848
                i32.sub
                i32.const 14
                i32.shl
                i32.const 16
                i32.shr_s
                i32.const 2
                i32.shl
                i32.const 1815776
                i32.add
                i32.load
                local.tee 1
                local.get 1
                call $fn_218
                local.get 3
                i32.load
                i32.load offset=8
                call_indirect (type 4)
              end
              local.get 9
              local.set 1
            end
            local.get 15
            i32.const 16
            i32.add
            global.set 0
            i32.const 1
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 0
            local.get 12
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            i32.sub
            local.tee 12
            i32.store offset=4
            local.get 0
            local.get 1
            local.get 7
            i32.add
            local.tee 7
            i32.store
            local.get 5
            br_if 1 (;@3;)
            i32.const 0
          end
          local.set 8
          local.get 5
          i32.eqz
          local.get 11
          i32.and
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 5
        local.get 7
        i32.store
        i32.const 0
        local.set 8
      end
      local.get 12
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 9
      block  ;; label = @2
        local.get 7
        i32.load8_u
        local.tee 1
        i32.const 95
        i32.ne
        local.get 1
        i32.const 45
        i32.ne
        i32.and
        br_if 0 (;@2;)
        local.get 7
        local.get 12
        call $fn_4989
        br_if 0 (;@2;)
        i32.const 1
        local.set 10
        local.get 8
        i32.const 1
        i32.xor
        local.get 12
        i32.const 1
        i32.eq
        i32.or
        i32.eqz
        if  ;; label = @3
          i32.const 2
          i32.const 2
          i32.const 1
          local.get 7
          i32.load8_u offset=1
          local.tee 1
          i32.const 45
          i32.eq
          select
          local.get 1
          i32.const 95
          i32.eq
          select
          local.set 10
        end
        local.get 13
        local.get 12
        local.get 10
        i32.sub
        i32.store offset=28
        local.get 13
        local.get 7
        local.get 10
        i32.add
        i32.store offset=24
        local.get 7
        i32.load8_s
        local.set 1
        local.get 13
        local.get 13
        i64.load offset=24 align=4
        i64.store offset=8
        local.get 13
        i32.const 8
        i32.add
        local.get 1
        local.get 4
        i32.const 0
        local.get 6
        call $fn_4988
        local.set 2
        local.get 6
        i32.load
        local.set 1
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 0
          local.get 12
          local.get 2
          local.get 10
          i32.add
          local.tee 1
          i32.sub
          local.tee 12
          i32.store offset=4
          local.get 0
          local.get 1
          local.get 7
          i32.add
          local.tee 7
          i32.store
          local.get 5
          if  ;; label = @4
            local.get 5
            local.get 7
            i32.store
          end
          i32.const 1
          local.set 9
          local.get 12
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
      end
      local.get 7
      local.get 12
      call $fn_4989
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 12
      i32.const 2
      i32.sub
      local.tee 8
      i32.store offset=4
      local.get 0
      local.get 7
      i32.const 2
      i32.add
      local.tee 10
      i32.store
      local.get 13
      i32.const 25709
      i32.load16_u align=1
      i32.store16 offset=40
      local.get 13
      i32.const 25701
      i64.load align=1
      i64.store offset=32
      local.get 8
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 10
        i32.const 1
        i32.add
        i32.const 45
        local.get 8
        i32.const 1
        i32.sub
        call $fn_471
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 10
        i32.sub
        local.tee 1
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        local.get 0
        i32.const 45
        local.get 1
        i32.const 1
        i32.add
        call $fn_4995
        local.set 2
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.get 2
          local.get 2
          i32.const -1
          i32.eq
          local.tee 1
          select
          i32.const 9
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.get 13
          i32.const 32
          i32.add
          i32.const 9
          call $fn_1720
          br_if 0 (;@3;)
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 9
            if  ;; label = @5
              local.get 4
              i32.const 70224
              i32.const 1
              local.get 4
              i32.load
              i32.load offset=8
              call_indirect (type 4)
            end
            local.get 13
            i32.const 70759
            i32.load16_u align=1
            i32.store16 offset=20
            local.get 13
            i32.const 70755
            i32.load align=1
            i32.store offset=16
            local.get 4
            local.get 13
            i32.const 16
            i32.add
            i32.const 5
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 4)
          end
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.load
          i32.const 9
          i32.add
          i32.store
        end
        local.get 1
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        local.get 2
        i32.add
        local.tee 10
        i32.store
        local.get 0
        local.get 0
        i32.load offset=4
        local.get 2
        i32.sub
        local.tee 8
        i32.store offset=4
        local.get 8
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 13
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 1477
  ;; Public source: icu::Locale::setToBogus() | third_party/externals/icu/source/common/locid.cpp | match: exact
  (func $fn_1477 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=4
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      call $fn_222
      local.get 1
      i32.load offset=4
      call $fn_222
      local.get 1
      call $fn_222
    end
    local.get 0
    i32.const 0
    i32.store8 offset=4)
  ;; Function 1478
  ;; Public source: icu::Locale::Payload::copy(icu::Locale::Payload const&) | third_party/externals/icu/source/common/locid.cpp | match: likely
  (func $fn_1478 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u
            br_table 3 (;@1;) 2 (;@2;) 0 (;@4;) 1 (;@3;)
          end
          local.get 5
          i32.const 0
          i32.store offset=12
          i32.const 16
          call $fn_228
          local.tee 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store offset=24
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=24
          local.set 4
          local.get 2
          i64.const 0
          i64.store offset=4 align=4
          local.get 2
          local.get 4
          i32.load offset=12
          i32.store offset=12
          block  ;; label = @4
            local.get 5
            i32.load offset=12
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=4
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 6
              call $fn_218
              local.tee 3
              i32.eqz
              if  ;; label = @6
                i32.const 0
                call $fn_222
                local.get 2
                i32.const 0
                i32.store offset=4
                br 1 (;@5;)
              end
              i32.const 0
              call $fn_222
              local.get 2
              local.get 3
              i32.const 1
              i32.add
              call $fn_228
              local.tee 7
              i32.store offset=4
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              if  ;; label = @6
                local.get 7
                local.get 6
                local.get 3
                memory.copy
              end
              local.get 2
              i32.load offset=4
              local.get 3
              i32.add
              i32.const 0
              i32.store8
              local.get 2
              i32.load offset=4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=8
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              call $fn_218
              local.tee 3
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load offset=8
                call $fn_222
                local.get 2
                i32.const 0
                i32.store offset=8
                br 1 (;@5;)
              end
              local.get 2
              i32.load offset=8
              call $fn_222
              local.get 2
              local.get 3
              i32.const 1
              i32.add
              call $fn_228
              local.tee 6
              i32.store offset=8
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              if  ;; label = @6
                local.get 6
                local.get 4
                local.get 3
                memory.copy
              end
              local.get 2
              i32.load offset=8
              local.get 3
              i32.add
              i32.const 0
              i32.store8
              local.get 2
              i32.load offset=8
              br_if 1 (;@4;)
            end
            local.get 5
            i32.const 7
            i32.store offset=12
          end
          local.get 0
          local.get 2
          i32.store offset=24
          local.get 5
          i32.load offset=12
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 2
            i32.load offset=8
            call $fn_222
            local.get 2
            i32.load offset=4
            call $fn_222
            local.get 2
            call $fn_222
            br 3 (;@1;)
          end
          local.get 0
          i32.const 2
          i32.store8
          local.get 0
          local.get 1
          i32.load offset=9 align=1
          i32.store offset=9 align=1
          local.get 0
          local.get 1
          i64.load offset=1 align=1
          i64.store offset=1 align=1
          local.get 0
          local.get 1
          i32.load offset=13 align=1
          i32.store offset=13 align=1
          local.get 0
          local.get 1
          i32.load16_u offset=17 align=1
          i32.store16 offset=17 align=1
          local.get 0
          local.get 1
          i32.load offset=19 align=1
          i32.store offset=19 align=1
          br 2 (;@1;)
        end
        call $fn_225
        unreachable
      end
      local.get 0
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 0
      local.get 1
      v128.load offset=16 align=4
      v128.store offset=16 align=4
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1479
  ;; Public source: icu::ResourceTable::findValue(char const*, icu::ResourceValue&) const | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  (func $fn_1479 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 9
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 5
        i32.const 0
        i32.le_s
        if  ;; label = @3
          i32.const 0
          return
        end
        i32.const 0
        local.get 2
        i32.load offset=4
        local.tee 6
        i32.load offset=20
        local.tee 10
        i32.sub
        local.set 8
        loop  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 9
            local.get 5
            local.get 7
            i32.add
            local.tee 3
            i32.const -2
            i32.and
            i32.add
            i32.load16_u
            local.tee 4
            local.get 10
            i32.lt_s
            if  ;; label = @5
              local.get 6
              i32.load offset=4
              local.get 4
              i32.add
              br 1 (;@4;)
            end
            local.get 6
            i32.load offset=12
            local.get 4
            i32.add
            local.get 8
            i32.add
          end
          local.set 4
          local.get 3
          i32.const 1
          i32.shr_u
          local.set 3
          block  ;; label = @4
            local.get 1
            local.get 4
            call $fn_235
            local.tee 4
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 3
              local.set 5
              br 1 (;@4;)
            end
            local.get 4
            i32.eqz
            br_if 3 (;@1;)
            local.get 3
            i32.const 1
            i32.add
            local.set 7
          end
          local.get 5
          local.get 7
          i32.gt_s
          br_if 0 (;@3;)
        end
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=16
      local.tee 5
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=4
      local.set 8
      local.get 2
      i32.load offset=4
      local.set 6
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          block (result i32)  ;; label = @4
            local.get 8
            local.get 5
            local.get 7
            i32.add
            i32.const 1
            i32.shr_u
            local.tee 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 4
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 6
              i32.load offset=4
              local.get 4
              i32.add
              br 1 (;@4;)
            end
            local.get 6
            i32.load offset=12
            local.get 4
            i32.const 2147483647
            i32.and
            i32.add
          end
          call $fn_235
          local.tee 4
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            local.set 5
            br 1 (;@3;)
          end
          local.get 4
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          i32.const 1
          i32.add
          local.set 7
        end
        local.get 5
        local.get 7
        i32.gt_s
        br_if 0 (;@2;)
      end
      i32.const 0
      return
    end
    local.get 2
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.tee 3
        local.get 6
        i32.load offset=32
        local.tee 0
        i32.ge_s
        if (result i32)  ;; label = @3
          local.get 6
          i32.load offset=28
          local.get 3
          local.get 0
          i32.sub
          i32.add
        else
          local.get 3
        end
        i32.const 1610612736
        i32.or
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.load
    end
    i32.store offset=12
    i32.const 1)
  ;; Function 1480
  ;; Public source: res_getTableItemByKey | third_party/externals/icu/source/common/uresdata.cpp | match: exact
  (func $fn_1480 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const -1
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load
        local.tee 13
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 268435455
        i32.and
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 28
              i32.shr_u
              i32.const 2
              i32.sub
              br_table 0 (;@5;) 3 (;@2;) 2 (;@3;) 1 (;@4;) 3 (;@2;)
            end
            local.get 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=4
            local.tee 9
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            local.tee 1
            i32.load16_u
            local.tee 7
            i32.eqz
            br_if 3 (;@1;)
            local.get 1
            i32.const 2
            i32.add
            local.set 8
            i32.const 0
            local.get 0
            i32.load offset=20
            local.tee 10
            i32.sub
            local.set 11
            local.get 7
            local.set 1
            i32.const 0
            local.set 5
            loop  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 8
                local.get 1
                local.get 5
                i32.add
                local.tee 12
                i32.const -2
                i32.and
                i32.add
                i32.load16_u
                local.tee 4
                local.get 10
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  local.get 9
                  i32.add
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=12
                local.get 4
                i32.add
                local.get 11
                i32.add
              end
              local.set 6
              local.get 12
              i32.const 1
              i32.shr_u
              local.set 4
              block  ;; label = @6
                block  ;; label = @7
                  local.get 13
                  local.get 6
                  call $fn_235
                  local.tee 12
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 12
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 5
                end
                local.get 1
                local.get 5
                i32.gt_s
                br_if 1 (;@5;)
                br 5 (;@1;)
              end
            end
            local.get 3
            local.get 6
            i32.store
            local.get 2
            local.get 4
            i32.store
            local.get 8
            local.get 7
            i32.const 1
            i32.shl
            i32.add
            local.get 7
            i32.const -1
            i32.xor
            i32.const 1
            i32.and
            i32.const 1
            i32.shl
            i32.add
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            return
          end
          local.get 0
          i32.load offset=8
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.tee 1
          i32.load16_u
          local.tee 7
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i32.const 2
          i32.add
          local.set 8
          i32.const 0
          local.get 0
          i32.load offset=20
          local.tee 9
          i32.sub
          local.set 10
          local.get 7
          local.set 1
          i32.const 0
          local.set 5
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 8
              local.get 1
              local.get 5
              i32.add
              local.tee 11
              i32.const -2
              i32.and
              i32.add
              local.tee 12
              i32.load16_u
              local.tee 4
              local.get 9
              i32.lt_s
              if  ;; label = @6
                local.get 0
                i32.load offset=4
                local.get 4
                i32.add
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=12
              local.get 4
              i32.add
              local.get 10
              i32.add
            end
            local.set 6
            local.get 11
            i32.const 1
            i32.shr_u
            local.set 4
            block  ;; label = @5
              block  ;; label = @6
                local.get 13
                local.get 6
                call $fn_235
                local.tee 11
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 4
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 11
                i32.eqz
                br_if 1 (;@5;)
                local.get 4
                i32.const 1
                i32.add
                local.set 5
              end
              local.get 1
              local.get 5
              i32.le_s
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
          end
          local.get 3
          local.get 6
          i32.store
          local.get 2
          local.get 4
          i32.store
          local.get 12
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.tee 1
          local.get 0
          i32.load offset=32
          local.tee 2
          i32.ge_s
          if (result i32)  ;; label = @4
            local.get 0
            i32.load offset=28
            local.get 1
            local.get 2
            i32.sub
            i32.add
          else
            local.get 1
          end
          i32.const 1610612736
          i32.or
          return
        end
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.tee 9
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 1
        i32.load
        local.tee 7
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.const 4
        i32.add
        local.set 8
        local.get 7
        local.set 1
        i32.const 0
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 13
              block (result i32)  ;; label = @6
                local.get 8
                local.get 1
                local.get 5
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 6
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 6
                  local.get 9
                  i32.add
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=12
                local.get 6
                i32.const 2147483647
                i32.and
                i32.add
              end
              local.tee 6
              call $fn_235
              local.tee 10
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 4
                local.set 1
                br 1 (;@5;)
              end
              local.get 10
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              i32.const 1
              i32.add
              local.set 5
            end
            local.get 1
            local.get 5
            i32.gt_s
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
        end
        local.get 3
        local.get 6
        i32.store
        local.get 2
        local.get 4
        i32.store
        local.get 8
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 5
      end
      local.get 5
      return
    end
    local.get 2
    i32.const -1
    i32.store
    i32.const -1)
  ;; Function 1481
  ;; Public source: icu::UVector::UVector(void (*)(void*), signed char (*)(UElement, UElement), UErrorCode&) | third_party/externals/icu/source/common/uvector.cpp | match: exact
  (func $fn_1481 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 2
    i32.store offset=20
    local.get 0
    local.get 1
    i32.store offset=16
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 944520
    i32.store
    local.get 3
    i32.load
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 32
      call $fn_228
      local.tee 1
      i32.store offset=12
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 7
        i32.store
        local.get 0
        return
      end
      local.get 0
      i32.const 8
      i32.store offset=8
    end
    local.get 0)
  ;; Function 1482
  ;; Public source: uhash_nextElement | third_party/externals/icu/source/common/uhash.cpp | match: exact
  (func $fn_1482 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=28
    local.set 3
    local.get 1
    i32.load
    local.set 2
    loop  ;; label = @1
      local.get 3
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.le_s
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 0
      i32.load
      local.get 2
      i32.const 12
      i32.mul
      i32.add
      local.tee 4
      i32.load
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
    end
    local.get 1
    local.get 2
    i32.store
    local.get 4)
  ;; Function 1483
  (func $fn_1483 (type 9) (param i32 i32 i32 i32 i32)
    (local f32)
    local.get 4
    i32.load
    i32.const 0
    i32.le_s
    if (result i32)  ;; label = @1
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      local.get 3
      i32.store offset=12
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 0
      local.get 1
      i32.store offset=4
      local.get 0
      i32.const 4
      i32.store16 offset=48
      local.get 0
      i64.const 1056964608
      i64.store offset=40 align=4
      local.get 0
      i32.const 127
      i32.store offset=28
      local.get 0
      i32.const 1524
      call $fn_228
      local.tee 1
      i32.store
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 7
        i32.store
        return
      end
      local.get 0
      i32.load offset=28
      local.tee 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          i64.const 2147483649
          i64.store align=4
          local.get 1
          i32.const 12
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      local.get 0
      f32.load offset=44
      local.get 2
      f32.convert_i32_s
      local.tee 5
      f32.mul
      i32.trunc_sat_f32_s
      i32.store offset=36
      local.get 0
      local.get 0
      f32.load offset=40
      local.get 5
      f32.mul
      i32.trunc_sat_f32_s
      i32.store offset=32
      local.get 4
      i32.load
    else
      i32.const 0
    end
    drop)
  ;; Function 1484
  (func $fn_1484 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 8
    i32.lt_s
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 0
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 14
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 1
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 32
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 2
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 62
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 3
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 128
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 4
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 252
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 5
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 510
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 6
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 1022
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 7
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 2040
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 8
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 4094
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 9
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 8192
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 10
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 16382
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 11
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 32750
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 12
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 65522
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 13
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 131072
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 14
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 262140
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 15
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 524288
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 16
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 1048574
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 17
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 2097144
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 18
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 4194302
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 19
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 8388594
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 20
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 16777214
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 21
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 33554394
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 22
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 67108860
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 23
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 134217690
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 24
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 268435400
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 25
      local.get 1
      call $fn_450
      return
    end
    local.get 0
    i32.const 536870910
    i32.lt_u
    if  ;; label = @1
      i32.const 3819
      i32.const 3818
      i32.const 3818
      i32.const 26
      local.get 1
      call $fn_450
      return
    end
    i32.const 3819
    i32.const 3818
    i32.const 3818
    i32.const 28
    i32.const 27
    local.get 0
    i32.const 1073741789
    i32.gt_u
    select
    local.get 1
    call $fn_450)
  ;; Function 1485
  ;; Public source: utext_setup | third_party/externals/icu/source/common/utext.cpp | match: exact
  (func $fn_1485 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 0
          local.get 1
          i32.const 0
          i32.gt_s
          select
          i32.const 112
          i32.add
          local.tee 3
          call $fn_228
          local.tee 0
          if  ;; label = @4
            local.get 0
            i32.const 364168
            i32.const 112
            memory.copy
            local.get 0
            i32.const 1
            i32.store offset=4
            local.get 3
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 0
            local.get 1
            i32.store offset=24
            local.get 0
            local.get 0
            i32.const 112
            i32.add
            i32.store offset=56
            br 2 (;@2;)
          end
          local.get 2
          i32.const 7
          i32.store
          i32.const 0
          return
        end
        local.get 0
        i32.load
        i32.const 878368812
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.store
          local.get 0
          return
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.const 4
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=52
          i32.load offset=48
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          call_indirect (type 0)
          local.get 0
          i32.load offset=4
          local.set 3
        end
        local.get 0
        local.get 3
        i32.const -5
        i32.and
        i32.store offset=4
        local.get 1
        local.get 0
        i32.load offset=24
        i32.le_s
        br_if 0 (;@2;)
        local.get 3
        i32.const 2
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=56
          call $fn_214
          local.get 0
          i32.const 0
          i32.store offset=24
        end
        local.get 0
        local.get 1
        call $fn_228
        local.tee 3
        i32.store offset=56
        local.get 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 7
          i32.store
          local.get 0
          return
        end
        local.get 0
        local.get 1
        i32.store offset=24
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 2
        i32.or
        i32.store offset=4
      end
      local.get 2
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i64.const 0
      i64.store offset=16
      local.get 0
      i64.const 0
      i64.store offset=28 align=4
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=60 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=36 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=76 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=92 align=4
      local.get 0
      i32.const 0
      i32.store offset=108
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 4
      i32.or
      i32.store offset=4
      local.get 0
      i32.load offset=56
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      local.get 1
      memory.fill
    end
    local.get 0)
  ;; Function 1486
  ;; Public source: icu::UnicodeString::doEquals(char16_t const*, int) const | third_party/externals/icu/source/common/unistr.cpp | match: exact
  (func $fn_1486 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.const 6
    i32.add
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load16_u offset=4
    i32.const 2
    i32.and
    select
    local.get 1
    local.get 2
    i32.const 1
    i32.shl
    call $fn_219
    i32.eqz)
  ;; Function 1487
  (func $fn_1487 (type 2) (param i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load8_u offset=8
    if  ;; label = @1
      local.get 0
      i32.load
      call $fn_214
    end
    local.get 0
    local.get 1
    i32.load offset=4
    local.tee 3
    i32.store offset=4
    local.get 0
    local.get 1
    i32.load8_u offset=8
    i32.store8 offset=8
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      local.get 1
      i32.const 9
      i32.add
      local.tee 4
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.const 9
        i32.add
        local.tee 2
        i32.store
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        local.get 4
        local.get 3
        memory.copy
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store
      local.get 1
      i32.const 0
      i32.store8 offset=8
      local.get 1
      i32.const 40
      i32.store offset=4
      local.get 1
      local.get 4
      i32.store
    end
    local.get 0
    local.get 1
    i32.load offset=52
    i32.store offset=52
    local.get 1
    i32.const 0
    i32.store offset=52)
  ;; Function 1488
  ;; Public source: u_terminateChars | third_party/externals/icu/source/common/ustring.cpp | match: exact
  (func $fn_1488 (type 8) (param i32 i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      i32.load
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 3
      block (result i32)  ;; label = @2
        local.get 1
        local.get 2
        i32.gt_s
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.add
          i32.const 0
          i32.store8
          i32.const 0
          local.get 3
          i32.load
          i32.const -124
          i32.eq
          br_if 1 (;@2;)
          drop
          br 2 (;@1;)
        end
        i32.const -124
        i32.const 15
        local.get 1
        local.get 2
        i32.eq
        select
      end
      i32.store
    end
    local.get 2)
  ;; Function 1489
  ;; Public source: u_UCharsToChars | third_party/externals/icu/source/common/uinvchar.cpp | match: close
  (func $fn_1489 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load16_u
          local.tee 3
          i32.const 127
          i32.le_u
          if  ;; label = @4
            local.get 3
            i32.const 3
            i32.shr_u
            i32.const 8188
            i32.and
            i32.const 364048
            i32.add
            i32.load
            local.get 3
            i32.shr_u
            i32.const 1
            i32.and
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 3
        end
        local.get 0
        i32.const 2
        i32.add
        local.set 0
        local.get 1
        local.get 3
        i32.store8
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.sub
      else
        local.get 2
      end
      local.set 3
      local.get 2
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load16_u
          local.tee 2
          i32.const 127
          i32.le_u
          if  ;; label = @4
            local.get 2
            i32.const 3
            i32.shr_u
            i32.const 8188
            i32.and
            i32.const 364048
            i32.add
            i32.load
            local.get 2
            i32.shr_u
            i32.const 1
            i32.and
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 2
        end
        local.get 1
        local.get 2
        i32.store8
        block  ;; label = @3
          local.get 0
          i32.load16_u offset=2
          local.tee 2
          i32.const 127
          i32.le_u
          if  ;; label = @4
            local.get 2
            i32.const 3
            i32.shr_u
            i32.const 8188
            i32.and
            i32.const 364048
            i32.add
            i32.load
            local.get 2
            i32.shr_u
            i32.const 1
            i32.and
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 2
        end
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 1
        local.get 2
        i32.store8 offset=1
        local.get 1
        i32.const 2
        i32.add
        local.set 1
        local.get 3
        i32.const 2
        i32.gt_s
        local.get 3
        i32.const 2
        i32.sub
        local.set 3
        br_if 0 (;@2;)
      end
    end)
  ;; Function 1490
  ;; Public source: utf8_nextCharSafeBody | third_party/externals/icu/source/common/utf_impl.cpp | match: close
  (func $fn_1490 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 6
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 244
            i32.gt_s
            br_if 0 (;@4;)
            local.get 2
            local.get 6
            i32.eq
            br_if 0 (;@4;)
            local.get 3
            i32.const 240
            i32.ge_s
            if  ;; label = @5
              local.get 0
              local.get 6
              i32.add
              i32.load8_u
              local.tee 7
              i32.const 4
              i32.shr_u
              i32.const 363992
              i32.add
              i32.load8_u
              local.get 3
              i32.const 7
              i32.and
              local.tee 3
              i32.shr_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              local.get 6
              i32.const 1
              i32.add
              local.tee 5
              i32.eq
              if  ;; label = @6
                local.get 2
                local.set 5
                br 2 (;@4;)
              end
              local.get 0
              local.get 5
              i32.add
              i32.load8_u
              i32.const 128
              i32.xor
              local.tee 8
              i32.const 63
              i32.gt_u
              br_if 1 (;@4;)
              local.get 2
              local.tee 5
              local.get 6
              i32.const 2
              i32.add
              local.tee 2
              i32.eq
              br_if 1 (;@4;)
              local.get 2
              local.tee 5
              local.get 0
              i32.add
              i32.load8_u
              i32.const -128
              i32.xor
              i32.const 255
              i32.and
              local.tee 0
              i32.const 63
              i32.gt_u
              br_if 1 (;@4;)
              local.get 7
              i32.const 12
              i32.shl
              i32.const 258048
              i32.and
              local.get 3
              i32.const 18
              i32.shl
              i32.or
              local.tee 2
              local.get 8
              i32.const 6
              i32.shl
              local.get 0
              i32.or
              i32.or
              local.set 3
              local.get 6
              i32.const 3
              i32.add
              local.set 5
              local.get 4
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 3
              i32.const 64976
              i32.lt_u
              br_if 4 (;@1;)
              local.get 3
              i32.const 65008
              i32.lt_u
              br_if 2 (;@3;)
              local.get 3
              i32.const 65534
              i32.and
              i32.const 65534
              i32.ne
              br_if 4 (;@1;)
              local.get 2
              i32.const 1114112
              i32.lt_u
              br_if 2 (;@3;)
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 3
              i32.const 224
              i32.ge_s
              if  ;; label = @6
                local.get 3
                i32.const 15
                i32.and
                local.set 3
                local.get 0
                local.get 6
                i32.add
                i32.load8_u
                local.set 7
                local.get 4
                i32.const -2
                i32.ne
                if  ;; label = @7
                  local.get 3
                  i32.const 106686
                  i32.add
                  i32.load8_u
                  local.get 7
                  i32.const 5
                  i32.shr_u
                  i32.shr_u
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 2
                  local.tee 5
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.eq
                  br_if 3 (;@4;)
                  local.get 2
                  local.tee 5
                  local.get 0
                  i32.add
                  i32.load8_u
                  i32.const -128
                  i32.xor
                  i32.const 255
                  i32.and
                  local.tee 0
                  i32.const 63
                  i32.gt_u
                  br_if 3 (;@4;)
                  local.get 7
                  i32.const 6
                  i32.shl
                  i32.const 4032
                  i32.and
                  local.get 3
                  i32.const 12
                  i32.shl
                  i32.or
                  local.get 0
                  i32.or
                  local.set 3
                  local.get 6
                  i32.const 2
                  i32.add
                  local.set 5
                  local.get 4
                  i32.const 0
                  i32.le_s
                  br_if 6 (;@1;)
                  local.get 3
                  i32.const 64976
                  i32.lt_u
                  br_if 6 (;@1;)
                  local.get 3
                  i32.const 65008
                  i32.lt_u
                  br_if 4 (;@3;)
                  local.get 3
                  i32.const 65534
                  i32.and
                  i32.const 65534
                  i32.eq
                  br_if 4 (;@3;)
                  br 6 (;@1;)
                end
                local.get 7
                i32.const -128
                i32.xor
                local.tee 5
                i32.const 255
                i32.and
                local.tee 7
                i32.const 63
                i32.gt_u
                br_if 1 (;@5;)
                local.get 3
                i32.eqz
                local.get 5
                i32.const 255
                i32.and
                i32.const 32
                i32.lt_u
                i32.and
                br_if 1 (;@5;)
                local.get 2
                local.tee 5
                local.get 6
                i32.const 1
                i32.add
                local.tee 2
                i32.eq
                br_if 4 (;@2;)
                local.get 2
                local.tee 5
                local.get 0
                i32.add
                i32.load8_u
                i32.const -128
                i32.xor
                i32.const 255
                i32.and
                local.tee 0
                i32.const 63
                i32.gt_u
                br_if 4 (;@2;)
                local.get 1
                local.get 6
                i32.const 2
                i32.add
                i32.store
                local.get 7
                i32.const 6
                i32.shl
                local.get 3
                i32.const 12
                i32.shl
                i32.or
                local.get 0
                i32.or
                return
              end
              local.get 3
              i32.const 194
              i32.lt_s
              br_if 1 (;@4;)
              local.get 0
              local.get 6
              i32.add
              i32.load8_u
              i32.const -128
              i32.xor
              i32.const 255
              i32.and
              local.tee 0
              i32.const 63
              i32.gt_u
              br_if 1 (;@4;)
              local.get 1
              local.get 6
              i32.const 1
              i32.add
              i32.store
              local.get 3
              i32.const 6
              i32.shl
              local.get 0
              i32.add
              i32.const 12288
              i32.sub
              return
            end
            local.get 6
            local.set 5
            br 2 (;@2;)
          end
          local.get 4
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
        end
        local.get 5
        local.get 6
        i32.sub
        i32.const 2
        i32.shl
        i32.const 364016
        i32.add
        i32.load
        local.get 1
        local.get 5
        i32.store
        return
      end
      i32.const 65533
      i32.const -1
      local.get 4
      i32.const -3
      i32.eq
      select
      local.set 3
    end
    local.get 1
    local.get 5
    i32.store
    local.get 3)
  ;; Function 1491
  ;; Public source: SkBitmap::SkBitmap(SkBitmap&&) | src/core/SkBitmap.cpp | match: exact
  (func $fn_1491 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.store
    local.get 0
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=4 align=4
    local.get 1
    i32.load offset=12
    local.set 2
    local.get 1
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 12
    i32.add
    local.tee 3
    local.get 2
    i32.store
    local.get 3
    local.get 1
    i64.load offset=16 align=4
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    i64.load offset=24 align=4
    i64.store offset=24 align=4
    local.get 1
    i32.const 4
    i32.add
    call $fn_762
    local.get 0)
  ;; Function 1492
  ;; Public source: SkResourceCache::remove(SkResourceCache::Rec*) | src/core/SkResourceCache.cpp | match: exact
  (func $fn_1492 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    local.set 11
    local.get 1
    i32.load offset=8
    local.tee 2
    local.get 0
    local.get 2
    select
    local.get 1
    i32.load offset=4
    local.tee 3
    i32.store offset=4
    local.get 3
    local.get 0
    local.get 3
    select
    local.get 2
    i32.store offset=8
    local.get 1
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.load offset=12
    local.set 5
    local.get 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    local.set 8
    block  ;; label = @1
      local.get 5
      i32.load offset=4
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 8
      i32.load offset=4
      local.tee 2
      local.get 2
      i32.const 1
      i32.le_u
      select
      local.tee 6
      local.get 3
      i32.const 1
      i32.sub
      i32.and
      local.set 2
      loop  ;; label = @2
        local.get 5
        i32.load offset=8
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 4
        i32.load
        local.tee 7
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 6
          local.get 7
          i32.eq
          if  ;; label = @4
            local.get 4
            i32.load offset=4
            local.tee 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            local.set 4
            i32.const 0
            local.set 3
            local.get 8
            i32.load
            local.tee 7
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 8
              local.get 3
              i32.const 2
              i32.shl
              local.tee 10
              i32.add
              i32.load
              local.get 4
              local.get 10
              i32.add
              i32.load
              i32.eq
              if  ;; label = @6
                local.get 7
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                i32.ne
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            local.get 5
            i32.load offset=4
            local.set 3
          end
          local.get 2
          local.get 3
          i32.const 0
          local.get 2
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 2
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 3
          i32.lt_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 5
      local.get 5
      i32.load
      i32.const 1
      i32.sub
      i32.store
      local.get 5
      i32.load offset=8
      local.tee 9
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      local.set 6
      local.get 9
      local.get 2
      local.get 5
      i32.load offset=4
      local.tee 4
      i32.const 0
      local.get 2
      i32.const 0
      i32.le_s
      select
      i32.add
      i32.const 1
      i32.sub
      local.tee 3
      i32.const 3
      i32.shl
      i32.add
      local.set 7
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          i32.load
          local.tee 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.set 8
          local.get 4
          i32.const 1
          i32.sub
          local.set 12
          local.get 3
          local.set 2
          loop  ;; label = @4
            block  ;; label = @5
              local.get 8
              local.get 10
              local.get 12
              i32.and
              local.tee 3
              i32.gt_s
              local.get 2
              local.get 3
              i32.le_s
              local.tee 13
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 8
                i32.le_s
                br_if 1 (;@5;)
                local.get 3
                local.get 8
                i32.lt_s
                local.get 13
                i32.or
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 9
              local.get 2
              local.get 4
              i32.const 0
              local.get 2
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.tee 2
              i32.const 3
              i32.shl
              i32.add
              local.tee 7
              i32.load
              local.tee 10
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 2
          local.get 8
          i32.ne
          if  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load
              if  ;; label = @6
                local.get 6
                local.get 7
                i32.load offset=4
                i32.store offset=4
                local.get 5
                i32.load offset=8
                local.set 9
                br 1 (;@5;)
              end
              local.get 6
              local.get 7
              i32.load offset=4
              i32.store offset=4
            end
            local.get 6
            local.get 10
            i32.store
            local.get 5
            i32.load offset=4
            local.set 4
          end
          local.get 9
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.set 6
          local.get 9
          local.get 2
          local.get 4
          i32.const 0
          local.get 2
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 3
          i32.shl
          i32.add
          local.set 7
          br 1 (;@2;)
        end
      end
      local.get 6
      i32.load
      if  ;; label = @2
        local.get 6
        i32.const 0
        i32.store
      end
      local.get 4
      i32.const 5
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      i32.load
      i32.const 2
      i32.shl
      local.get 4
      i32.gt_s
      br_if 0 (;@1;)
      local.get 5
      local.get 4
      i32.const 1
      i32.shr_u
      call $fn_5124
    end
    local.get 0
    local.get 0
    i32.load offset=20
    local.get 11
    i32.sub
    i32.store offset=20
    local.get 0
    local.get 0
    i32.load offset=32
    i32.const 1
    i32.sub
    i32.store offset=32
    local.get 1
    local.get 1
    i32.load
    i32.load offset=4
    call_indirect (type 0))
  ;; Function 1493
  ;; Public source: SkCanvas::drawImageRect(SkImage const*, SkRect const&, SkRect const&, SkSamplingOptions const&, SkPaint const*, SkCanvas::SrcRectConstraint) | src/core/SkCanvas.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_draw_image_rect, pencil_canvas_draw_image_rect_cubic
  (func $fn_1493 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local f32 f32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      f32.load offset=12
      local.get 3
      f32.load offset=4
      f32.sub
      local.tee 8
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      f32.load offset=8
      local.get 3
      f32.load
      f32.sub
      local.tee 7
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      local.get 7
      f32.sub
      local.get 8
      f32.mul
      local.tee 7
      local.get 7
      f32.ne
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=12
      local.get 2
      f32.load offset=4
      f32.sub
      local.tee 8
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=8
      local.get 2
      f32.load
      f32.sub
      local.tee 7
      f32.const 0x0p+0 (;=0;)
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      local.get 7
      f32.sub
      local.get 8
      f32.mul
      local.tee 7
      local.get 7
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 5
      local.get 6
      local.get 0
      i32.load
      i32.load offset=144
      call_indirect (type 13)
    end)
  ;; Function 1494
  (func $fn_1494 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 1
    i32.load offset=2628
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.and
        if  ;; label = @3
          local.get 5
          i32.eqz
          br_if 1 (;@2;)
          i32.const 1
          local.set 6
          local.get 5
          i32.load offset=44
          local.tee 5
          if (result i32)  ;; label = @4
            local.get 5
            i32.atomic.load offset=4
            i32.const 1
            i32.ne
          else
            i32.const 0
          end
          if  ;; label = @4
            global.get 0
            i32.const -64
            i32.add
            local.tee 5
            global.set 0
            local.get 5
            i32.const 56
            i32.add
            local.get 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            block  ;; label = @5
              local.get 1
              i32.load offset=2600
              local.tee 6
              local.get 1
              i32.load offset=2596
              i32.load offset=4
              i32.ne
              if  ;; label = @6
                i32.const 0
                local.set 6
                br 1 (;@5;)
              end
              local.get 5
              i32.load offset=60
              local.set 7
              local.get 5
              i32.load offset=56
              local.set 8
              local.get 6
              local.get 6
              i32.load
              i32.load offset=60
              call_indirect (type 1)
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 6
                br 1 (;@5;)
              end
              local.get 3
              if  ;; label = @6
                local.get 1
                i32.load offset=2596
                local.tee 6
                f32.load offset=12
                local.set 10
                local.get 6
                f32.load offset=28
                local.set 11
                local.get 6
                f32.load offset=60
                local.set 14
                local.get 6
                f32.load offset=16
                local.set 12
                local.get 6
                f32.load offset=32
                local.set 13
                local.get 6
                f32.load offset=64
                local.set 15
                local.get 6
                f32.load offset=24
                local.set 16
                local.get 6
                f32.load offset=40
                local.set 17
                local.get 6
                f32.load offset=72
                local.set 18
                local.get 5
                i32.const 128
                i32.store offset=52
                local.get 5
                local.get 18
                f32.store offset=48
                local.get 5
                local.get 17
                f32.store offset=44
                local.get 5
                local.get 16
                f32.store offset=40
                local.get 5
                local.get 15
                f32.store offset=36
                local.get 5
                local.get 13
                f32.store offset=32
                local.get 5
                local.get 12
                f32.store offset=28
                local.get 5
                local.get 14
                f32.store offset=24
                local.get 5
                local.get 11
                f32.store offset=20
                local.get 5
                local.get 10
                f32.store offset=16
                local.get 5
                i32.const 16
                i32.add
                call $fn_252
                i32.const 12
                i32.and
                if  ;; label = @7
                  i32.const 0
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 5
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=8
                local.get 1
                i32.load offset=2596
                local.tee 6
                f32.load offset=12
                local.set 10
                local.get 6
                f32.load offset=28
                local.set 11
                local.get 6
                f32.load offset=60
                local.set 14
                local.get 6
                f32.load offset=16
                local.set 12
                local.get 6
                f32.load offset=32
                local.set 13
                local.get 6
                f32.load offset=64
                local.set 15
                local.get 6
                f32.load offset=24
                local.set 16
                local.get 6
                f32.load offset=40
                local.set 17
                local.get 6
                f32.load offset=72
                local.set 18
                local.get 5
                i32.const 128
                i32.store offset=52
                local.get 5
                local.get 18
                f32.store offset=48
                local.get 5
                local.get 17
                f32.store offset=44
                local.get 5
                local.get 16
                f32.store offset=40
                local.get 5
                local.get 15
                f32.store offset=36
                local.get 5
                local.get 13
                f32.store offset=32
                local.get 5
                local.get 12
                f32.store offset=28
                local.get 5
                local.get 14
                f32.store offset=24
                local.get 5
                local.get 11
                f32.store offset=20
                local.get 5
                local.get 10
                f32.store offset=16
                local.get 3
                f32.load
                local.set 15
                local.get 5
                f32.load offset=24
                local.set 10
                local.get 3
                f32.load offset=8
                local.set 13
                local.get 5
                f32.load offset=16
                local.set 11
                local.get 5
                local.get 5
                f32.load offset=36
                local.tee 12
                local.get 5
                f32.load offset=32
                local.tee 16
                local.get 3
                f32.load offset=12
                f32.mul
                f32.add
                local.tee 14
                local.get 12
                local.get 16
                local.get 3
                f32.load offset=4
                f32.mul
                f32.add
                local.tee 12
                local.get 12
                local.get 14
                f32.lt
                local.tee 6
                select
                f32.store offset=12 align=1
                local.get 5
                local.get 10
                local.get 11
                local.get 13
                f32.mul
                f32.add
                local.tee 13
                local.get 10
                local.get 11
                local.get 15
                f32.mul
                f32.add
                local.tee 10
                local.get 10
                local.get 13
                f32.lt
                local.tee 9
                select
                f32.store offset=8 align=1
                local.get 5
                local.get 12
                local.get 14
                local.get 6
                select
                f32.store offset=4 align=1
                local.get 5
                local.get 10
                local.get 13
                local.get 9
                select
                f32.store align=1
                block  ;; label = @7
                  local.get 8
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    i32.const 0
                    local.set 6
                    local.get 7
                    i32.const 0
                    i32.gt_s
                    br_if 1 (;@7;)
                  end
                  i32.const 0
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 5
                f32.load offset=8
                local.tee 10
                local.get 8
                f32.convert_i32_s
                f32.ge
                i32.eqz
                br_if 1 (;@5;)
                local.get 5
                f32.load
                local.tee 11
                f32.const 0x0p+0 (;=0;)
                f32.le
                i32.eqz
                br_if 1 (;@5;)
                local.get 10
                local.get 11
                f32.gt
                i32.eqz
                br_if 1 (;@5;)
                local.get 5
                f32.load offset=4
                local.tee 10
                local.get 5
                f32.load offset=12
                local.tee 11
                f32.lt
                i32.eqz
                br_if 1 (;@5;)
                local.get 10
                f32.const 0x0p+0 (;=0;)
                f32.le
                i32.eqz
                br_if 1 (;@5;)
                local.get 11
                local.get 7
                f32.convert_i32_s
                f32.ge
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 2
              if  ;; label = @6
                local.get 2
                i32.load8_u offset=48
                i32.const 64
                i32.and
                if  ;; label = @7
                  i32.const 0
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 2
                i32.load offset=8
                if  ;; label = @7
                  i32.const 0
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 2
                i32.load
                if  ;; label = @7
                  i32.const 0
                  local.set 6
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 6
                local.get 2
                i32.load offset=16
                br_if 1 (;@5;)
              end
              local.get 2
              i32.const 1
              local.get 4
              i32.const 2
              i32.and
              local.get 4
              i32.const 1
              i32.and
              select
              call $fn_5151
              local.set 6
            end
            local.get 5
            i32.const -64
            i32.sub
            global.set 0
            local.get 6
            i32.const 1
            i32.xor
            local.set 6
          end
          local.get 1
          i32.load offset=2628
          local.get 6
          call $fn_510
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 1
        call $fn_510
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      i32.const 8
      i32.and
      if (result i32)  ;; label = @2
        i32.const 1
      else
        local.get 1
        i32.load offset=2596
        i32.load offset=4
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=72
        call_indirect (type 1)
        i32.const 1
        i32.xor
      end
      call $fn_761
      drop
      local.get 0
      i32.const 1
      i32.store8 offset=60
      return
    end
    local.get 0
    i32.const 0
    i32.store8
    local.get 0
    i32.const 0
    i32.store8 offset=60)
  ;; Function 1495
  ;; Direct call path from pencil_shader_make_blend
  ;; Direct callers in the API: pencil_shader_make_blend
  (func $via_shader_make_blend_1495 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 3
      i32.load
      local.tee 4
      if  ;; label = @2
        local.get 2
        i32.load
        local.tee 5
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            br_table 0 (;@4;) 2 (;@2;) 1 (;@3;) 3 (;@1;)
          end
          local.get 0
          i32.const 0
          call $via_shader_make_blend_1540
          return
        end
        local.get 2
        i32.const 0
        i32.store
        local.get 0
        local.get 5
        i32.store
        return
      end
      local.get 3
      i32.const 0
      i32.store
      local.get 0
      local.get 4
      i32.store
      return
    end
    i32.const 20
    call $allocate_or_abort_207
    local.set 4
    local.get 2
    i32.const 0
    i32.store
    local.get 3
    i32.load
    local.set 2
    local.get 3
    i32.const 0
    i32.store
    local.get 4
    i32.const 1
    i32.store offset=4
    local.get 4
    i32.const 939912
    i32.store
    local.get 4
    local.tee 3
    local.get 1
    i32.store offset=16
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 5
    i32.store offset=8
    local.get 3
    i32.const 939984
    i32.store
    local.get 0
    local.get 3
    i32.store)
  ;; Function 1496
  ;; Public source: SkShaders::MatrixRec::MatrixRec(SkMatrix const&) | src/shaders/SkShaderBase.cpp | match: exact
  (func $fn_1496 (type 3) (param i32 i32) (result i32)
    (local v128 i64)
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 1
    v128.load offset=16 align=4
    local.set 2
    local.get 1
    i64.load offset=32 align=4
    local.set 3
    local.get 0
    i32.const 1
    i32.store16 offset=120
    local.get 0
    i64.const 69784829952
    i64.store offset=112 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=96 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=80 align=4
    local.get 0
    i64.const 69784829952
    i64.store offset=72 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=56 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=4
    local.get 0
    local.get 3
    i64.store offset=32 align=4
    local.get 0
    local.get 2
    v128.store offset=16 align=4
    local.get 0)
  ;; Function 1497
  ;; Public source: SkBlendMode_AsCoeff(SkBlendMode, SkBlendModeCoeff*, SkBlendModeCoeff*) | src/core/SkBlendMode.cpp | match: exact
  (func $fn_1497 (type 5) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 0
      i32.const 14
      i32.gt_s
      br_if 0 (;@1;)
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 3
        i32.shl
        i32.const 361872
        i32.add
        i32.load
        i32.store
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.const 3
      i32.shl
      i32.const 361872
      i32.add
      i32.load offset=4
      i32.store
    end
    local.get 0
    i32.const 15
    i32.lt_s)
  ;; Function 1498
  ;; Public source: SkPaint::nothingToDraw() const | src/core/SkPaint.cpp | match: close
  (func $fn_1498 (type 1) (param i32) (result i32)
    (local i32 i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.store8 offset=12
            local.get 2
            i32.const 3
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 2
          i32.const 8
          i32.add
          local.get 1
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          i32.const 1
          local.set 1
          local.get 2
          i32.load8_u offset=12
          i32.const 1
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=8
          local.tee 3
          i32.const 12
          i32.gt_u
          br_if 1 (;@2;)
          i32.const 1
          local.get 3
          i32.shl
          i32.const 4888
          i32.and
          br_if 0 (;@3;)
          local.get 3
          i32.const 2
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        f32.load offset=36
        f32.const 0x1.fep+7 (;=255;)
        f32.mul
        f64.promote_f32
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        f64.floor
        f32.demote_f64
        local.tee 4
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 4
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 4
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 4
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.const 255
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=12
        local.tee 1
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=16
        i32.eqz
        local.set 1
        br 1 (;@1;)
      end
      i32.const 0
      local.set 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 1499
  ;; Public source: SkPaint::setBlender(sk_sp<SkBlender>) | src/core/SkPaint.cpp | match: likely
  ;; Direct callers in the API: pencil_paint_set_blender
  (func $fn_1499 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=20
    local.set 1
    local.get 0
    local.get 2
    i32.store offset=20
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

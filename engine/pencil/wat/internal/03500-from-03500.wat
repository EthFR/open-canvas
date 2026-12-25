  ;; Function 3500
  ;; Public source: cff_cmap_unicode_done | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1580, 1691, 1921
  (func $fn_3500 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load
    i32.load offset=100
    local.set 1
    local.get 0
    i32.load offset=20
    local.tee 2
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 1
      i32.load offset=8
      call_indirect (type 2)
    end
    local.get 0
    i64.const 0
    i64.store offset=16 align=4)
  ;; Function 3501
  ;; Public source: skia_private::TArray<SkPoint, true>::operator=(skia_private::TArray<SkPoint, true>&&) | src/core/SkPathBuilder.cpp | match: exact
  (func $fn_3501 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=4
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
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
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.and
          local.get 1
          i32.load offset=8
          i32.const -2
          i32.and
          i32.or
          i32.store offset=8
          local.get 1
          local.get 1
          i32.load offset=8
          i32.const 1
          i32.and
          i32.store offset=8
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 0
          local.get 1
          i32.load offset=4
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.load offset=4
        local.tee 2
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.shr_u
        i32.gt_s
        if (result i32)  ;; label = @3
          local.get 2
          i32.const 536870912
          i32.ge_u
          if  ;; label = @4
            call $fn_230
            local.get 0
            i32.load offset=4
            local.set 4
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
          local.get 2
          local.get 4
          i32.add
          f64.const 0x1p+0 (;=1;)
          call $fn_220
          local.get 3
          i32.load offset=12
          local.set 5
          local.get 3
          i32.load offset=8
          local.set 2
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            i32.const 3
            i32.shl
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 0
            i32.load
            local.get 4
            memory.copy
          end
          local.get 0
          i32.load8_u offset=8
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 0
            i32.load
            call $free_if_nonzero_208
          end
          local.get 0
          local.get 2
          i32.store
          local.get 0
          local.get 5
          i32.const 2
          i32.shr_u
          i32.const 1
          i32.or
          i32.store offset=8
          local.get 1
          i32.load offset=4
        else
          local.get 2
        end
        i32.store offset=4
        local.get 1
        i32.load offset=4
        i32.const 3
        i32.shl
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.get 1
        i32.load
        local.get 2
        memory.copy
      end
      local.get 1
      i32.const 0
      i32.store offset=4
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 3502
  (func $fn_3502 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 256
    i32.add
    local.get 1
    i32.const 256
    i32.add
    call $fn_5660
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=304
      local.get 1
      i32.load offset=304
      local.tee 2
      local.get 0
      i32.load offset=308
      i32.const 1
      i32.shr_u
      i32.gt_s
      if  ;; label = @2
        local.get 3
        i64.const 2147483647
        i64.store offset=24
        local.get 3
        i32.const 1
        i32.store offset=16
        local.get 3
        i32.const 8
        i32.add
        local.get 3
        i32.const 16
        i32.add
        local.get 2
        f64.const 0x1p+0 (;=1;)
        call $fn_220
        local.get 3
        i32.load offset=12
        local.set 2
        local.get 3
        i32.load offset=8
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load offset=304
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 0
          i32.load offset=300
          local.get 5
          memory.copy
        end
        local.get 0
        i32.load8_u offset=308
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load offset=300
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 4
        i32.store offset=300
        local.get 0
        i32.const 2147483647
        local.get 2
        local.get 2
        i32.const 2147483647
        i32.ge_u
        select
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=308
        local.get 1
        i32.load offset=304
        local.set 2
      end
      local.get 0
      local.get 2
      i32.store offset=304
      local.get 2
      i32.eqz
      local.tee 4
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=300
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=300
      local.get 5
      local.get 2
      memory.copy
    end
    local.get 0
    i32.const 376
    i32.add
    local.get 1
    i32.const 376
    i32.add
    call $fn_1789
    local.get 0
    local.get 1
    i32.load offset=403 align=1
    i32.store offset=403 align=1
    local.get 0
    local.get 1
    v128.load offset=388 align=4
    v128.store offset=388 align=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 3503
  ;; Public source: SkString::equals(char const*) const | src/core/SkString.cpp | match: exact
  (func $fn_3503 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load
      i32.load
      i32.eqz
      return
    end
    local.get 0
    i32.load
    local.tee 2
    i32.load
    local.get 1
    call $fn_218
    local.tee 0
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 2
    i32.const 8
    i32.add
    local.get 1
    local.get 0
    call $fn_219
    i32.eqz)
  ;; Function 3504
  (func $fn_3504 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 17
    global.set 0
    local.get 17
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=20
    local.set 7
    local.get 0
    i32.load
    local.tee 45
    i32.load offset=776
    local.set 18
    local.get 45
    i32.load offset=104
    local.tee 12
    i32.load offset=28
    local.set 31
    local.get 1
    i32.load16_u offset=2
    local.set 23
    local.get 17
    i32.const 0
    i32.store offset=4
    local.get 23
    i32.const 1
    i32.and
    local.get 23
    i32.const 4
    i32.add
    local.tee 15
    i32.const 131070
    i32.and
    local.set 21
    local.get 1
    i32.load offset=4
    local.set 3
    loop  ;; label = @1
      local.get 2
      local.get 5
      i32.const 3
      i32.shl
      local.tee 6
      i32.add
      local.tee 13
      local.get 3
      local.get 6
      i32.add
      local.tee 11
      i32.load
      i32.const 6
      i32.shl
      i32.store
      local.get 13
      local.get 11
      i32.load offset=4
      i32.const 6
      i32.shl
      i32.store offset=4
      local.get 2
      local.get 6
      i32.const 8
      i32.or
      local.tee 6
      i32.add
      local.tee 13
      local.get 3
      local.get 6
      i32.add
      local.tee 6
      i32.load
      i32.const 6
      i32.shl
      i32.store
      local.get 13
      local.get 6
      i32.load offset=4
      i32.const 6
      i32.shl
      i32.store offset=4
      local.get 5
      i32.const 2
      i32.add
      local.set 5
      local.get 8
      i32.const 2
      i32.add
      local.tee 8
      local.get 21
      i32.ne
      br_if 0 (;@1;)
    end
    if  ;; label = @1
      local.get 2
      local.get 5
      i32.const 3
      i32.shl
      local.tee 5
      i32.add
      local.tee 8
      local.get 3
      local.get 5
      i32.add
      local.tee 3
      i32.load
      i32.const 6
      i32.shl
      i32.store
      local.get 8
      local.get 3
      i32.load offset=4
      i32.const 6
      i32.shl
      i32.store offset=4
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 45
        i32.load8_u offset=773
        i32.eqz
        br_if 0 (;@2;)
        local.get 18
        i32.eqz
        if  ;; label = @3
          i32.const 6
          local.set 5
          br 2 (;@1;)
        end
        i32.const 0
        local.set 5
        local.get 7
        local.get 18
        i32.load offset=72
        i32.ge_u
        br_if 1 (;@1;)
        local.get 18
        i32.load offset=80
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.tee 3
        i32.load offset=4
        local.tee 8
        local.get 3
        i32.load
        local.tee 3
        i32.eq
        br_if 1 (;@1;)
        local.get 12
        local.get 3
        call $fn_312
        local.tee 5
        br_if 1 (;@1;)
        local.get 17
        local.get 12
        local.get 8
        local.get 3
        i32.sub
        local.tee 8
        call $fn_453
        local.tee 5
        i32.store offset=12
        local.get 5
        br_if 1 (;@1;)
        i32.const 5
        i32.const 4
        local.get 18
        i32.load8_u offset=76
        select
        local.get 8
        i32.gt_u
        if  ;; label = @3
          local.get 17
          i32.const 8
          i32.store offset=12
          br 1 (;@2;)
        end
        local.get 12
        i32.load
        local.set 7
        local.get 12
        i32.load offset=32
        local.get 12
        call $fn_511
        local.set 9
        block  ;; label = @3
          local.get 8
          block (result i32)  ;; label = @4
            local.get 18
            i32.load8_u offset=76
            if  ;; label = @5
              i32.const 0
              local.set 5
              local.get 12
              local.get 12
              i32.load offset=36
              local.get 12
              i32.load offset=32
              local.tee 3
              i32.const 2
              i32.add
              i32.gt_u
              if (result i32)  ;; label = @6
                local.get 3
                i32.load8_u offset=2
                local.get 3
                i32.load8_u offset=1
                i32.const 8
                i32.shl
                local.get 3
                i32.load8_u
                i32.const 16
                i32.shl
                i32.or
                i32.or
                local.set 5
                local.get 3
                i32.const 3
                i32.add
              else
                local.get 3
              end
              i32.store offset=32
              local.get 5
              br 1 (;@4;)
            end
            local.get 12
            call $fn_511
          end
          local.tee 21
          i32.ge_u
          if  ;; label = @4
            local.get 9
            i32.extend16_s
            local.tee 9
            i32.const 4095
            i32.and
            local.tee 46
            i32.const 2
            i32.shl
            local.tee 27
            local.get 8
            i32.le_u
            br_if 1 (;@3;)
          end
          local.get 17
          i32.const 8
          i32.store offset=12
          br 1 (;@2;)
        end
        local.get 18
        i32.load offset=88
        local.set 20
        local.get 18
        i32.load
        i32.const 12
        i32.mul
        local.tee 5
        local.get 15
        i32.const 2
        i32.shl
        local.tee 49
        local.get 23
        i32.const 7
        i32.add
        i32.const 131068
        i32.and
        i32.add
        local.get 15
        i32.const 5
        i32.shl
        i32.add
        i32.add
        local.tee 3
        local.get 18
        i32.load offset=92
        local.tee 8
        i32.gt_u
        if  ;; label = @3
          local.get 18
          local.get 31
          i32.const 1
          local.get 8
          local.get 3
          local.get 20
          local.get 17
          i32.const 12
          i32.add
          call $fn_276
          local.tee 20
          i32.store offset=88
          local.get 17
          i32.load offset=12
          br_if 1 (;@2;)
          local.get 18
          local.get 3
          i32.store offset=92
        end
        local.get 5
        local.get 20
        i32.add
        local.set 19
        i32.const 0
        local.set 3
        local.get 15
        i32.const 3
        i32.shl
        local.tee 34
        if  ;; label = @3
          local.get 19
          i32.const 0
          local.get 34
          memory.fill
        end
        local.get 7
        i32.sub
        local.get 21
        i32.add
        local.set 35
        local.get 19
        local.get 34
        i32.add
        local.tee 33
        local.get 15
        i32.const 2
        i32.shl
        i32.add
        local.set 54
        local.get 20
        local.get 18
        i32.load
        local.tee 7
        i32.const 2
        i32.shl
        local.tee 8
        i32.add
        local.tee 36
        local.get 8
        i32.add
        local.set 37
        local.get 15
        i32.const 131070
        i32.and
        local.set 21
        local.get 23
        i32.const 1
        i32.and
        local.get 33
        local.get 34
        i32.add
        local.tee 50
        local.get 49
        i32.add
        local.tee 13
        local.get 34
        i32.add
        local.set 11
        local.get 1
        i32.load offset=4
        local.set 8
        loop  ;; label = @3
          local.get 13
          local.get 3
          i32.const 3
          i32.shl
          local.tee 6
          i32.add
          local.tee 22
          local.get 6
          local.get 8
          i32.add
          local.tee 47
          i32.load
          i32.const 16
          i32.shl
          i32.store
          local.get 22
          local.get 47
          i32.load offset=4
          i32.const 16
          i32.shl
          i32.store offset=4
          local.get 13
          local.get 6
          i32.const 8
          i32.or
          local.tee 6
          i32.add
          local.tee 22
          local.get 6
          local.get 8
          i32.add
          local.tee 6
          i32.load
          i32.const 16
          i32.shl
          i32.store
          local.get 22
          local.get 6
          i32.load offset=4
          i32.const 16
          i32.shl
          i32.store offset=4
          local.get 3
          i32.const 2
          i32.add
          local.set 3
          local.get 4
          i32.const 2
          i32.add
          local.tee 4
          local.get 21
          i32.ne
          br_if 0 (;@3;)
        end
        if  ;; label = @3
          local.get 13
          local.get 3
          i32.const 3
          i32.shl
          local.tee 3
          i32.add
          local.tee 4
          local.get 3
          local.get 8
          i32.add
          local.tee 3
          i32.load
          i32.const 16
          i32.shl
          i32.store
          local.get 4
          local.get 3
          i32.load offset=4
          i32.const 16
          i32.shl
          i32.store offset=4
        end
        local.get 12
        i32.load offset=32
        local.set 8
        block  ;; label = @3
          local.get 9
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 12
            i32.load offset=36
            local.set 3
            br 1 (;@3;)
          end
          local.get 12
          local.get 12
          i32.load
          local.tee 3
          local.get 35
          i32.add
          local.get 12
          i32.load offset=36
          local.tee 4
          local.get 35
          local.get 4
          local.get 3
          i32.sub
          i32.lt_u
          select
          i32.store offset=32
          local.get 12
          local.get 17
          i32.const 4
          i32.add
          local.get 50
          local.get 15
          call $fn_2607
          local.set 42
          local.get 12
          i32.load offset=32
          local.get 12
          local.get 12
          i32.load
          local.tee 4
          local.get 8
          local.get 3
          i32.sub
          local.tee 8
          i32.add
          local.get 12
          i32.load offset=36
          local.tee 3
          local.get 8
          local.get 3
          local.get 4
          i32.sub
          i32.lt_u
          select
          local.tee 8
          i32.store offset=32
          local.get 4
          i32.sub
          local.set 35
        end
        block  ;; label = @3
          local.get 3
          local.get 8
          i32.sub
          local.get 27
          i32.ge_u
          if  ;; label = @4
            local.get 19
            local.get 15
            i32.const 2
            i32.shl
            i32.add
            local.set 16
            local.get 46
            if  ;; label = @5
              local.get 50
              local.get 15
              i32.const 1
              i32.shl
              i32.add
              local.set 55
              local.get 18
              i32.load offset=68
              local.set 56
              local.get 16
              local.get 20
              local.get 23
              i32.const 36
              i32.mul
              i32.add
              local.get 5
              i32.add
              i32.const 144
              i32.add
              local.tee 3
              i32.lt_u
              local.get 20
              local.get 23
              i32.const 28
              i32.mul
              i32.add
              local.get 5
              i32.add
              i32.const 116
              i32.add
              local.tee 4
              local.get 33
              i32.lt_u
              i32.and
              local.get 4
              local.get 16
              i32.lt_u
              local.get 3
              local.get 19
              i32.gt_u
              i32.and
              i32.or
              local.set 65
              local.get 11
              local.get 34
              i32.add
              local.tee 27
              local.get 11
              i32.lt_u
              if (result i32)  ;; label = @6
                local.get 13
                local.get 20
                local.get 23
                i32.const 37
                i32.mul
                i32.add
                local.get 5
                i32.add
                i32.const 148
                i32.add
                i32.lt_u
              else
                i32.const 0
              end
              local.set 66
              local.get 15
              i32.const 131068
              i32.and
              local.set 21
              local.get 15
              i32.const 131070
              i32.and
              local.set 47
              local.get 37
              i32.const 4
              i32.add
              local.set 67
              local.get 20
              i32.const 4
              i32.add
              local.set 68
              local.get 23
              i32.const 3
              i32.add
              local.set 69
              local.get 20
              local.get 7
              i32.const 2
              i32.shl
              i32.add
              local.set 70
              local.get 20
              local.get 7
              i32.const 3
              i32.shl
              i32.add
              local.set 71
              i32.const 0
              local.set 22
              loop  ;; label = @6
                local.get 8
                i32.const 4
                i32.add
                local.set 5
                local.get 8
                i32.load8_u
                local.get 8
                i32.load8_u offset=1
                local.set 73
                local.get 8
                i32.load8_u offset=2
                i32.const 8
                i32.shl
                local.tee 3
                local.get 8
                i32.load8_u offset=3
                i32.or
                local.tee 4
                local.set 9
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.const 57343
                      i32.and
                      local.tee 26
                      local.get 18
                      i32.load offset=60
                      local.tee 4
                      i32.ge_u
                      br_if 0 (;@9;)
                      local.get 56
                      local.get 9
                      i32.const 4095
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 10
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        local.set 8
                        br 3 (;@7;)
                      end
                      local.get 10
                      i32.const -131072
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 5
                      local.set 8
                      br 1 (;@8;)
                    end
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.extend16_s
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 18
                              i32.load
                              local.tee 6
                              i32.const 1
                              i32.shl
                              local.tee 3
                              local.get 51
                              i32.const -1
                              i32.xor
                              local.get 46
                              i32.add
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 12
                              i32.load offset=36
                              local.get 5
                              i32.sub
                              i32.le_u
                              if  ;; label = @14
                                local.get 6
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 6
                                  local.get 20
                                  br 6 (;@9;)
                                end
                                i32.const 0
                                local.set 4
                                local.get 6
                                i32.const 4
                                i32.lt_u
                                br_if 2 (;@12;)
                                local.get 5
                                local.get 20
                                local.get 6
                                i32.const 2
                                i32.shl
                                i32.add
                                i32.lt_u
                                local.get 3
                                local.get 8
                                i32.add
                                i32.const 4
                                i32.add
                                local.get 20
                                i32.gt_u
                                i32.and
                                br_if 2 (;@12;)
                                local.get 5
                                local.get 6
                                i32.const -4
                                i32.and
                                local.tee 4
                                i32.const 1
                                i32.shl
                                i32.add
                                local.set 3
                                i32.const 0
                                local.set 8
                                loop  ;; label = @15
                                  local.get 20
                                  local.get 8
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.get 5
                                  local.get 8
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  v128.load64_zero align=1
                                  local.tee 85
                                  i32.const 8
                                  i16x8.shl
                                  local.get 85
                                  local.get 85
                                  i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
                                  i16x8.extend_low_i8x16_u
                                  v128.or
                                  i32x4.extend_low_i16x8_s
                                  i32.const 2
                                  i32x4.shl
                                  v128.store align=4
                                  local.get 8
                                  i32.const 4
                                  i32.add
                                  local.tee 8
                                  local.get 4
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 4
                                local.get 6
                                i32.ne
                                br_if 3 (;@11;)
                                br 4 (;@10;)
                              end
                              local.get 17
                              i32.const 8
                              i32.store offset=12
                              br 10 (;@3;)
                            end
                            local.get 4
                            local.get 9
                            i32.const 4095
                            i32.and
                            local.tee 3
                            i32.gt_u
                            if  ;; label = @13
                              local.get 18
                              i32.load offset=64
                              local.get 18
                              i32.load
                              local.tee 6
                              local.get 3
                              i32.mul
                              i32.const 2
                              i32.shl
                              i32.add
                              br 4 (;@9;)
                            end
                            local.get 17
                            i32.const 8
                            i32.store offset=12
                            br 9 (;@3;)
                          end
                          local.get 5
                          local.set 3
                        end
                        local.get 4
                        i32.const 1
                        i32.or
                        local.set 5
                        local.get 6
                        i32.const 1
                        i32.and
                        if  ;; label = @11
                          local.get 20
                          local.get 4
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 3
                          i32.load16_u align=1
                          local.tee 8
                          i32.const 8
                          i32.shl
                          local.get 8
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.extend16_s
                          i32.const 2
                          i32.shl
                          i32.store
                          local.get 5
                          local.set 4
                          local.get 3
                          i32.const 2
                          i32.add
                          local.set 3
                        end
                        local.get 5
                        local.get 6
                        i32.eq
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 20
                          local.get 4
                          i32.const 2
                          i32.shl
                          local.tee 5
                          i32.add
                          local.get 3
                          i32.load16_u align=1
                          local.tee 8
                          i32.const 8
                          i32.shl
                          local.get 8
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.extend16_s
                          i32.const 2
                          i32.shl
                          i32.store
                          local.get 5
                          local.get 68
                          i32.add
                          local.get 3
                          i32.load16_u offset=2 align=1
                          local.tee 5
                          i32.const 8
                          i32.shl
                          local.get 5
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.extend16_s
                          i32.const 2
                          i32.shl
                          i32.store
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 3
                          local.get 4
                          i32.const 2
                          i32.add
                          local.tee 4
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 3
                      local.set 5
                      local.get 20
                    end
                    local.set 10
                    block  ;; label = @9
                      local.get 9
                      i32.const 16384
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        local.set 8
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 12
                          i32.load offset=36
                          local.get 5
                          i32.sub
                          local.get 51
                          i32.const -1
                          i32.xor
                          local.get 46
                          i32.add
                          local.get 6
                          i32.add
                          i32.const 2
                          i32.shl
                          i32.ge_u
                          if  ;; label = @12
                            local.get 6
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              local.set 8
                              br 4 (;@9;)
                            end
                            i32.const 0
                            local.set 7
                            local.get 6
                            i32.const 4
                            i32.lt_u
                            if  ;; label = @13
                              local.get 5
                              local.set 3
                              br 2 (;@11;)
                            end
                            local.get 5
                            local.get 6
                            i32.const 1
                            i32.shl
                            i32.add
                            local.get 36
                            i32.gt_u
                            if  ;; label = @13
                              local.get 5
                              local.tee 3
                              local.get 70
                              local.get 6
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.lt_u
                              br_if 2 (;@11;)
                            end
                            local.get 5
                            local.get 6
                            i32.const -4
                            i32.and
                            local.tee 7
                            i32.const 1
                            i32.shl
                            i32.add
                            local.set 3
                            i32.const 0
                            local.set 8
                            loop  ;; label = @13
                              local.get 36
                              local.get 8
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 5
                              local.get 8
                              i32.const 1
                              i32.shl
                              i32.add
                              v128.load64_zero align=1
                              local.tee 85
                              i32.const 8
                              i16x8.shl
                              local.get 85
                              local.get 85
                              i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
                              i16x8.extend_low_i8x16_u
                              v128.or
                              i32x4.extend_low_i16x8_s
                              i32.const 2
                              i32x4.shl
                              v128.store align=4
                              local.get 8
                              i32.const 4
                              i32.add
                              local.tee 8
                              local.get 7
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 6
                            local.get 7
                            i32.ne
                            br_if 1 (;@11;)
                            local.get 7
                            i32.const 1
                            i32.sub
                            local.set 7
                            br 2 (;@10;)
                          end
                          local.get 17
                          i32.const 8
                          i32.store offset=12
                          br 8 (;@3;)
                        end
                        local.get 7
                        i32.const 1
                        i32.or
                        local.set 4
                        local.get 6
                        i32.const 1
                        i32.and
                        if (result i32)  ;; label = @11
                          local.get 36
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 3
                          i32.load16_u align=1
                          local.tee 8
                          i32.const 8
                          i32.shl
                          local.get 8
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.extend16_s
                          i32.const 2
                          i32.shl
                          i32.store
                          local.get 3
                          i32.const 2
                          i32.add
                          local.set 3
                          local.get 4
                        else
                          local.get 7
                        end
                        local.set 8
                        local.get 4
                        local.get 6
                        i32.eq
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 36
                          local.get 8
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 3
                          i32.load16_u align=1
                          local.tee 4
                          i32.const 8
                          i32.shl
                          local.get 4
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.extend16_s
                          i32.const 2
                          i32.shl
                          i32.store
                          local.get 36
                          local.get 8
                          i32.const 1
                          i32.add
                          local.tee 7
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 3
                          i32.load16_u offset=2 align=1
                          local.tee 4
                          i32.const 8
                          i32.shl
                          local.get 4
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.extend16_s
                          i32.const 2
                          i32.shl
                          i32.store
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 3
                          local.get 8
                          i32.const 2
                          i32.add
                          local.tee 8
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      i32.const 0
                      local.set 4
                      block  ;; label = @10
                        local.get 6
                        i32.const 8
                        i32.lt_u
                        if  ;; label = @11
                          local.get 3
                          local.set 8
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 37
                          local.get 5
                          local.get 6
                          local.get 7
                          i32.add
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.const 2
                          i32.add
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 3
                          local.get 71
                          local.get 6
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 3
                          local.set 8
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get 6
                        i32.const -4
                        i32.and
                        local.tee 4
                        i32.const 1
                        i32.shl
                        i32.add
                        local.set 8
                        i32.const 0
                        local.set 5
                        loop  ;; label = @11
                          local.get 37
                          local.get 5
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 3
                          local.get 5
                          i32.const 1
                          i32.shl
                          i32.add
                          v128.load64_zero align=1
                          local.tee 85
                          i32.const 8
                          i16x8.shl
                          local.get 85
                          local.get 85
                          i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
                          i16x8.extend_low_i8x16_u
                          v128.or
                          i32x4.extend_low_i16x8_s
                          i32.const 2
                          i32x4.shl
                          v128.store align=4
                          local.get 5
                          i32.const 4
                          i32.add
                          local.tee 5
                          local.get 4
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 4
                        local.get 6
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 4
                      i32.const 1
                      i32.or
                      local.set 3
                      local.get 6
                      i32.const 1
                      i32.and
                      if  ;; label = @10
                        local.get 37
                        local.get 4
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 8
                        i32.load16_u align=1
                        local.tee 5
                        i32.const 8
                        i32.shl
                        local.get 5
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.extend16_s
                        i32.const 2
                        i32.shl
                        i32.store
                        local.get 3
                        local.set 4
                        local.get 8
                        i32.const 2
                        i32.add
                        local.set 8
                      end
                      local.get 3
                      local.get 6
                      i32.eq
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 37
                        local.get 4
                        i32.const 2
                        i32.shl
                        local.tee 3
                        i32.add
                        local.get 8
                        i32.load16_u align=1
                        local.tee 5
                        i32.const 8
                        i32.shl
                        local.get 5
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.extend16_s
                        i32.const 2
                        i32.shl
                        i32.store
                        local.get 3
                        local.get 67
                        i32.add
                        local.get 8
                        i32.load16_u offset=2 align=1
                        local.tee 3
                        i32.const 8
                        i32.shl
                        local.get 3
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.extend16_s
                        i32.const 2
                        i32.shl
                        i32.store
                        local.get 8
                        i32.const 4
                        i32.add
                        local.set 8
                        local.get 4
                        i32.const 2
                        i32.add
                        local.tee 4
                        local.get 6
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 18
                    local.get 9
                    local.get 10
                    local.get 36
                    local.get 37
                    call $fn_5663
                    local.set 10
                    local.get 26
                    local.get 18
                    i32.load offset=60
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 56
                    local.get 9
                    i32.const 4095
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 10
                    i32.store
                  end
                  local.get 10
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  i32.load offset=32
                  local.set 74
                  local.get 12
                  local.get 12
                  i32.load
                  local.tee 57
                  local.get 35
                  i32.add
                  local.get 12
                  i32.load offset=36
                  local.tee 3
                  local.get 35
                  local.get 3
                  local.get 57
                  i32.sub
                  i32.lt_u
                  select
                  i32.store offset=32
                  block (result i32)  ;; label = @8
                    local.get 9
                    i32.const 8192
                    i32.and
                    if  ;; label = @9
                      local.get 12
                      local.get 17
                      i32.const 8
                      i32.add
                      local.get 55
                      local.get 15
                      call $fn_2607
                      local.set 7
                      local.get 17
                      i32.load offset=8
                      local.set 5
                      local.get 7
                      br 1 (;@8;)
                    end
                    local.get 17
                    local.get 17
                    i32.load offset=4
                    local.tee 5
                    i32.store offset=8
                    local.get 42
                    local.set 7
                    local.get 22
                  end
                  local.set 43
                  local.get 12
                  local.get 5
                  local.get 15
                  local.get 5
                  select
                  local.tee 3
                  local.get 33
                  local.get 15
                  call $fn_3505
                  local.set 26
                  local.get 12
                  local.get 3
                  local.get 54
                  local.get 15
                  call $fn_3505
                  local.set 30
                  block  ;; label = @8
                    local.get 7
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 30
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 26
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 7
                        i32.const -1
                        i32.ne
                        if  ;; label = @11
                          i32.const 0
                          local.set 4
                          i32.const 0
                          local.set 6
                          i32.const 0
                          local.set 3
                          local.get 66
                          i32.eqz
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 6
                              local.get 27
                              i32.add
                              i32.const 0
                              i32.store16 align=1
                              local.get 11
                              local.get 6
                              i32.const 3
                              i32.shl
                              local.tee 3
                              i32.add
                              local.get 3
                              local.get 13
                              i32.add
                              v128.load align=4
                              v128.store align=4
                              local.get 6
                              i32.const 2
                              i32.add
                              local.tee 6
                              local.get 47
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 47
                            local.tee 3
                            local.get 15
                            i32.eq
                            br_if 3 (;@9;)
                          end
                          local.get 69
                          local.get 3
                          i32.sub
                          local.get 23
                          local.get 3
                          i32.sub
                          i32.const 3
                          i32.and
                          local.tee 9
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 3
                              local.get 27
                              i32.add
                              i32.const 0
                              i32.store8
                              local.get 11
                              local.get 3
                              i32.const 3
                              i32.shl
                              local.tee 22
                              i32.add
                              local.get 13
                              local.get 22
                              i32.add
                              i64.load align=4
                              i64.store align=4
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                              local.get 4
                              i32.const 1
                              i32.add
                              local.tee 4
                              local.get 9
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          i32.const 3
                          i32.ge_u
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                        local.get 10
                        i64.extend_i32_s
                        local.set 94
                        i32.const 0
                        local.set 6
                        block  ;; label = @11
                          local.get 26
                          local.get 33
                          i32.lt_u
                          local.get 16
                          local.get 26
                          local.get 49
                          i32.add
                          local.tee 3
                          i32.lt_u
                          i32.and
                          br_if 0 (;@11;)
                          local.get 16
                          local.get 30
                          local.get 49
                          i32.add
                          local.tee 5
                          i32.lt_u
                          local.get 30
                          local.get 33
                          i32.lt_u
                          i32.and
                          br_if 0 (;@11;)
                          local.get 3
                          local.get 19
                          i32.gt_u
                          local.get 16
                          local.get 26
                          i32.gt_u
                          i32.and
                          br_if 0 (;@11;)
                          local.get 5
                          local.get 19
                          i32.gt_u
                          local.get 16
                          local.get 30
                          i32.gt_u
                          i32.and
                          br_if 0 (;@11;)
                          local.get 94
                          i64x2.splat
                          local.set 85
                          loop  ;; label = @12
                            local.get 16
                            local.get 6
                            i32.const 2
                            i32.shl
                            local.tee 3
                            i32.add
                            local.tee 5
                            v128.load align=4
                            local.set 87
                            local.get 3
                            local.get 30
                            i32.add
                            v128.load align=4
                            local.set 86
                            local.get 3
                            local.get 19
                            i32.add
                            local.tee 4
                            local.get 4
                            v128.load align=4
                            local.get 85
                            local.get 3
                            local.get 26
                            i32.add
                            v128.load align=4
                            local.tee 89
                            i64x2.extend_low_i32x4_s
                            i64x2.mul
                            local.tee 90
                            local.get 90
                            i32.const 63
                            i64x2.shr_s
                            i64x2.add
                            v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                            i64x2.add
                            i32.const 16
                            i64x2.shr_u
                            local.get 85
                            local.get 89
                            i64x2.extend_high_i32x4_s
                            i64x2.mul
                            local.tee 89
                            local.get 89
                            i32.const 63
                            i64x2.shr_s
                            i64x2.add
                            v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                            i64x2.add
                            i32.const 16
                            i64x2.shr_u
                            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                            i32x4.add
                            v128.store align=4
                            local.get 5
                            local.get 87
                            local.get 85
                            local.get 86
                            i64x2.extend_low_i32x4_s
                            i64x2.mul
                            local.tee 87
                            local.get 87
                            i32.const 63
                            i64x2.shr_s
                            i64x2.add
                            v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                            i64x2.add
                            i32.const 16
                            i64x2.shr_u
                            local.get 85
                            local.get 86
                            i64x2.extend_high_i32x4_s
                            i64x2.mul
                            local.tee 86
                            local.get 86
                            i32.const 63
                            i64x2.shr_s
                            i64x2.add
                            v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                            i64x2.add
                            i32.const 16
                            i64x2.shr_u
                            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                            i32x4.add
                            v128.store align=4
                            local.get 6
                            i32.const 4
                            i32.add
                            local.tee 6
                            local.get 21
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 21
                          local.tee 6
                          local.get 15
                          i32.eq
                          br_if 3 (;@8;)
                        end
                        loop  ;; label = @11
                          local.get 16
                          local.get 6
                          i32.const 2
                          i32.shl
                          local.tee 3
                          i32.add
                          local.tee 5
                          i32.load
                          local.set 4
                          local.get 3
                          local.get 30
                          i32.add
                          i64.load32_s
                          local.set 95
                          local.get 3
                          local.get 19
                          i32.add
                          local.tee 7
                          local.get 7
                          i32.load
                          local.get 3
                          local.get 26
                          i32.add
                          i64.load32_s
                          local.get 94
                          i64.mul
                          local.tee 96
                          local.get 96
                          i64.const 63
                          i64.shr_s
                          i64.add
                          i64.const 32768
                          i64.add
                          i64.const 16
                          i64.shr_u
                          i32.wrap_i64
                          i32.add
                          i32.store
                          local.get 5
                          local.get 4
                          local.get 94
                          local.get 95
                          i64.mul
                          local.tee 95
                          local.get 95
                          i64.const 63
                          i64.shr_s
                          i64.add
                          i64.const 32768
                          i64.add
                          i64.const 16
                          i64.shr_u
                          i32.wrap_i64
                          i32.add
                          i32.store
                          local.get 6
                          i32.const 1
                          i32.add
                          local.tee 6
                          local.get 15
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 2 (;@8;)
                      end
                      loop  ;; label = @10
                        local.get 3
                        local.get 27
                        i32.add
                        i32.const 0
                        i32.store8
                        local.get 11
                        local.get 3
                        i32.const 3
                        i32.shl
                        local.tee 4
                        i32.add
                        local.get 4
                        local.get 13
                        i32.add
                        i64.load align=4
                        i64.store align=4
                        local.get 27
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.add
                        i32.const 0
                        i32.store8
                        local.get 11
                        local.get 4
                        i32.const 3
                        i32.shl
                        local.tee 4
                        i32.add
                        local.get 4
                        local.get 13
                        i32.add
                        i64.load align=4
                        i64.store align=4
                        local.get 27
                        local.get 3
                        i32.const 2
                        i32.add
                        local.tee 4
                        i32.add
                        i32.const 0
                        i32.store8
                        local.get 11
                        local.get 4
                        i32.const 3
                        i32.shl
                        local.tee 4
                        i32.add
                        local.get 4
                        local.get 13
                        i32.add
                        i64.load align=4
                        i64.store align=4
                        local.get 27
                        local.get 3
                        i32.const 3
                        i32.add
                        local.tee 4
                        i32.add
                        i32.const 0
                        i32.store8
                        local.get 11
                        local.get 4
                        i32.const 3
                        i32.shl
                        local.tee 4
                        i32.add
                        local.get 4
                        local.get 13
                        i32.add
                        i64.load align=4
                        i64.store align=4
                        local.get 3
                        local.get 23
                        i32.eq
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                        i32.eqz
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 5
                    if  ;; label = @9
                      local.get 10
                      i64.extend_i32_s
                      local.set 94
                      i32.const 0
                      local.set 3
                      loop  ;; label = @10
                        local.get 7
                        local.get 3
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        local.tee 4
                        local.get 15
                        i32.lt_u
                        if  ;; label = @11
                          local.get 4
                          local.get 27
                          i32.add
                          i32.const 1
                          i32.store8
                          local.get 11
                          local.get 4
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 4
                          local.get 4
                          i32.load
                          local.get 26
                          local.get 3
                          i32.const 2
                          i32.shl
                          local.tee 6
                          i32.add
                          i64.load32_s
                          local.get 94
                          i64.mul
                          local.tee 95
                          local.get 95
                          i64.const 63
                          i64.shr_s
                          i64.add
                          i64.const 32768
                          i64.add
                          i64.const 16
                          i64.shr_u
                          i32.wrap_i64
                          i32.add
                          i32.store
                          local.get 4
                          local.get 4
                          i32.load offset=4
                          local.get 6
                          local.get 30
                          i32.add
                          i64.load32_s
                          local.get 94
                          i64.mul
                          local.tee 95
                          local.get 95
                          i64.const 63
                          i64.shr_s
                          i64.add
                          i64.const 32768
                          i64.add
                          i64.const 16
                          i64.shr_u
                          i32.wrap_i64
                          i32.add
                          i32.store offset=4
                        end
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 3
                        local.get 5
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    i32.const 0
                    local.set 3
                    i32.const 0
                    local.set 52
                    local.get 1
                    i32.load16_u
                    if  ;; label = @9
                      local.get 11
                      i32.const 28
                      i32.add
                      local.set 75
                      local.get 11
                      i32.const 20
                      i32.add
                      local.set 76
                      local.get 11
                      i32.const 12
                      i32.add
                      local.set 58
                      local.get 11
                      i32.const 24
                      i32.add
                      local.set 77
                      local.get 11
                      i32.const 16
                      i32.add
                      local.set 78
                      local.get 11
                      i32.const 8
                      i32.add
                      local.set 59
                      local.get 13
                      i32.const 4
                      i32.sub
                      local.set 79
                      local.get 13
                      i32.const 8
                      i32.add
                      local.set 80
                      local.get 11
                      i32.const 4
                      i32.sub
                      local.set 81
                      local.get 13
                      i32.const 12
                      i32.add
                      local.set 82
                      local.get 11
                      i32.const 4
                      i32.add
                      local.set 48
                      local.get 13
                      i32.const 4
                      i32.add
                      local.set 38
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          local.get 1
                          i32.load offset=12
                          local.get 52
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          local.tee 32
                          i32.gt_u
                          br_if 0 (;@11;)
                          local.get 32
                          i32.const 1
                          i32.add
                          i32.const 0
                          local.set 39
                          local.get 3
                          local.set 6
                          loop  ;; label = @12
                            local.get 6
                            i32.const 1
                            i32.add
                            local.set 5
                            local.get 6
                            local.get 27
                            i32.add
                            i32.load8_u
                            if  ;; label = @13
                              i32.const 0
                              local.set 53
                              local.get 5
                              local.set 4
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 6
                                  local.tee 9
                                  local.tee 7
                                  local.get 32
                                  i32.lt_u
                                  if  ;; label = @16
                                    loop  ;; label = @17
                                      local.get 9
                                      local.set 22
                                      block (result i32)  ;; label = @18
                                        local.get 7
                                        local.tee 10
                                        local.get 27
                                        local.get 4
                                        local.tee 9
                                        i32.add
                                        i32.load8_u
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 4
                                        local.get 7
                                        i32.const 1
                                        i32.add
                                        local.tee 4
                                        local.get 22
                                        i32.gt_u
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 5
                                        local.get 53
                                        i32.add
                                        local.set 40
                                        local.get 11
                                        local.get 7
                                        local.get 9
                                        local.get 13
                                        local.get 7
                                        i32.const 3
                                        i32.shl
                                        local.tee 41
                                        i32.add
                                        i32.load
                                        local.get 13
                                        local.get 9
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        i32.load
                                        i32.gt_s
                                        local.tee 14
                                        select
                                        local.tee 44
                                        i32.const 3
                                        i32.shl
                                        local.tee 60
                                        i32.add
                                        i32.load
                                        local.set 7
                                        local.get 11
                                        local.get 9
                                        local.get 10
                                        local.get 14
                                        select
                                        local.tee 61
                                        i32.const 3
                                        i32.shl
                                        local.tee 62
                                        i32.add
                                        i32.load
                                        local.set 28
                                        local.get 13
                                        local.get 60
                                        i32.add
                                        i32.load
                                        local.tee 29
                                        local.get 13
                                        local.get 62
                                        i32.add
                                        i32.load
                                        local.tee 24
                                        i32.eq
                                        local.get 7
                                        local.get 28
                                        i32.ne
                                        i32.and
                                        i32.eqz
                                        if  ;; label = @19
                                          i64.const 0
                                          local.set 94
                                          local.get 24
                                          local.get 29
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 7
                                            local.get 28
                                            i32.sub
                                            local.get 29
                                            local.get 24
                                            i32.sub
                                            call $fn_295
                                            i64.extend_i32_s
                                            local.set 94
                                          end
                                          local.get 7
                                          local.get 29
                                          i32.sub
                                          local.set 63
                                          local.get 28
                                          local.get 24
                                          i32.sub
                                          local.set 64
                                          local.get 4
                                          local.set 7
                                          block  ;; label = @20
                                            local.get 40
                                            local.get 10
                                            i32.const 2
                                            i32.add
                                            local.tee 14
                                            local.get 14
                                            local.get 40
                                            i32.lt_u
                                            select
                                            local.tee 25
                                            local.get 10
                                            i32.const -1
                                            i32.xor
                                            i32.add
                                            local.tee 14
                                            i32.const 5
                                            i32.lt_u
                                            br_if 0 (;@20;)
                                            local.get 41
                                            local.get 59
                                            i32.add
                                            local.get 79
                                            local.get 25
                                            i32.const 3
                                            i32.shl
                                            local.tee 25
                                            i32.add
                                            i32.lt_u
                                            local.get 41
                                            local.get 80
                                            i32.add
                                            local.get 25
                                            local.get 81
                                            i32.add
                                            i32.lt_u
                                            i32.and
                                            br_if 0 (;@20;)
                                            local.get 4
                                            local.get 14
                                            local.get 14
                                            i32.const 3
                                            i32.and
                                            local.tee 14
                                            i32.const 4
                                            local.get 14
                                            select
                                            i32.sub
                                            local.tee 83
                                            i32.add
                                            local.set 7
                                            local.get 94
                                            i64x2.splat
                                            local.set 86
                                            local.get 28
                                            i32x4.splat
                                            local.set 89
                                            local.get 63
                                            i32x4.splat
                                            local.set 90
                                            local.get 29
                                            i32x4.splat
                                            local.set 91
                                            local.get 64
                                            i32x4.splat
                                            local.set 92
                                            local.get 24
                                            i32x4.splat
                                            local.set 87
                                            i32.const 0
                                            local.set 14
                                            loop  ;; label = @21
                                              local.get 11
                                              local.get 4
                                              local.get 14
                                              i32.add
                                              i32.const 3
                                              i32.shl
                                              local.tee 25
                                              i32.add
                                              local.get 89
                                              local.get 86
                                              local.get 13
                                              local.get 25
                                              i32.add
                                              local.tee 84
                                              v128.load align=4
                                              local.get 84
                                              v128.load offset=16 align=4
                                              i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                                              local.tee 85
                                              local.get 87
                                              i32x4.sub
                                              local.tee 88
                                              i64x2.extend_low_i32x4_s
                                              i64x2.mul
                                              local.tee 93
                                              local.get 93
                                              i32.const 63
                                              i64x2.shr_s
                                              i64x2.add
                                              v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                                              i64x2.add
                                              i32.const 16
                                              i64x2.shr_u
                                              local.get 86
                                              local.get 88
                                              i64x2.extend_high_i32x4_s
                                              i64x2.mul
                                              local.tee 88
                                              local.get 88
                                              i32.const 63
                                              i64x2.shr_s
                                              i64x2.add
                                              v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                                              i64x2.add
                                              i32.const 16
                                              i64x2.shr_u
                                              i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                                              i32x4.add
                                              local.get 90
                                              local.get 92
                                              local.get 85
                                              local.get 87
                                              i32x4.gt_s
                                              local.tee 88
                                              v128.bitselect
                                              local.get 85
                                              i32x4.add
                                              local.get 88
                                              local.get 85
                                              local.get 91
                                              i32x4.lt_s
                                              v128.and
                                              v128.bitselect
                                              local.tee 85
                                              v128.store32_lane 0
                                              local.get 25
                                              local.get 59
                                              i32.add
                                              local.get 85
                                              v128.store32_lane 1
                                              local.get 25
                                              local.get 78
                                              i32.add
                                              local.get 85
                                              v128.store32_lane 2
                                              local.get 25
                                              local.get 77
                                              i32.add
                                              local.get 85
                                              v128.store32_lane 3
                                              local.get 14
                                              i32.const 4
                                              i32.add
                                              local.tee 14
                                              local.get 83
                                              i32.ne
                                              br_if 0 (;@21;)
                                            end
                                          end
                                          loop  ;; label = @20
                                            block (result i32)  ;; label = @21
                                              local.get 24
                                              local.get 13
                                              local.get 7
                                              i32.const 3
                                              i32.shl
                                              local.tee 25
                                              i32.add
                                              i32.load
                                              local.tee 14
                                              i32.ge_s
                                              if  ;; label = @22
                                                local.get 14
                                                local.get 64
                                                i32.add
                                                br 1 (;@21;)
                                              end
                                              local.get 14
                                              local.get 63
                                              i32.add
                                              local.get 14
                                              local.get 29
                                              i32.ge_s
                                              br_if 0 (;@21;)
                                              drop
                                              local.get 28
                                              local.get 94
                                              local.get 14
                                              local.get 24
                                              i32.sub
                                              i64.extend_i32_s
                                              i64.mul
                                              local.tee 95
                                              local.get 95
                                              i64.const 63
                                              i64.shr_s
                                              i64.add
                                              i64.const 32768
                                              i64.add
                                              i64.const 16
                                              i64.shr_u
                                              i32.wrap_i64
                                              i32.add
                                            end
                                            local.set 14
                                            local.get 11
                                            local.get 25
                                            i32.add
                                            local.get 14
                                            i32.store
                                            local.get 7
                                            i32.const 1
                                            i32.add
                                            local.tee 7
                                            local.get 22
                                            i32.le_u
                                            br_if 0 (;@20;)
                                          end
                                        end
                                        local.get 48
                                        local.get 61
                                        local.get 44
                                        local.get 38
                                        local.get 62
                                        i32.add
                                        i32.load
                                        local.get 38
                                        local.get 60
                                        i32.add
                                        i32.load
                                        i32.gt_s
                                        local.tee 14
                                        select
                                        i32.const 3
                                        i32.shl
                                        local.tee 24
                                        i32.add
                                        i32.load
                                        local.set 7
                                        local.get 48
                                        local.get 44
                                        local.get 61
                                        local.get 14
                                        select
                                        i32.const 3
                                        i32.shl
                                        local.tee 14
                                        i32.add
                                        i32.load
                                        local.set 28
                                        local.get 24
                                        local.get 38
                                        i32.add
                                        i32.load
                                        local.tee 29
                                        local.get 14
                                        local.get 38
                                        i32.add
                                        i32.load
                                        local.tee 24
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 9
                                          local.get 7
                                          local.get 28
                                          i32.ne
                                          br_if 1 (;@18;)
                                          drop
                                        end
                                        i64.const 0
                                        local.set 94
                                        local.get 24
                                        local.get 29
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 7
                                          local.get 28
                                          i32.sub
                                          local.get 29
                                          local.get 24
                                          i32.sub
                                          call $fn_295
                                          i64.extend_i32_s
                                          local.set 94
                                        end
                                        local.get 7
                                        local.get 29
                                        i32.sub
                                        local.set 25
                                        local.get 28
                                        local.get 24
                                        i32.sub
                                        local.set 44
                                        block  ;; label = @19
                                          local.get 40
                                          local.get 10
                                          i32.const 2
                                          i32.add
                                          local.tee 7
                                          local.get 7
                                          local.get 40
                                          i32.lt_u
                                          select
                                          local.tee 14
                                          local.get 10
                                          i32.const -1
                                          i32.xor
                                          i32.add
                                          local.tee 7
                                          i32.const 5
                                          i32.lt_u
                                          br_if 0 (;@19;)
                                          local.get 41
                                          local.get 58
                                          i32.add
                                          local.get 13
                                          local.get 14
                                          i32.const 3
                                          i32.shl
                                          local.tee 10
                                          i32.add
                                          i32.lt_u
                                          local.get 41
                                          local.get 82
                                          i32.add
                                          local.get 10
                                          local.get 11
                                          i32.add
                                          i32.lt_u
                                          i32.and
                                          br_if 0 (;@19;)
                                          local.get 4
                                          local.get 7
                                          local.get 7
                                          i32.const 3
                                          i32.and
                                          local.tee 7
                                          i32.const 4
                                          local.get 7
                                          select
                                          i32.sub
                                          local.tee 40
                                          i32.add
                                          local.get 94
                                          i64x2.splat
                                          local.set 86
                                          local.get 28
                                          i32x4.splat
                                          local.set 89
                                          local.get 25
                                          i32x4.splat
                                          local.set 90
                                          local.get 29
                                          i32x4.splat
                                          local.set 91
                                          local.get 44
                                          i32x4.splat
                                          local.set 92
                                          local.get 24
                                          i32x4.splat
                                          local.set 87
                                          i32.const 0
                                          local.set 14
                                          loop  ;; label = @20
                                            local.get 48
                                            local.get 4
                                            local.get 14
                                            i32.add
                                            i32.const 3
                                            i32.shl
                                            local.tee 10
                                            i32.add
                                            local.get 89
                                            local.get 86
                                            local.get 10
                                            local.get 38
                                            i32.add
                                            local.tee 41
                                            v128.load align=4
                                            local.get 41
                                            v128.load offset=16 align=4
                                            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                                            local.tee 85
                                            local.get 87
                                            i32x4.sub
                                            local.tee 88
                                            i64x2.extend_low_i32x4_s
                                            i64x2.mul
                                            local.tee 93
                                            local.get 93
                                            i32.const 63
                                            i64x2.shr_s
                                            i64x2.add
                                            v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                                            i64x2.add
                                            i32.const 16
                                            i64x2.shr_u
                                            local.get 86
                                            local.get 88
                                            i64x2.extend_high_i32x4_s
                                            i64x2.mul
                                            local.tee 88
                                            local.get 88
                                            i32.const 63
                                            i64x2.shr_s
                                            i64x2.add
                                            v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                                            i64x2.add
                                            i32.const 16
                                            i64x2.shr_u
                                            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                                            i32x4.add
                                            local.get 90
                                            local.get 92
                                            local.get 85
                                            local.get 87
                                            i32x4.gt_s
                                            local.tee 88
                                            v128.bitselect
                                            local.get 85
                                            i32x4.add
                                            local.get 88
                                            local.get 85
                                            local.get 91
                                            i32x4.lt_s
                                            v128.and
                                            v128.bitselect
                                            local.tee 85
                                            v128.store32_lane 0
                                            local.get 10
                                            local.get 58
                                            i32.add
                                            local.get 85
                                            v128.store32_lane 1
                                            local.get 10
                                            local.get 76
                                            i32.add
                                            local.get 85
                                            v128.store32_lane 2
                                            local.get 10
                                            local.get 75
                                            i32.add
                                            local.get 85
                                            v128.store32_lane 3
                                            local.get 14
                                            i32.const 4
                                            i32.add
                                            local.tee 14
                                            local.get 40
                                            i32.ne
                                            br_if 0 (;@20;)
                                          end
                                          local.set 4
                                        end
                                        loop  ;; label = @19
                                          block (result i32)  ;; label = @20
                                            local.get 24
                                            local.get 38
                                            local.get 4
                                            i32.const 3
                                            i32.shl
                                            local.tee 10
                                            i32.add
                                            i32.load
                                            local.tee 7
                                            i32.ge_s
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 44
                                              i32.add
                                              br 1 (;@20;)
                                            end
                                            local.get 7
                                            local.get 25
                                            i32.add
                                            local.get 7
                                            local.get 29
                                            i32.ge_s
                                            br_if 0 (;@20;)
                                            drop
                                            local.get 28
                                            local.get 94
                                            local.get 7
                                            local.get 24
                                            i32.sub
                                            i64.extend_i32_s
                                            i64.mul
                                            local.tee 95
                                            local.get 95
                                            i64.const 63
                                            i64.shr_s
                                            i64.add
                                            i64.const 32768
                                            i64.add
                                            i64.const 16
                                            i64.shr_u
                                            i32.wrap_i64
                                            i32.add
                                          end
                                          local.set 7
                                          local.get 10
                                          local.get 48
                                          i32.add
                                          local.get 7
                                          i32.store
                                          local.get 4
                                          i32.const 1
                                          i32.add
                                          local.tee 4
                                          local.get 22
                                          i32.le_u
                                          br_if 0 (;@19;)
                                        end
                                        local.get 9
                                      end
                                      local.set 7
                                      local.get 53
                                      i32.const 1
                                      i32.add
                                      local.set 53
                                      local.get 9
                                      i32.const 1
                                      i32.add
                                      local.set 4
                                      local.get 9
                                      local.get 32
                                      i32.lt_u
                                      br_if 0 (;@17;)
                                    end
                                    local.get 6
                                    local.get 7
                                    i32.ne
                                    br_if 1 (;@15;)
                                    local.get 4
                                    local.set 5
                                  end
                                  local.get 13
                                  local.get 6
                                  i32.const 3
                                  i32.shl
                                  local.tee 7
                                  i32.add
                                  local.tee 9
                                  i32.load offset=4
                                  local.set 4
                                  local.get 7
                                  local.get 11
                                  i32.add
                                  local.tee 10
                                  i32.load offset=4
                                  local.set 7
                                  block  ;; label = @16
                                    local.get 10
                                    i32.load
                                    local.tee 10
                                    local.get 9
                                    i32.load
                                    local.tee 22
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 4
                                    local.get 7
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 5
                                    local.set 3
                                    br 5 (;@11;)
                                  end
                                  local.get 7
                                  local.get 4
                                  i32.sub
                                  local.set 9
                                  local.get 10
                                  local.get 22
                                  i32.sub
                                  local.set 10
                                  local.get 3
                                  local.get 6
                                  i32.ge_u
                                  br_if 1 (;@14;)
                                  local.get 3
                                  local.set 7
                                  local.get 39
                                  i32.const 1
                                  i32.and
                                  if  ;; label = @16
                                    local.get 11
                                    local.get 3
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 4
                                    local.get 4
                                    i32.load
                                    local.get 10
                                    i32.add
                                    i32.store
                                    local.get 4
                                    local.get 4
                                    i32.load offset=4
                                    local.get 9
                                    i32.add
                                    i32.store offset=4
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 7
                                  end
                                  local.get 39
                                  i32.const 1
                                  i32.eq
                                  br_if 1 (;@14;)
                                  loop  ;; label = @16
                                    local.get 11
                                    local.get 7
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 4
                                    local.get 4
                                    i32.load
                                    local.get 10
                                    i32.add
                                    i32.store
                                    local.get 4
                                    local.get 4
                                    i32.load offset=4
                                    local.get 9
                                    i32.add
                                    i32.store offset=4
                                    local.get 4
                                    local.get 4
                                    i32.load offset=8
                                    local.get 10
                                    i32.add
                                    i32.store offset=8
                                    local.get 4
                                    local.get 4
                                    i32.load offset=12
                                    local.get 9
                                    i32.add
                                    i32.store offset=12
                                    local.get 7
                                    i32.const 2
                                    i32.add
                                    local.tee 7
                                    local.get 6
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  br 1 (;@14;)
                                end
                                local.get 7
                                i32.const 1
                                i32.add
                                local.get 32
                                local.get 7
                                local.get 6
                                local.get 13
                                local.get 11
                                call $fn_5656
                                local.get 6
                                if  ;; label = @15
                                  local.get 3
                                  local.get 6
                                  i32.const 1
                                  i32.sub
                                  local.get 7
                                  local.get 6
                                  local.get 13
                                  local.get 11
                                  call $fn_5656
                                end
                                local.get 4
                                local.set 3
                                br 3 (;@11;)
                              end
                              local.get 6
                              local.get 32
                              i32.ge_u
                              if  ;; label = @14
                                local.get 5
                                local.set 3
                                br 3 (;@11;)
                              end
                              local.get 32
                              local.get 3
                              local.get 39
                              i32.add
                              i32.sub
                              i32.const 1
                              i32.and
                              if  ;; label = @14
                                local.get 11
                                local.get 6
                                i32.const 1
                                i32.add
                                local.tee 6
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 4
                                local.get 4
                                i32.load
                                local.get 10
                                i32.add
                                i32.store
                                local.get 4
                                local.get 4
                                i32.load offset=4
                                local.get 9
                                i32.add
                                i32.store offset=4
                              end
                              local.get 3
                              i32.const -1
                              i32.xor
                              local.get 32
                              i32.add
                              local.get 39
                              i32.eq
                              if  ;; label = @14
                                local.get 5
                                local.set 3
                                br 3 (;@11;)
                              end
                              loop  ;; label = @14
                                local.get 11
                                local.get 6
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 3
                                local.get 3
                                i32.load offset=8
                                local.get 10
                                i32.add
                                i32.store offset=8
                                local.get 3
                                local.get 3
                                i32.load offset=12
                                local.get 9
                                i32.add
                                i32.store offset=12
                                local.get 11
                                local.get 6
                                i32.const 2
                                i32.add
                                local.tee 6
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 3
                                local.get 3
                                i32.load
                                local.get 10
                                i32.add
                                i32.store
                                local.get 3
                                local.get 3
                                i32.load offset=4
                                local.get 9
                                i32.add
                                i32.store offset=4
                                local.get 6
                                local.get 32
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 5
                              local.set 3
                              br 2 (;@11;)
                            end
                            local.get 39
                            i32.const 1
                            i32.add
                            local.set 39
                            local.get 6
                            local.get 32
                            i32.eq
                            local.get 5
                            local.set 6
                            i32.eqz
                            br_if 0 (;@12;)
                          end
                          local.set 3
                        end
                        local.get 52
                        i32.const 1
                        i32.add
                        local.tee 52
                        local.get 1
                        i32.load16_u
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                    end
                    i32.const 0
                    local.set 3
                    local.get 65
                    i32.eqz
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 16
                        local.get 3
                        i32.const 2
                        i32.shl
                        local.tee 5
                        i32.add
                        local.tee 4
                        v128.load align=4
                        local.set 85
                        local.get 5
                        local.get 19
                        i32.add
                        local.tee 5
                        local.get 11
                        local.get 3
                        i32.const 3
                        i32.shl
                        local.tee 7
                        i32.add
                        local.tee 6
                        v128.load align=4
                        local.tee 86
                        local.get 6
                        v128.load offset=16 align=4
                        local.tee 87
                        i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                        local.get 5
                        v128.load align=4
                        i32x4.add
                        local.get 7
                        local.get 13
                        i32.add
                        local.tee 5
                        v128.load align=4
                        local.tee 89
                        local.get 5
                        v128.load offset=16 align=4
                        local.tee 90
                        i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                        i32x4.sub
                        v128.store align=4
                        local.get 4
                        local.get 85
                        local.get 86
                        local.get 87
                        i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
                        i32x4.add
                        local.get 89
                        local.get 90
                        i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
                        i32x4.sub
                        v128.store align=4
                        local.get 3
                        i32.const 4
                        i32.add
                        local.tee 3
                        local.get 21
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 21
                      local.tee 3
                      local.get 15
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 13
                      local.get 3
                      i32.const 3
                      i32.shl
                      local.tee 5
                      i32.add
                      local.tee 4
                      i32.load offset=4
                      local.set 7
                      local.get 5
                      local.get 11
                      i32.add
                      local.tee 5
                      i32.load offset=4
                      local.set 6
                      local.get 16
                      local.get 3
                      i32.const 2
                      i32.shl
                      local.tee 9
                      i32.add
                      local.tee 10
                      i32.load
                      local.set 22
                      local.get 9
                      local.get 19
                      i32.add
                      local.tee 9
                      local.get 5
                      i32.load
                      local.get 9
                      i32.load
                      i32.add
                      local.get 4
                      i32.load
                      i32.sub
                      i32.store
                      local.get 10
                      local.get 6
                      local.get 22
                      i32.add
                      local.get 7
                      i32.sub
                      i32.store
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 3
                      local.get 15
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  block (result i32)  ;; label = @8
                    i32.const -1
                    local.get 43
                    i32.const -1
                    i32.eq
                    br_if 0 (;@8;)
                    drop
                    local.get 43
                    local.get 43
                    local.get 55
                    i32.eq
                    br_if 0 (;@8;)
                    drop
                    local.get 43
                    if  ;; label = @9
                      local.get 31
                      local.get 43
                      local.get 31
                      i32.load offset=8
                      call_indirect (type 2)
                    end
                    i32.const 0
                  end
                  local.set 22
                  local.get 26
                  local.get 33
                  i32.ne
                  i32.const 0
                  local.get 26
                  select
                  if  ;; label = @8
                    local.get 31
                    local.get 26
                    local.get 31
                    i32.load offset=8
                    call_indirect (type 2)
                  end
                  local.get 30
                  local.get 54
                  i32.ne
                  i32.const 0
                  local.get 30
                  select
                  if  ;; label = @8
                    local.get 31
                    local.get 30
                    local.get 31
                    i32.load offset=8
                    call_indirect (type 2)
                  end
                  local.get 12
                  local.get 74
                  local.get 57
                  i32.sub
                  local.tee 3
                  local.get 12
                  i32.load
                  local.tee 5
                  i32.add
                  local.get 12
                  i32.load offset=36
                  local.tee 4
                  local.get 3
                  local.get 4
                  local.get 5
                  i32.sub
                  i32.lt_u
                  select
                  i32.store offset=32
                end
                i32.const 8
                i32.shl
                local.get 73
                i32.or
                local.get 35
                i32.add
                local.set 35
                local.get 51
                i32.const 1
                i32.add
                local.tee 51
                local.get 46
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 45
            i32.load offset=780
            local.tee 7
            i32.const 2
            i32.and
            local.tee 6
            if  ;; label = @5
              local.get 19
              local.get 23
              i32.const 2
              i32.shl
              local.tee 3
              i32.add
              i32.const 0
              i32.store
              local.get 3
              local.get 16
              i32.add
              i32.const 0
              i32.store
              local.get 19
              local.get 3
              i32.const 4
              i32.add
              local.tee 3
              i32.add
              i32.const 0
              i32.store
              local.get 3
              local.get 16
              i32.add
              i32.const 0
              i32.store
            end
            local.get 7
            i32.const 16
            i32.and
            if  ;; label = @5
              local.get 19
              local.get 23
              i32.const 2
              i32.shl
              local.tee 3
              i32.const 8
              i32.add
              local.tee 5
              i32.add
              i32.const 0
              i32.store
              local.get 5
              local.get 16
              i32.add
              i32.const 0
              i32.store
              local.get 19
              local.get 3
              i32.const 12
              i32.add
              local.tee 3
              i32.add
              i32.const 0
              i32.store
              local.get 3
              local.get 16
              i32.add
              i32.const 0
              i32.store
            end
            local.get 1
            i32.load offset=4
            local.set 8
            i32.const 0
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                local.get 23
                i32.const 4
                i32.lt_u
                br_if 0 (;@6;)
                local.get 2
                local.get 8
                local.get 34
                i32.add
                local.tee 3
                i32.lt_u
                local.get 8
                local.get 2
                local.get 34
                i32.add
                local.tee 4
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 2
                local.get 33
                i32.lt_u
                local.get 4
                local.get 16
                i32.gt_u
                i32.and
                br_if 0 (;@6;)
                local.get 2
                local.get 16
                i32.lt_u
                local.get 4
                local.get 19
                i32.gt_u
                i32.and
                br_if 0 (;@6;)
                local.get 8
                local.get 33
                i32.lt_u
                local.get 3
                local.get 16
                i32.gt_u
                i32.and
                br_if 0 (;@6;)
                local.get 8
                local.get 16
                i32.lt_u
                local.get 3
                local.get 19
                i32.gt_u
                i32.and
                br_if 0 (;@6;)
                local.get 15
                i32.const 131068
                i32.and
                local.set 5
                i32.const 0
                local.set 3
                loop  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.const 3
                  i32.shl
                  local.tee 9
                  i32.add
                  local.tee 4
                  local.get 19
                  local.get 3
                  i32.const 2
                  i32.shl
                  local.tee 21
                  i32.add
                  local.tee 13
                  v128.load align=4
                  v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
                  i32x4.add
                  i32.const 10
                  i32x4.shr_s
                  local.get 4
                  v128.load align=4
                  local.tee 85
                  local.get 4
                  v128.load offset=16 align=4
                  local.tee 86
                  i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                  i32x4.add
                  local.tee 87
                  local.get 16
                  local.get 21
                  i32.add
                  local.tee 21
                  v128.load align=4
                  v128.const i32x4 0x00000200 0x00000200 0x00000200 0x00000200
                  i32x4.add
                  i32.const 10
                  i32x4.shr_s
                  local.get 85
                  local.get 86
                  i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
                  i32x4.add
                  local.tee 85
                  i8x16.shuffle 0 1 2 3 16 17 18 19 4 5 6 7 20 21 22 23
                  v128.store align=4
                  local.get 4
                  local.get 87
                  local.get 85
                  i8x16.shuffle 8 9 10 11 24 25 26 27 12 13 14 15 28 29 30 31
                  v128.store offset=16 align=4
                  local.get 8
                  local.get 9
                  i32.add
                  local.tee 4
                  local.get 4
                  v128.load align=4
                  local.tee 85
                  local.get 4
                  v128.load offset=16 align=4
                  local.tee 86
                  i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                  local.get 13
                  v128.load align=4
                  v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
                  i32x4.add
                  i32.const 16
                  i32x4.shr_s
                  i32x4.add
                  local.tee 87
                  local.get 21
                  v128.load align=4
                  v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
                  i32x4.add
                  i32.const 16
                  i32x4.shr_s
                  local.get 85
                  local.get 86
                  i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
                  i32x4.add
                  local.tee 85
                  i8x16.shuffle 0 1 2 3 16 17 18 19 4 5 6 7 20 21 22 23
                  v128.store align=4
                  local.get 4
                  local.get 87
                  local.get 85
                  i8x16.shuffle 8 9 10 11 24 25 26 27 12 13 14 15 28 29 30 31
                  v128.store offset=16 align=4
                  local.get 3
                  i32.const 4
                  i32.add
                  local.tee 3
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 5
                local.get 15
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 2
                local.get 5
                i32.const 3
                i32.shl
                local.tee 4
                i32.add
                local.tee 3
                local.get 3
                i32.load
                local.get 19
                local.get 5
                i32.const 2
                i32.shl
                local.tee 9
                i32.add
                local.tee 21
                i32.load
                i32.const 512
                i32.add
                i32.const 10
                i32.shr_s
                i32.add
                i32.store
                local.get 3
                local.get 3
                i32.load offset=4
                local.get 9
                local.get 16
                i32.add
                local.tee 9
                i32.load
                i32.const 512
                i32.add
                i32.const 10
                i32.shr_s
                i32.add
                i32.store offset=4
                local.get 4
                local.get 8
                i32.add
                local.tee 3
                local.get 3
                i32.load
                local.get 21
                i32.load
                i32.const 32768
                i32.add
                i32.const 16
                i32.shr_s
                i32.add
                i32.store
                local.get 3
                local.get 3
                i32.load offset=4
                local.get 9
                i32.load
                i32.const 32768
                i32.add
                i32.const 16
                i32.shr_s
                i32.add
                i32.store offset=4
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 15
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 6
            if (result i32)  ;; label = @5
              local.get 7
            else
              local.get 0
              local.get 8
              local.get 23
              i32.const 3
              i32.shl
              local.tee 3
              i32.add
              i64.load align=4
              i64.store offset=68 align=4
              local.get 0
              local.get 3
              i32.const 8
              i32.add
              local.tee 5
              local.get 1
              i32.load offset=4
              i32.add
              i64.load align=4
              i64.store offset=76 align=4
              local.get 0
              local.get 2
              local.get 5
              i32.add
              i32.load
              local.get 2
              local.get 3
              i32.add
              i32.load
              i32.sub
              i32.const 32
              i32.add
              i32.const 6
              i32.shr_s
              i32.store offset=60
              local.get 45
              i32.load offset=780
            end
            i32.const 16
            i32.and
            br_if 1 (;@3;)
            local.get 0
            local.get 23
            i32.const 3
            i32.shl
            local.tee 3
            i32.const 16
            i32.add
            local.tee 5
            local.get 1
            i32.load offset=4
            i32.add
            i64.load align=4
            i64.store offset=160 align=4
            local.get 0
            local.get 3
            i32.const 24
            i32.add
            local.tee 3
            local.get 1
            i32.load offset=4
            i32.add
            i64.load align=4
            i64.store offset=168 align=4
            local.get 0
            local.get 2
            local.get 3
            i32.add
            i32.load offset=4
            local.get 2
            local.get 5
            i32.add
            i32.load offset=4
            i32.sub
            i32.const 32
            i32.add
            i32.const 6
            i32.shr_s
            i32.store offset=156
            br 1 (;@3;)
          end
          local.get 17
          i32.const 8
          i32.store offset=12
        end
        local.get 42
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 42
        local.get 50
        i32.eq
        br_if 0 (;@2;)
        local.get 42
        if  ;; label = @3
          local.get 31
          local.get 42
          local.get 31
          i32.load offset=8
          call_indirect (type 2)
        end
      end
      local.get 12
      call $fn_379
      local.get 17
      i32.load offset=12
      local.set 5
    end
    local.get 17
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 3505
  ;; Public source: ft_var_readpackeddeltas | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  (func $fn_3505 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 0
    i32.load offset=28
    local.set 12
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 2
          local.set 8
          local.get 1
          local.get 3
          i32.le_u
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 3
        local.get 12
        i32.const 4
        i32.const 0
        local.get 1
        i32.const 0
        local.get 11
        i32.const 12
        i32.add
        call $fn_276
        local.set 8
        local.get 11
        i32.load offset=12
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.set 3
      local.get 1
      if  ;; label = @2
        local.get 8
        i32.const 12
        i32.add
        local.set 16
        local.get 8
        i32.const 8
        i32.add
        local.set 17
        local.get 8
        i32.const 4
        i32.add
        local.set 15
        local.get 0
        i32.load offset=36
        local.set 13
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  local.get 13
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load8_s
                  local.tee 6
                  i32.const 63
                  i32.and
                  local.tee 4
                  i32.const 1
                  i32.add
                  local.get 1
                  local.get 5
                  i32.sub
                  local.tee 9
                  local.get 4
                  local.get 9
                  i32.lt_u
                  select
                  local.set 7
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 6
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      local.set 3
                      br 5 (;@4;)
                    end
                    local.get 7
                    i32.const 2
                    i32.shl
                    local.tee 3
                    if  ;; label = @9
                      local.get 8
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const 0
                      local.get 3
                      memory.fill
                    end
                    local.get 5
                    local.get 7
                    i32.add
                    local.set 5
                    local.get 4
                    local.set 3
                    br 4 (;@4;)
                  end
                  local.get 6
                  i32.const 64
                  i32.ge_u
                  if  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.shl
                    local.tee 9
                    local.get 13
                    local.get 4
                    i32.sub
                    i32.gt_u
                    br_if 1 (;@7;)
                    local.get 7
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      local.set 3
                      br 5 (;@4;)
                    end
                    i32.const 0
                    local.set 6
                    block  ;; label = @9
                      local.get 7
                      i32.const 4
                      i32.lt_u
                      if  ;; label = @10
                        local.get 4
                        local.set 3
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 8
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 14
                        local.get 3
                        local.get 9
                        i32.add
                        i32.const 1
                        i32.add
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 8
                        local.get 5
                        local.get 7
                        i32.add
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 4
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 5
                      local.get 7
                      i32.const -4
                      i32.and
                      local.tee 6
                      i32.add
                      local.set 5
                      local.get 4
                      local.get 6
                      i32.const 1
                      i32.shl
                      i32.add
                      local.set 3
                      i32.const 0
                      local.set 10
                      loop  ;; label = @10
                        local.get 14
                        local.get 10
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 4
                        local.get 10
                        i32.const 1
                        i32.shl
                        i32.add
                        v128.load64_zero align=1
                        local.tee 18
                        i32.const 8
                        i16x8.shl
                        local.get 18
                        local.get 18
                        i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
                        i16x8.extend_low_i8x16_u
                        v128.or
                        local.get 18
                        i8x16.shuffle 0 1 0 1 2 3 0 1 4 5 0 1 6 7 0 1
                        i32.const 16
                        i32x4.shl
                        v128.store align=4
                        local.get 10
                        i32.const 4
                        i32.add
                        local.tee 10
                        local.get 6
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 6
                      local.get 7
                      i32.eq
                      br_if 5 (;@4;)
                    end
                    local.get 6
                    i32.const 1
                    i32.or
                    local.set 4
                    local.get 7
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 8
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 3
                      i32.load16_u align=1
                      local.tee 6
                      i32.const 24
                      i32.shl
                      local.get 6
                      i32.const 8
                      i32.shl
                      i32.const 16711680
                      i32.and
                      i32.or
                      i32.store
                      local.get 5
                      i32.const 1
                      i32.add
                      local.set 5
                      local.get 4
                      local.set 6
                      local.get 3
                      i32.const 2
                      i32.add
                      local.set 3
                    end
                    local.get 4
                    local.get 7
                    i32.eq
                    br_if 4 (;@4;)
                    loop  ;; label = @9
                      local.get 8
                      local.get 5
                      i32.const 2
                      i32.shl
                      local.tee 4
                      i32.add
                      local.get 3
                      i32.load16_u align=1
                      local.tee 9
                      i32.const 24
                      i32.shl
                      local.get 9
                      i32.const 8
                      i32.shl
                      i32.const 16711680
                      i32.and
                      i32.or
                      i32.store
                      local.get 4
                      local.get 15
                      i32.add
                      local.get 3
                      i32.load16_u offset=2 align=1
                      local.tee 4
                      i32.const 24
                      i32.shl
                      local.get 4
                      i32.const 8
                      i32.shl
                      i32.const 16711680
                      i32.and
                      i32.or
                      i32.store
                      local.get 5
                      i32.const 2
                      i32.add
                      local.set 5
                      local.get 3
                      i32.const 4
                      i32.add
                      local.set 3
                      local.get 6
                      i32.const 2
                      i32.add
                      local.tee 6
                      local.get 7
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 4 (;@4;)
                  end
                  local.get 7
                  local.get 13
                  local.get 4
                  i32.sub
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 7
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    local.set 3
                    br 4 (;@4;)
                  end
                  i32.const 0
                  local.set 10
                  local.get 7
                  i32.const 4
                  i32.lt_u
                  br_if 1 (;@6;)
                  local.get 8
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 14
                  local.get 3
                  local.get 7
                  i32.add
                  i32.const 1
                  i32.add
                  i32.lt_u
                  if  ;; label = @8
                    local.get 4
                    local.get 8
                    local.get 5
                    local.get 7
                    i32.add
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.lt_u
                    br_if 2 (;@6;)
                  end
                  local.get 5
                  local.get 7
                  i32.const -4
                  i32.and
                  local.tee 9
                  i32.add
                  local.set 5
                  local.get 4
                  local.get 9
                  i32.add
                  local.set 3
                  i32.const 0
                  local.set 6
                  loop  ;; label = @8
                    local.get 14
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 4
                    local.get 6
                    i32.add
                    v128.load32_zero align=1
                    i16x8.extend_low_i8x16_s
                    i32x4.extend_low_i16x8_s
                    i32.const 16
                    i32x4.shl
                    v128.store align=4
                    local.get 6
                    i32.const 4
                    i32.add
                    local.tee 6
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 7
                  local.get 9
                  i32.eq
                  br_if 3 (;@4;)
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 3
                local.get 2
                local.get 8
                i32.eq
                br_if 5 (;@1;)
                local.get 8
                if  ;; label = @7
                  local.get 12
                  local.get 8
                  local.get 12
                  i32.load offset=8
                  call_indirect (type 2)
                end
                br 5 (;@1;)
              end
              local.get 4
              local.set 3
              i32.const 0
              local.set 9
            end
            local.get 9
            local.set 6
            local.get 7
            i32.const 3
            i32.and
            local.tee 4
            if  ;; label = @5
              loop  ;; label = @6
                local.get 8
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                local.get 3
                i32.load8_s
                i32.const 16
                i32.shl
                i32.store
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 10
                i32.const 1
                i32.add
                local.tee 10
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 9
            local.get 7
            i32.sub
            i32.const -4
            i32.gt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 8
              local.get 5
              i32.const 2
              i32.shl
              local.tee 4
              i32.add
              local.get 3
              i32.load8_s
              i32.const 16
              i32.shl
              i32.store
              local.get 4
              local.get 15
              i32.add
              local.get 3
              i32.load8_s offset=1
              i32.const 16
              i32.shl
              i32.store
              local.get 4
              local.get 17
              i32.add
              local.get 3
              i32.load8_s offset=2
              i32.const 16
              i32.shl
              i32.store
              local.get 4
              local.get 16
              i32.add
              local.get 3
              i32.load8_s offset=3
              i32.const 16
              i32.shl
              i32.store
              local.get 5
              i32.const 4
              i32.add
              local.set 5
              local.get 3
              i32.const 4
              i32.add
              local.set 3
              local.get 6
              i32.const 4
              i32.add
              local.tee 6
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 1
          local.get 5
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 3
      i32.store offset=32
      local.get 8
      local.set 3
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 3506
  ;; Public source: tt_var_load_delta_set_index_mapping | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1558
  (func $fn_3506 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=104
    local.tee 8
    i32.load offset=28
    local.set 6
    local.get 5
    local.get 8
    local.get 1
    call $fn_312
    local.tee 0
    i32.store offset=12
    block  ;; label = @1
      local.get 0
      br_if 0 (;@1;)
      local.get 8
      local.get 5
      i32.const 12
      i32.add
      local.tee 7
      call $fn_564
      local.set 1
      local.get 5
      i32.load offset=12
      local.tee 0
      br_if 0 (;@1;)
      local.get 8
      local.get 7
      call $fn_564
      local.set 7
      local.get 5
      i32.load offset=12
      local.tee 0
      br_if 0 (;@1;)
      i32.const 8
      local.set 0
      local.get 2
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            br_table 0 (;@4;) 1 (;@3;) 3 (;@1;)
          end
          local.get 8
          local.get 5
          i32.const 12
          i32.add
          call $fn_332
          br 1 (;@2;)
        end
        local.get 8
        local.get 5
        i32.const 12
        i32.add
        call $fn_496
      end
      local.tee 1
      i32.store
      local.get 5
      i32.load offset=12
      local.tee 0
      br_if 0 (;@1;)
      local.get 7
      i32.const 63
      i32.gt_u
      if  ;; label = @2
        i32.const 8
        local.set 0
        br 1 (;@1;)
      end
      local.get 4
      local.get 1
      local.get 7
      i32.const 4
      i32.shr_u
      local.tee 9
      i32.const 1
      i32.add
      local.tee 10
      i32.mul
      i32.lt_u
      if  ;; label = @2
        i32.const 8
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      local.get 6
      i32.const 4
      i32.const 0
      local.get 1
      i32.const 0
      local.get 5
      i32.const 12
      i32.add
      local.tee 1
      call $fn_365
      i32.store offset=8
      local.get 5
      i32.load offset=12
      local.tee 0
      br_if 0 (;@1;)
      local.get 2
      local.get 6
      i32.const 4
      i32.const 0
      local.get 2
      i32.load
      i32.const 0
      local.get 1
      call $fn_365
      i32.store offset=4
      local.get 5
      i32.load offset=12
      local.tee 0
      br_if 0 (;@1;)
      local.get 5
      local.get 8
      local.get 2
      i32.load
      local.get 10
      i32.mul
      call $fn_453
      local.tee 1
      i32.store offset=12
      i32.const 8
      local.set 0
      local.get 1
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.tee 11
      if  ;; label = @2
        local.get 7
        i32.const 15
        i32.and
        local.tee 0
        i32.const 1
        i32.add
        local.set 12
        i32.const 2
        local.get 0
        i32.shl
        i32.const 1
        i32.sub
        local.set 13
        local.get 8
        i32.load offset=32
        local.set 6
        i32.const 0
        local.set 4
        local.get 7
        i32.const 16
        i32.lt_u
        local.set 14
        loop  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 6
              i32.load8_u
              local.tee 1
              local.get 14
              br_if 0 (;@5;)
              drop
              local.get 6
              i32.load8_u offset=1
              local.get 1
              i32.const 8
              i32.shl
              i32.or
              local.tee 1
              local.get 9
              i32.const 1
              i32.eq
              br_if 0 (;@5;)
              drop
              local.get 6
              i32.load8_u offset=2
              local.get 1
              i32.const 8
              i32.shl
              i32.or
              local.tee 1
              local.get 9
              i32.const 2
              i32.eq
              br_if 0 (;@5;)
              drop
              local.get 6
              i32.load8_u offset=3
              local.get 1
              i32.const 8
              i32.shl
              i32.or
            end
            local.tee 1
            i32.const -1
            i32.eq
            if  ;; label = @5
              i32.const 65535
              local.set 1
              local.get 2
              i32.load offset=4
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.const 65535
              i32.store
              br 1 (;@4;)
            end
            i32.const 8
            local.set 0
            local.get 1
            local.get 12
            i32.shr_u
            local.tee 7
            local.get 3
            i32.load
            i32.ge_u
            br_if 3 (;@1;)
            local.get 2
            i32.load offset=4
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            local.get 7
            i32.store
            local.get 1
            local.get 13
            i32.and
            local.tee 1
            local.get 3
            i32.load offset=4
            local.get 7
            i32.const 20
            i32.mul
            i32.add
            i32.load
            i32.ge_u
            br_if 3 (;@1;)
          end
          local.get 6
          local.get 10
          i32.add
          local.set 6
          local.get 2
          i32.load offset=8
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          i32.store
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 8
      call $fn_379
      local.get 5
      i32.load offset=12
      local.set 0
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 3507
  ;; Public source: TT_Set_Var_Design | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1553
  (func $fn_3507 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=100
    local.set 11
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=776
        local.tee 10
        i32.eqz
        if  ;; label = @3
          local.get 9
          local.get 0
          i32.const 0
          call $fn_1549
          local.tee 5
          i32.store offset=12
          local.get 5
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=776
          local.set 10
        end
        local.get 10
        i32.load offset=12
        local.tee 12
        i32.load
        local.set 5
        local.get 10
        i32.load offset=4
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 10
          local.get 11
          i32.const 4
          i32.const 0
          local.get 5
          i32.const 0
          local.get 9
          i32.const 12
          i32.add
          call $fn_365
          local.tee 3
          i32.store offset=4
          local.get 9
          i32.load offset=12
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          local.get 5
          local.get 1
          local.get 5
          i32.lt_u
          select
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 4
          i32.ge_u
          if  ;; label = @4
            local.get 5
            i32.const -4
            i32.and
            local.set 6
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 2
              i32.load
              local.tee 8
              local.get 3
              i32.load
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 8
                i32.store
                i32.const 1
                local.set 4
              end
              local.get 2
              i32.load offset=4
              local.tee 8
              local.get 3
              i32.load offset=4
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 8
                i32.store offset=4
                i32.const 1
                local.set 4
              end
              local.get 2
              i32.load offset=8
              local.tee 8
              local.get 3
              i32.load offset=8
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 8
                i32.store offset=8
                i32.const 1
                local.set 4
              end
              local.get 2
              i32.load offset=12
              local.tee 8
              local.get 3
              i32.load offset=12
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 8
                i32.store offset=12
                i32.const 1
                local.set 4
              end
              local.get 3
              i32.const 16
              i32.add
              local.set 3
              local.get 2
              i32.const 16
              i32.add
              local.set 2
              local.get 1
              i32.const 4
              i32.add
              local.tee 1
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.const 3
          i32.and
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 2
            i32.load
            local.tee 6
            local.get 3
            i32.load
            i32.ne
            if  ;; label = @5
              local.get 3
              local.get 6
              i32.store
              i32.const 1
              local.set 4
            end
            local.get 3
            i32.const 4
            i32.add
            local.set 3
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 12
        i32.load
        local.set 6
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.const 2147418112
          i32.and
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.ge_u
            br_if 1 (;@3;)
            local.get 12
            i32.load offset=16
            local.get 1
            i32.const 16
            i32.shr_u
            i32.const 12
            i32.mul
            i32.add
            i32.const 12
            i32.sub
            i32.load
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.set 2
            block  ;; label = @5
              local.get 6
              local.get 5
              i32.sub
              i32.const 3
              i32.and
              local.tee 8
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.set 7
                br 1 (;@5;)
              end
              i32.const 0
              local.set 1
              local.get 5
              local.set 7
              loop  ;; label = @6
                local.get 2
                i32.load
                local.tee 13
                local.get 3
                i32.load
                i32.ne
                if  ;; label = @7
                  local.get 3
                  local.get 13
                  i32.store
                  i32.const 1
                  local.set 4
                end
                local.get 3
                i32.const 4
                i32.add
                local.set 3
                local.get 2
                i32.const 4
                i32.add
                local.set 2
                local.get 7
                i32.const 1
                i32.add
                local.set 7
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            local.get 6
            i32.sub
            i32.const -4
            i32.gt_u
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 2
              i32.load
              local.tee 1
              local.get 3
              i32.load
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 1
                i32.store
                i32.const 1
                local.set 4
              end
              local.get 2
              i32.load offset=4
              local.tee 1
              local.get 3
              i32.load offset=4
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 1
                i32.store offset=4
                i32.const 1
                local.set 4
              end
              local.get 2
              i32.load offset=8
              local.tee 1
              local.get 3
              i32.load offset=8
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 1
                i32.store offset=8
                i32.const 1
                local.set 4
              end
              local.get 2
              i32.load offset=12
              local.tee 1
              local.get 3
              i32.load offset=12
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 1
                i32.store offset=12
                i32.const 1
                local.set 4
              end
              local.get 3
              i32.const 16
              i32.add
              local.set 3
              local.get 2
              i32.const 16
              i32.add
              local.set 2
              local.get 7
              i32.const 4
              i32.add
              local.tee 7
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 5
          local.get 6
          i32.ge_u
          br_if 0 (;@3;)
          local.get 12
          i32.load offset=12
          local.get 5
          i32.const 24
          i32.mul
          i32.add
          local.set 2
          block  ;; label = @4
            local.get 6
            local.get 5
            i32.sub
            i32.const 3
            i32.and
            local.tee 8
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.set 7
              br 1 (;@4;)
            end
            i32.const 0
            local.set 1
            local.get 5
            local.set 7
            loop  ;; label = @5
              local.get 2
              i32.load offset=8
              local.tee 13
              local.get 3
              i32.load
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 13
                i32.store
                i32.const 1
                local.set 4
              end
              local.get 3
              i32.const 4
              i32.add
              local.set 3
              local.get 2
              i32.const 24
              i32.add
              local.set 2
              local.get 7
              i32.const 1
              i32.add
              local.set 7
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 6
          i32.sub
          i32.const -4
          i32.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 2
            i32.load offset=8
            local.tee 1
            local.get 3
            i32.load
            i32.ne
            if  ;; label = @5
              local.get 3
              local.get 1
              i32.store
              i32.const 1
              local.set 4
            end
            local.get 2
            i32.load offset=32
            local.tee 1
            local.get 3
            i32.load offset=4
            i32.ne
            if  ;; label = @5
              local.get 3
              local.get 1
              i32.store offset=4
              i32.const 1
              local.set 4
            end
            local.get 2
            i32.load offset=56
            local.tee 1
            local.get 3
            i32.load offset=8
            i32.ne
            if  ;; label = @5
              local.get 3
              local.get 1
              i32.store offset=8
              i32.const 1
              local.set 4
            end
            local.get 2
            i32.load offset=80
            local.tee 1
            local.get 3
            i32.load offset=12
            i32.ne
            if  ;; label = @5
              local.get 3
              local.get 1
              i32.store offset=12
              i32.const 1
              local.set 4
            end
            local.get 3
            i32.const 16
            i32.add
            local.set 3
            local.get 2
            i32.const 96
            i32.add
            local.set 2
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        i32.load offset=8
        if  ;; label = @3
          i32.const -1
          local.get 4
          i32.const 255
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          drop
        end
        local.get 11
        i32.const 4
        i32.const 0
        local.get 6
        i32.const 0
        local.get 9
        i32.const 12
        i32.add
        call $fn_365
        local.set 4
        local.get 9
        i32.load offset=12
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=776
        i32.load8_u offset=24
        i32.eqz
        if  ;; label = @3
          local.get 0
          call $fn_5667
        end
        local.get 0
        local.get 5
        local.get 10
        i32.load offset=4
        local.get 4
        call $fn_5666
        i32.const 0
        local.set 3
        local.get 9
        local.get 0
        local.get 12
        i32.load
        local.get 4
        i32.const 0
        call $fn_2609
        local.tee 0
        i32.store offset=12
        local.get 0
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 4
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 9
        i32.const -2
        i32.store offset=12
      end
      local.get 4
      if  ;; label = @2
        local.get 11
        local.get 4
        local.get 11
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 9
      i32.load offset=12
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3508
  ;; Public source: Ins_UNKNOWN | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  (func $fn_3508 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    i32.const 128
    local.set 1
    i32.const 16
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load offset=380
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=372
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.const 20
      i32.mul
      i32.add
      local.set 3
      local.get 0
      i32.load8_u offset=328
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.get 2
          i32.load8_u offset=12
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=16
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=392
          local.tee 1
          local.get 0
          i32.load offset=396
          i32.ge_s
          if  ;; label = @4
            i32.const 130
            local.set 1
            br 3 (;@1;)
          end
          local.get 0
          local.get 1
          i32.const 1
          i32.add
          i32.store offset=392
          local.get 0
          i32.load offset=400
          local.get 1
          i32.const 4
          i32.shl
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=312
          i32.store
          local.get 0
          i32.load offset=320
          local.set 3
          local.get 1
          local.get 2
          i32.store offset=12
          local.get 1
          i32.const 1
          i32.store offset=8
          local.get 1
          local.get 3
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 2
          i32.load
          local.tee 1
          i32.const 4
          i32.sub
          i32.const -3
          i32.lt_u
          if  ;; label = @4
            i32.const 132
            local.set 1
            br 3 (;@1;)
          end
          local.get 1
          i32.const 3
          i32.shl
          local.get 0
          i32.add
          local.tee 3
          i32.const 400
          i32.add
          i32.load
          local.tee 4
          i32.eqz
          if  ;; label = @4
            i32.const 138
            local.set 1
            br 3 (;@1;)
          end
          local.get 2
          i32.load offset=4
          local.tee 2
          local.get 3
          i32.load offset=404
          local.tee 3
          i32.gt_s
          if  ;; label = @4
            i32.const 131
            local.set 1
            br 3 (;@1;)
          end
          local.get 0
          local.get 3
          i32.store offset=324
          local.get 0
          local.get 4
          i32.store offset=316
          local.get 0
          i32.const 0
          i32.store offset=332
          local.get 0
          local.get 2
          i32.store offset=320
          i32.const 312
          local.set 5
          br 2 (;@1;)
        end
        local.get 2
        i32.const 20
        i32.add
        local.tee 2
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 5
    i32.add
    local.get 1
    i32.store)
  ;; Function 3509
  ;; Public source: tt_size_reset | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  (func $fn_3509 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    local.get 0
    i32.const 0
    i32.store16 offset=92
    i32.const 151
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=14
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 1
      local.get 0
      i32.const 48
      i32.add
      local.tee 4
      local.get 0
      i32.const 12
      i32.add
      local.tee 2
      v128.load align=4
      v128.store align=4
      local.get 4
      local.get 2
      i32.load offset=24
      i32.store offset=24
      local.get 4
      local.get 2
      i64.load offset=16 align=4
      i64.store offset=16 align=4
      local.get 1
      i32.load8_u offset=176
      i32.const 8
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        i64.load32_s offset=56
        local.tee 10
        local.get 1
        i64.load16_s offset=70
        i64.mul
        local.tee 11
        local.get 11
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.const 32
        i32.add
        i32.const -64
        i32.and
        i32.store offset=60
        local.get 0
        local.get 10
        local.get 1
        i64.load16_s offset=72
        i64.mul
        local.tee 11
        local.get 11
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.const 32
        i32.add
        i32.const -64
        i32.and
        i32.store offset=64
        local.get 0
        local.get 10
        local.get 1
        i64.load16_s offset=74
        i64.mul
        local.tee 10
        local.get 10
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.const 32
        i32.add
        i32.const -64
        i32.and
        i32.store offset=68
        local.get 0
        local.get 0
        i32.load16_u offset=48
        i32.const 6
        i32.shl
        local.get 1
        i32.load16_u offset=68
        call $fn_295
        i32.store offset=52
        local.get 0
        local.get 0
        i32.load16_u offset=50
        i32.const 6
        i32.shl
        local.get 1
        i32.load16_u offset=68
        call $fn_295
        i32.store offset=56
        local.get 0
        local.get 0
        i64.load32_s offset=52
        local.get 1
        i64.load16_s offset=76
        i64.mul
        local.tee 10
        local.get 10
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.const 32
        i32.add
        i32.const -64
        i32.and
        i32.store offset=72
      end
      local.get 0
      block (result i32)  ;; label = @2
        local.get 0
        i32.load16_u offset=48
        local.tee 2
        local.get 0
        i32.load16_u offset=50
        local.tee 3
        i32.ge_u
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.store16 offset=92
          local.get 0
          i32.const 65536
          i32.store offset=76
          local.get 0
          local.get 0
          i32.load offset=52
          i32.store offset=88
          local.get 3
          local.get 2
          call $fn_295
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        i32.store16 offset=92
        local.get 0
        local.get 0
        i32.load offset=56
        i32.store offset=88
        local.get 0
        local.get 2
        local.get 3
        call $fn_295
        i32.store offset=76
        i32.const 65536
      end
      i32.store offset=80
      i32.const 0
      local.set 5
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 1
        i32.load offset=824
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 0
        i32.load16_u offset=48
        local.set 6
        local.get 1
        i32.load offset=832
        local.set 7
        i32.const 0
        local.set 3
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 7
              local.get 2
              local.get 3
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 1
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 8
              i32.load8_u
              local.tee 9
              local.get 6
              i32.gt_u
              if  ;; label = @6
                local.get 1
                local.set 2
                br 1 (;@5;)
              end
              local.get 6
              local.get 9
              i32.le_u
              br_if 2 (;@3;)
              local.get 1
              i32.const 1
              i32.add
              local.set 3
            end
            local.get 2
            local.get 3
            i32.gt_u
            br_if 0 (;@4;)
          end
          i32.const 0
          br 1 (;@2;)
        end
        local.get 8
        i32.const 2
        i32.add
      end
      local.set 3
      local.get 0
      i32.const -1
      i32.store offset=220
      local.get 0
      local.get 4
      i32.store offset=44
      local.get 0
      local.get 3
      i32.store offset=96
    end
    local.get 5)
  ;; Function 3510
  ;; Public source: TT_Run_Context | third_party/externals/freetype/src/truetype/truetype.c | match: likely
  (func $fn_3510 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 v128 i64)
    local.get 0
    local.get 0
    v128.load offset=124 align=4
    local.tee 6
    v128.store offset=40 align=4
    local.get 0
    local.get 6
    v128.store offset=68 align=4
    local.get 0
    local.get 6
    v128.store offset=96 align=4
    local.get 0
    i32.const -64
    i32.sub
    local.get 0
    i32.load offset=148
    local.tee 2
    i32.store
    local.get 0
    local.get 0
    i64.load offset=140 align=4
    local.tee 7
    i64.store offset=56 align=4
    local.get 0
    local.get 7
    i64.store offset=84 align=4
    local.get 0
    local.get 2
    i32.store offset=92
    local.get 0
    local.get 7
    i64.store offset=112 align=4
    local.get 0
    local.get 2
    i32.store offset=120
    i32.const 30
    local.get 0
    i32.load offset=336
    local.tee 2
    local.get 0
    i32.load16_u offset=124
    local.tee 3
    i32.add
    i32.const 1
    i32.shl
    local.tee 4
    local.get 4
    i32.const 30
    i32.le_u
    select
    local.tee 4
    local.get 0
    i32.load16_u offset=152
    i32.lt_u
    if  ;; label = @1
      local.get 0
      local.get 4
      i32.store16 offset=152
    end
    local.get 0
    i32.const 0
    i32.store offset=532
    local.get 0
    i32.const 0
    i32.store offset=524
    local.get 0
    local.get 3
    if (result i32)  ;; label = @1
      i32.const 50
      local.get 3
      i32.const 10
      i32.mul
      local.get 3
      i32.const 5
      i32.lt_u
      select
      i32.const 50
      local.get 2
      i32.const 10
      i32.div_u
      local.get 2
      i32.const 500
      i32.lt_u
      select
      i32.add
    else
      local.get 2
      i32.const 22
      i32.mul
      i32.const 300
      i32.add
    end
    local.tee 2
    i32.store offset=528
    local.get 0
    local.get 2
    local.get 0
    i32.load
    i32.load offset=16
    i32.const 100
    i32.mul
    local.tee 3
    local.get 2
    local.get 3
    i32.lt_u
    select
    local.tee 2
    i32.store offset=536
    local.get 0
    local.get 2
    i32.store offset=528
    block (result i32)  ;; label = @1
      local.get 0
      i32.load16_u offset=184
      local.get 0
      i32.load16_u offset=186
      i32.ne
      if  ;; label = @2
        i32.const 1517
        local.set 3
        i32.const 1518
        local.set 4
        i32.const 1519
        local.set 5
        i32.const 1520
        br 1 (;@1;)
      end
      i32.const 1521
      local.set 3
      i32.const 1522
      local.set 4
      i32.const 1523
      local.set 5
      i32.const 1524
    end
    local.set 2
    local.get 0
    local.get 3
    i32.store offset=508
    local.get 0
    local.get 4
    i32.store offset=504
    local.get 0
    local.get 5
    i32.store offset=500
    local.get 0
    local.get 2
    i32.store offset=496
    local.get 0
    i32.const 232
    i32.add
    local.get 1
    i32.const 108
    i32.add
    i32.const 76
    memory.copy
    local.get 0
    i32.const 1509
    i32.store offset=464
    local.get 0
    call $fn_1382
    local.get 0
    i32.const 0
    i32.store8 offset=460
    local.get 0
    i32.const 0
    i32.store offset=392
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    local.get 0
    i32.load offset=516
    i32.const -4
    i32.and
    i32.store offset=516
    local.get 0
    local.get 0
    i32.load offset=12
    call_indirect (type 1))
  ;; Function 3511
  (func $fn_3511 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 v128 v128 v128 v128 v128 v128)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=152
    local.get 0
    i32.load
    local.set 12
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 101
        i32.ge_u
        if  ;; label = @3
          local.get 4
          i32.const 21
          i32.store offset=152
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        local.set 15
        local.get 12
        i32.load16_u offset=298
        local.get 2
        i32.lt_u
        if  ;; label = @3
          local.get 12
          local.get 2
          i32.store16 offset=298
        end
        local.get 0
        local.get 1
        i32.store offset=20
        i64.const 65536
        local.set 28
        i64.const 65536
        local.set 27
        local.get 0
        i32.load8_u offset=16
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.load offset=44
          local.tee 5
          i64.load32_s offset=8
          local.set 28
          local.get 5
          i64.load32_s offset=4
          local.set 27
        end
        block  ;; label = @3
          local.get 12
          i32.load offset=128
          i32.load offset=52
          local.tee 25
          if  ;; label = @4
            local.get 4
            local.get 25
            i32.load offset=4
            local.get 1
            local.get 4
            i32.const 104
            i32.add
            local.get 25
            i32.load
            i32.load
            call_indirect (type 5)
            local.tee 5
            i32.store offset=152
            local.get 5
            br_if 2 (;@2;)
            local.get 0
            local.get 4
            i32.load offset=108
            local.tee 9
            i32.store offset=28
            local.get 4
            i64.const 0
            i64.store offset=144
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=128 align=8
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=112 align=8
            local.get 4
            i32.load offset=104
            local.set 6
            local.get 4
            i32.const 112
            i32.add
            local.tee 5
            i32.const 0
            i32.store offset=32
            local.get 4
            i32.const 0
            i32.store offset=120
            local.get 4
            local.get 9
            i32.store offset=116
            local.get 4
            local.get 6
            i32.store offset=112
            local.get 4
            i64.const 0
            i64.store offset=132 align=4
            local.get 0
            local.get 5
            i32.store offset=24
            local.get 0
            i32.load offset=28
            local.set 5
            br 1 (;@3;)
          end
          local.get 12
          local.get 1
          local.get 4
          i32.const 112
          i32.add
          call $fn_2606
          local.set 18
          local.get 0
          local.get 4
          i32.load offset=112
          local.tee 5
          i32.store offset=28
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 12
                i32.load offset=768
                local.tee 6
                br_if 0 (;@6;)
                local.get 12
                i32.load offset=128
                i32.load offset=52
                br_if 0 (;@6;)
                local.get 4
                i32.const 8
                i32.store offset=152
                br 3 (;@3;)
              end
              local.get 4
              local.get 0
              local.get 1
              local.get 6
              local.get 18
              i32.add
              local.get 5
              local.get 12
              i32.load offset=560
              call_indirect (type 8)
              local.tee 5
              i32.store offset=152
              local.get 5
              br_if 2 (;@3;)
              local.get 4
              local.get 0
              local.get 12
              i32.load offset=568
              call_indirect (type 1)
              i32.store offset=152
              local.get 0
              local.get 12
              i32.load offset=564
              call_indirect (type 0)
              local.get 4
              i32.load offset=152
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=28
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load16_u offset=32
              br_if 1 (;@4;)
            end
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=36 align=4
          end
          local.get 0
          i32.load
          local.set 10
          local.get 0
          i32.load offset=24
          local.set 8
          local.get 4
          i32.const 0
          i32.store16 offset=64
          local.get 4
          i32.const 0
          i32.store16
          local.get 4
          i32.const 0
          i32.store16 offset=44
          local.get 4
          i32.const 0
          i32.store16 offset=158
          local.get 8
          i32.load offset=8
          local.set 6
          local.get 10
          i32.const 0
          local.get 1
          local.get 4
          i32.const -64
          i32.sub
          local.get 4
          i32.const 44
          i32.add
          local.get 10
          i32.load offset=580
          i32.load offset=168
          call_indirect (type 9)
          block  ;; label = @4
            local.get 10
            i32.load8_u offset=305
            if  ;; label = @5
              local.get 10
              i32.const 1
              local.get 1
              local.get 4
              local.get 4
              i32.const 158
              i32.add
              local.get 10
              i32.load offset=580
              i32.load offset=168
              call_indirect (type 9)
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=48
            local.set 9
            local.get 10
            i32.load16_u offset=388
            i32.const 65535
            i32.ne
            if  ;; label = @5
              local.get 4
              local.get 10
              i32.load16_s offset=458
              local.tee 5
              local.get 9
              i32.sub
              i32.store16
              local.get 4
              local.get 5
              local.get 10
              i32.load16_s offset=460
              i32.sub
              local.tee 5
              local.get 5
              i32.const 31
              i32.shr_s
              local.tee 5
              i32.xor
              local.get 5
              i32.sub
              i32.store16 offset=158
              br 1 (;@4;)
            end
            local.get 4
            local.get 10
            i32.load16_s offset=220
            local.tee 5
            local.get 9
            i32.sub
            i32.store16
            local.get 4
            local.get 5
            local.get 10
            i32.load16_s offset=222
            i32.sub
            local.tee 5
            local.get 5
            i32.const 31
            i32.shr_s
            local.tee 5
            i32.xor
            local.get 5
            i32.sub
            i32.store16 offset=158
          end
          local.get 8
          local.get 6
          call $fn_312
          local.tee 5
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.store offset=152
            br 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.load16_s offset=64
          local.tee 16
          i32.store offset=52
          local.get 0
          local.get 4
          i32.load16_u offset=44
          local.tee 9
          i32.store offset=56
          local.get 0
          local.get 4
          i32.load16_s
          local.tee 7
          i32.store offset=152
          local.get 0
          local.get 4
          i32.load16_u offset=158
          local.tee 11
          i32.store offset=156
          block  ;; label = @4
            local.get 10
            i32.load offset=128
            i32.load offset=52
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=64
            br_if 0 (;@4;)
            local.get 0
            local.get 9
            i32.store offset=60
            local.get 0
            i32.const 1
            i32.store8 offset=64
          end
          local.get 4
          i32.const 0
          i32.store offset=152
          local.get 3
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.load
            local.tee 3
            i32.load offset=128
            i32.load offset=52
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.load
            i32.load offset=8
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 11
            local.get 4
            i32.const 0
            i32.store offset=76
            local.get 4
            local.get 9
            i32.store offset=72
            local.get 4
            i32.const 0
            i32.store offset=68
            local.get 4
            local.get 16
            i32.store offset=64
            block (result i32)  ;; label = @5
              local.get 6
              i32.load offset=4
              local.get 1
              i32.const 0
              local.get 4
              i32.const -64
              i32.sub
              local.get 5
              call_indirect (type 8)
              if  ;; label = @6
                local.get 0
                i32.load offset=156
                local.set 11
                local.get 0
                i32.load offset=56
                local.set 9
                local.get 0
                i32.load offset=52
                local.set 16
                local.get 0
                i32.load offset=152
                br 1 (;@5;)
              end
              local.get 4
              i32.load16_s offset=64
              local.set 16
              local.get 4
              i32.load16_u offset=72
              local.set 9
              local.get 0
              i64.const 0
              i64.store offset=152 align=4
              local.get 0
              local.get 9
              i32.store offset=56
              local.get 0
              local.get 16
              i32.store offset=52
              local.get 0
              i32.load8_u offset=64
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 9
                i32.store offset=60
                local.get 0
                i32.const 1
                i32.store8 offset=64
              end
              i32.const 0
            end
            local.set 7
            local.get 0
            i32.load
            local.set 3
          end
          local.get 0
          i32.const 0
          i32.store offset=168
          local.get 0
          i32.const 0
          i32.store offset=160
          local.get 0
          i32.const 0
          i32.store offset=80
          local.get 0
          i32.const 0
          i32.store offset=72
          local.get 0
          local.get 7
          local.get 0
          i32.load offset=48
          i32.add
          local.tee 6
          i32.store offset=164
          local.get 0
          local.get 0
          i32.load offset=36
          local.get 16
          i32.sub
          local.tee 5
          i32.store offset=68
          local.get 0
          local.get 6
          local.get 11
          i32.sub
          i32.store offset=172
          local.get 0
          local.get 5
          local.get 9
          i32.add
          i32.store offset=76
          block  ;; label = @4
            local.get 3
            i32.load offset=96
            i32.load offset=56
            i32.const 40
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=140
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=520
            i32.const 2
            i32.sub
            i32.const 3
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 9
            i32.const 2
            i32.div_s
            local.tee 3
            i32.store offset=168
            local.get 0
            local.get 3
            i32.store offset=160
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=28
            local.tee 3
            if  ;; label = @5
              local.get 0
              i32.load16_u offset=32
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              local.get 12
              i32.load16_u offset=6
              i32.const 32767
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 12
                i32.load8_u offset=9
                i32.const 128
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store
              local.get 4
              local.get 0
              v128.load offset=68 align=4
              v128.store offset=64
              local.get 4
              local.get 0
              v128.load offset=160 align=4
              v128.store offset=80
              local.get 4
              i64.const 0
              i64.store offset=52 align=4
              local.get 4
              i32.const 0
              i32.store offset=44
              local.get 4
              local.get 4
              i32.const -64
              i32.sub
              i32.store offset=48
              local.get 4
              local.get 0
              local.get 4
              i32.const 44
              i32.add
              local.get 4
              call $fn_3504
              local.tee 1
              i32.store offset=152
              local.get 1
              br_if 2 (;@3;)
            end
            local.get 0
            i32.load8_u offset=16
            i32.const 1
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 27
              local.get 0
              i64.load32_s offset=68
              i64.mul
              local.tee 26
              local.get 26
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i64.store32 offset=68
              local.get 0
              local.get 27
              local.get 0
              i64.load32_s offset=76
              i64.mul
              local.tee 26
              local.get 26
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i64.store32 offset=76
              local.get 0
              local.get 27
              local.get 0
              i64.load32_s offset=160
              i64.mul
              local.tee 26
              local.get 26
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i64.store32 offset=160
              local.get 0
              local.get 28
              local.get 0
              i64.load32_s offset=164
              i64.mul
              local.tee 26
              local.get 26
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i64.store32 offset=164
              local.get 0
              local.get 27
              local.get 0
              i64.load32_s offset=168
              i64.mul
              local.tee 26
              local.get 26
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i64.store32 offset=168
              local.get 0
              local.get 28
              local.get 0
              i64.load32_s offset=172
              i64.mul
              local.tee 26
              local.get 26
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i64.store32 offset=172
            end
            local.get 4
            i32.const 0
            i32.store offset=152
            br 1 (;@3;)
          end
          local.get 4
          local.get 0
          local.get 1
          local.get 18
          local.get 12
          i32.load offset=768
          i32.add
          i32.const 10
          i32.add
          local.get 3
          i32.const 10
          i32.sub
          local.get 12
          i32.load offset=560
          call_indirect (type 8)
          local.tee 3
          i32.store offset=152
          local.get 3
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.load16_s offset=32
            local.tee 3
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 4
              local.get 0
              local.get 12
              i32.load offset=572
              call_indirect (type 1)
              local.tee 1
              i32.store offset=152
              local.get 1
              br_if 1 (;@4;)
              local.get 0
              local.get 12
              i32.load offset=564
              call_indirect (type 0)
              i32.const 0
              local.set 5
              i32.const 0
              local.set 7
              global.get 0
              i32.const 16
              i32.sub
              local.tee 21
              global.set 0
              local.get 21
              i32.const 0
              i32.store offset=12
              local.get 0
              i32.load
              i32.load offset=100
              local.set 19
              local.get 0
              i32.load offset=12
              local.tee 13
              i32.load offset=60
              local.get 13
              i32.load16_u offset=58
              local.tee 17
              i32.const 3
              i32.shl
              local.tee 1
              i32.add
              local.get 0
              i64.load offset=68 align=4
              i64.store align=4
              local.get 13
              i32.load offset=60
              local.get 1
              i32.add
              local.get 0
              i64.load offset=76 align=4
              i64.store offset=8 align=4
              local.get 13
              i32.load offset=60
              local.get 1
              i32.add
              local.get 0
              i64.load offset=160 align=4
              i64.store offset=16 align=4
              local.get 13
              i32.load offset=60
              local.get 1
              i32.add
              local.get 0
              i64.load offset=168 align=4
              i64.store offset=24 align=4
              local.get 17
              i32.const 4
              i32.add
              local.set 9
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load
                  local.tee 1
                  i32.load16_u offset=6
                  i32.const 32767
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.load8_u offset=9
                    i32.const 128
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 19
                  i32.const 8
                  i32.const 0
                  local.get 9
                  i32.const 0
                  local.get 21
                  i32.const 12
                  i32.add
                  call $fn_276
                  local.set 5
                  local.get 21
                  i32.load offset=12
                  br_if 1 (;@6;)
                  local.get 21
                  local.get 0
                  local.get 13
                  i32.const 56
                  i32.add
                  local.get 5
                  call $fn_3504
                  local.tee 1
                  i32.store offset=12
                  local.get 1
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.load offset=16
                local.tee 18
                i32.const 2
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.get 13
                  i32.load16_u offset=58
                  i32.const 4
                  i32.add
                  local.tee 6
                  i32.store16 offset=112
                  local.get 0
                  local.get 13
                  i32.load16_u offset=56
                  i32.store16 offset=114
                  local.get 0
                  local.get 13
                  i32.load offset=76
                  i32.store offset=116
                  local.get 0
                  local.get 13
                  i32.load offset=60
                  local.tee 3
                  i32.store offset=120
                  local.get 0
                  local.get 13
                  i32.load offset=80
                  local.tee 2
                  i32.store offset=124
                  local.get 0
                  local.get 13
                  i32.load offset=64
                  i32.store offset=128
                  local.get 13
                  i32.load offset=68
                  local.set 1
                  local.get 0
                  i32.const 0
                  i32.store16 offset=136
                  local.get 0
                  local.get 1
                  i32.store offset=132
                  local.get 6
                  i32.const 65535
                  i32.and
                  i32.const 3
                  i32.shl
                  local.tee 1
                  if  ;; label = @8
                    local.get 2
                    local.get 3
                    local.get 1
                    memory.copy
                  end
                  local.get 0
                  i32.load offset=16
                  local.set 18
                end
                local.get 13
                i32.load offset=60
                local.set 2
                local.get 0
                i32.load
                local.set 20
                i32.const 0
                local.set 11
                block  ;; label = @7
                  local.get 18
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 9
                  i32.const 3
                  i32.shl
                  i32.add
                  local.set 10
                  local.get 0
                  i32.load offset=4
                  i32.load offset=44
                  local.tee 1
                  i32.load offset=8
                  local.set 7
                  local.get 1
                  i32.load offset=4
                  local.set 11
                  block  ;; label = @8
                    local.get 20
                    i32.load16_u offset=6
                    i32.const 32767
                    i32.and
                    br_if 0 (;@8;)
                    local.get 20
                    i32.load8_u offset=9
                    i32.const 128
                    i32.and
                    br_if 0 (;@8;)
                    local.get 7
                    i64.extend_i32_s
                    local.set 27
                    local.get 11
                    i64.extend_i32_s
                    local.set 28
                    local.get 2
                    local.set 1
                    loop  ;; label = @9
                      local.get 1
                      local.get 1
                      i64.load32_s
                      local.get 28
                      i64.mul
                      local.tee 26
                      local.get 26
                      i64.const 63
                      i64.shr_s
                      i64.add
                      i64.const 32768
                      i64.add
                      i64.const 16
                      i64.shr_u
                      i64.store32
                      local.get 1
                      local.get 1
                      i64.load32_s offset=4
                      local.get 27
                      i64.mul
                      local.tee 26
                      local.get 26
                      i64.const 63
                      i64.shr_s
                      i64.add
                      i64.const 32768
                      i64.add
                      i64.const 16
                      i64.shr_u
                      i64.store32 offset=4
                      local.get 1
                      i32.const 8
                      i32.add
                      local.tee 1
                      local.get 10
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 7
                  i64.extend_i32_s
                  local.set 27
                  local.get 11
                  i64.extend_i32_s
                  local.set 28
                  local.get 5
                  local.set 1
                  block  ;; label = @8
                    local.get 2
                    local.tee 3
                    i32.const -1
                    i32.xor
                    local.get 17
                    i32.const 3
                    i32.shl
                    local.get 3
                    i32.add
                    i32.const 32
                    i32.add
                    local.tee 9
                    local.get 3
                    i32.const 8
                    i32.add
                    local.tee 6
                    local.get 6
                    local.get 9
                    i32.lt_u
                    select
                    i32.add
                    local.tee 8
                    i32.const 88
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 1
                    local.get 8
                    i32.const -8
                    i32.and
                    local.tee 9
                    i32.const 4
                    i32.or
                    local.tee 6
                    i32.add
                    i32.lt_u
                    local.get 1
                    local.get 3
                    local.get 6
                    i32.add
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 4
                    i32.add
                    local.get 1
                    local.get 9
                    i32.const 8
                    i32.add
                    local.tee 6
                    i32.add
                    i32.lt_u
                    local.get 1
                    i32.const 4
                    i32.add
                    local.get 3
                    local.get 6
                    i32.add
                    i32.lt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 8
                    i32.const 3
                    i32.shr_u
                    i32.const 1
                    i32.add
                    local.tee 8
                    i32.const 1073741820
                    i32.and
                    local.tee 14
                    i32.const 3
                    i32.shl
                    local.tee 6
                    i32.add
                    local.set 3
                    local.get 1
                    local.get 6
                    i32.add
                    local.set 1
                    local.get 27
                    i64x2.splat
                    local.set 31
                    local.get 28
                    i64x2.splat
                    local.set 32
                    loop  ;; label = @9
                      local.get 2
                      local.get 22
                      i32.const 3
                      i32.shl
                      local.tee 6
                      i32.add
                      local.tee 9
                      local.get 32
                      local.get 5
                      local.get 6
                      i32.add
                      local.tee 6
                      v128.load align=4
                      local.tee 33
                      local.get 29
                      i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                      i64x2.extend_low_i32x4_s
                      i64x2.mul
                      local.tee 29
                      local.get 29
                      i32.const 63
                      i64x2.shr_s
                      i64x2.add
                      v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                      i64x2.add
                      i32.const 16
                      i64x2.shr_u
                      local.get 32
                      local.get 6
                      v128.load offset=16 align=4
                      local.tee 34
                      v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                      i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                      i64x2.extend_low_i32x4_s
                      i64x2.mul
                      local.tee 29
                      local.get 29
                      i32.const 63
                      i64x2.shr_s
                      i64x2.add
                      v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                      i64x2.add
                      i32.const 16
                      i64x2.shr_u
                      i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                      v128.const i32x4 0x00000020 0x00000020 0x00000020 0x00000020
                      i32x4.add
                      i32.const 6
                      i32x4.shr_s
                      local.tee 30
                      local.get 31
                      local.get 33
                      v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                      i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
                      i64x2.extend_low_i32x4_s
                      i64x2.mul
                      local.tee 29
                      local.get 29
                      i32.const 63
                      i64x2.shr_s
                      i64x2.add
                      v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                      i64x2.add
                      i32.const 16
                      i64x2.shr_u
                      local.get 31
                      local.get 34
                      v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                      i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
                      i64x2.extend_low_i32x4_s
                      i64x2.mul
                      local.tee 29
                      local.get 29
                      i32.const 63
                      i64x2.shr_s
                      i64x2.add
                      v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                      i64x2.add
                      i32.const 16
                      i64x2.shr_u
                      i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                      v128.const i32x4 0x00000020 0x00000020 0x00000020 0x00000020
                      i32x4.add
                      i32.const 6
                      i32x4.shr_s
                      local.tee 29
                      i8x16.shuffle 8 9 10 11 24 25 26 27 12 13 14 15 28 29 30 31
                      v128.store offset=16 align=4
                      local.get 9
                      local.get 30
                      local.get 29
                      i8x16.shuffle 0 1 2 3 16 17 18 19 4 5 6 7 20 21 22 23
                      v128.store align=4
                      local.get 22
                      i32.const 4
                      i32.add
                      local.tee 22
                      local.get 14
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 8
                    local.get 14
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 3
                    local.get 1
                    i64.load32_s
                    local.get 28
                    i64.mul
                    local.tee 26
                    local.get 26
                    i64.const 63
                    i64.shr_s
                    i64.add
                    i64.const 32768
                    i64.add
                    i64.const 16
                    i64.shr_u
                    i32.wrap_i64
                    i32.const 32
                    i32.add
                    i32.const 6
                    i32.shr_s
                    i32.store
                    local.get 3
                    local.get 1
                    i64.load32_s offset=4
                    local.get 27
                    i64.mul
                    local.tee 26
                    local.get 26
                    i64.const 63
                    i64.shr_s
                    i64.add
                    i64.const 32768
                    i64.add
                    i64.const 16
                    i64.shr_u
                    i32.wrap_i64
                    i32.const 32
                    i32.add
                    i32.const 6
                    i32.shr_s
                    i32.store offset=4
                    local.get 1
                    i32.const 8
                    i32.add
                    local.set 1
                    local.get 3
                    i32.const 8
                    i32.add
                    local.tee 3
                    local.get 10
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 18
                    i32.const 2
                    i32.and
                    local.tee 6
                    br_if 0 (;@8;)
                    local.get 20
                    i32.load offset=780
                    local.tee 3
                    i32.const 2
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 11
                    i64.extend_i32_s
                    local.tee 28
                    local.get 0
                    i64.load32_s offset=68
                    i64.mul
                    local.tee 26
                    local.get 26
                    i64.const 63
                    i64.shr_s
                    i64.add
                    i64.const 32768
                    i64.add
                    i64.const 16
                    i64.shr_u
                    i64.store32 offset=68
                    local.get 0
                    local.get 0
                    i64.load32_s offset=76
                    local.get 28
                    i64.mul
                    local.tee 26
                    local.get 26
                    i64.const 63
                    i64.shr_s
                    i64.add
                    i64.const 32768
                    i64.add
                    i64.const 16
                    i64.shr_u
                    i64.store32 offset=76
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 2
                  local.get 17
                  i32.const 3
                  i32.shl
                  local.tee 1
                  i32.add
                  i64.load align=4
                  i64.store offset=68 align=4
                  local.get 0
                  local.get 13
                  i32.load offset=60
                  local.get 1
                  i32.add
                  i64.load offset=8 align=4
                  i64.store offset=76 align=4
                  local.get 20
                  i32.load offset=780
                  local.set 3
                end
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 16
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 11
                    i64.extend_i32_s
                    local.tee 27
                    local.get 0
                    i64.load32_s offset=160
                    i64.mul
                    local.tee 26
                    local.get 26
                    i64.const 63
                    i64.shr_s
                    i64.add
                    i64.const 32768
                    i64.add
                    i64.const 16
                    i64.shr_u
                    i64.store32 offset=160
                    local.get 0
                    local.get 7
                    i64.extend_i32_s
                    local.tee 28
                    local.get 0
                    i64.load32_s offset=164
                    i64.mul
                    local.tee 26
                    local.get 26
                    i64.const 63
                    i64.shr_s
                    i64.add
                    i64.const 32768
                    i64.add
                    i64.const 16
                    i64.shr_u
                    i64.store32 offset=164
                    local.get 0
                    local.get 0
                    i64.load32_s offset=168
                    local.get 27
                    i64.mul
                    local.tee 26
                    local.get 26
                    i64.const 63
                    i64.shr_s
                    i64.add
                    i64.const 32768
                    i64.add
                    i64.const 16
                    i64.shr_u
                    i64.store32 offset=168
                    local.get 0
                    local.get 0
                    i64.load32_s offset=172
                    local.get 28
                    i64.mul
                    local.tee 26
                    local.get 26
                    i64.const 63
                    i64.shr_s
                    i64.add
                    i64.const 32768
                    i64.add
                    i64.const 16
                    i64.shr_u
                    i64.store32 offset=172
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 17
                  i32.const 3
                  i32.shl
                  local.tee 1
                  local.get 13
                  i32.load offset=60
                  i32.add
                  i64.load offset=16 align=4
                  i64.store offset=160 align=4
                  local.get 0
                  local.get 13
                  i32.load offset=60
                  local.get 1
                  i32.add
                  i64.load offset=24 align=4
                  i64.store offset=168 align=4
                  local.get 6
                  br_if 1 (;@6;)
                end
                local.get 21
                local.get 0
                i32.const 0
                call $fn_5657
                i32.store offset=12
              end
              local.get 5
              if  ;; label = @6
                local.get 19
                local.get 5
                local.get 19
                i32.load offset=8
                call_indirect (type 2)
              end
              local.get 21
              i32.load offset=12
              local.set 1
              local.get 21
              i32.const 16
              i32.add
              global.set 0
              local.get 4
              local.get 1
              i32.store offset=152
              local.get 1
              br_if 2 (;@3;)
              local.get 15
              call $fn_2628
              br 2 (;@3;)
            end
            local.get 3
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
            local.get 12
            i32.load offset=100
            local.set 11
            local.get 0
            i32.const 65535
            i32.store16 offset=32
            local.get 0
            i32.load offset=184
            local.set 5
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.set 3
              loop  ;; label = @6
                local.get 5
                i32.load offset=4
                local.tee 5
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                i32.const 1
                i32.sub
                local.tee 3
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.const 184
            i32.add
            local.set 6
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                if  ;; label = @7
                  local.get 5
                  local.set 3
                  loop  ;; label = @8
                    local.get 3
                    i32.const -1
                    i32.store offset=8
                    local.get 3
                    i32.load offset=4
                    local.tee 3
                    br_if 0 (;@8;)
                  end
                  local.get 6
                  local.get 1
                  call $fn_5714
                  br_if 2 (;@5;)
                  local.get 5
                  local.get 1
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 6
                local.get 1
                call $fn_5714
                br_if 1 (;@5;)
                local.get 11
                i32.const 12
                local.get 4
                i32.const 152
                i32.add
                call $fn_565
                local.set 3
                local.get 4
                i32.load offset=152
                br_if 2 (;@4;)
                local.get 3
                local.get 1
                i32.store offset=8
                block  ;; label = @7
                  local.get 6
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 6
                  i32.load offset=4
                  local.tee 1
                  i32.store
                  local.get 3
                  i32.const 0
                  i32.store offset=4
                  block  ;; label = @8
                    local.get 1
                    if  ;; label = @9
                      local.get 1
                      local.get 3
                      i32.store offset=4
                      br 1 (;@8;)
                    end
                    local.get 6
                    local.get 3
                    i32.store
                  end
                  local.get 6
                  local.get 3
                  i32.store offset=4
                end
              end
              local.get 15
              i32.load16_u offset=20
              local.set 6
              local.get 15
              i32.load16_u offset=22
              local.set 9
              local.get 4
              local.get 0
              local.get 12
              i32.load offset=576
              call_indirect (type 1)
              local.tee 1
              i32.store offset=152
              local.get 1
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=144
              local.set 21
              local.get 0
              local.get 12
              i32.load offset=564
              call_indirect (type 0)
              block  ;; label = @6
                local.get 12
                i32.load16_u offset=6
                i32.const 32767
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  i32.load8_u offset=9
                  i32.const 128
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                end
                i32.const 0
                local.set 1
                local.get 4
                i32.const 0
                i32.store offset=80
                local.get 4
                local.get 11
                i32.const 8
                i32.const 0
                local.get 15
                i32.load16_u offset=84
                local.tee 8
                i32.const 4
                i32.add
                local.tee 10
                i32.const 0
                local.get 4
                i32.const 152
                i32.add
                local.tee 19
                local.tee 5
                call $fn_276
                local.tee 17
                i32.store offset=68
                i32.const 0
                local.set 3
                i32.const 0
                local.set 18
                block  ;; label = @7
                  local.get 4
                  i32.load offset=152
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 11
                  i32.const 1
                  i32.const 0
                  local.get 8
                  i32.const 0
                  local.get 5
                  call $fn_276
                  local.tee 3
                  i32.store offset=72
                  local.get 4
                  i32.load offset=152
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 11
                  i32.const 2
                  i32.const 0
                  local.get 8
                  i32.const 0
                  local.get 19
                  call $fn_276
                  local.tee 1
                  i32.store offset=76
                  local.get 4
                  i32.load offset=152
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 5
                  local.get 11
                  i32.const 8
                  i32.const 0
                  local.get 10
                  i32.const 0
                  local.get 19
                  call $fn_276
                  local.set 18
                  local.get 4
                  i32.load offset=152
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 8
                  i32.store16 offset=64
                  local.get 4
                  local.get 8
                  i32.store16 offset=66
                  local.get 8
                  if  ;; label = @8
                    local.get 15
                    i32.load offset=88
                    local.set 5
                    i32.const 0
                    local.set 7
                    local.get 8
                    i32.const 1
                    i32.ne
                    if  ;; label = @9
                      local.get 8
                      i32.const 65534
                      i32.and
                      local.set 19
                      loop  ;; label = @10
                        local.get 17
                        local.get 7
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 10
                        local.get 5
                        i32.load offset=8
                        i32.store
                        local.get 10
                        local.get 5
                        i32.load offset=12
                        i32.store offset=4
                        local.get 3
                        local.get 7
                        i32.add
                        i32.const 1
                        i32.store8
                        local.get 1
                        local.get 7
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 7
                        i32.store16
                        local.get 17
                        local.get 7
                        i32.const 1
                        i32.or
                        local.tee 20
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 10
                        local.get 5
                        i32.load offset=40
                        i32.store
                        local.get 10
                        local.get 5
                        i32.load offset=44
                        i32.store offset=4
                        local.get 3
                        local.get 20
                        i32.add
                        i32.const 1
                        i32.store8
                        local.get 1
                        local.get 20
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 20
                        i32.store16
                        local.get 5
                        i32.const -64
                        i32.sub
                        local.set 5
                        local.get 7
                        i32.const 2
                        i32.add
                        local.set 7
                        local.get 14
                        i32.const 2
                        i32.add
                        local.tee 14
                        local.get 19
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 8
                    i32.const 1
                    i32.and
                    if  ;; label = @9
                      local.get 17
                      local.get 7
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 14
                      local.get 5
                      i32.load offset=8
                      i32.store
                      local.get 14
                      local.get 5
                      i32.load offset=12
                      i32.store offset=4
                      local.get 3
                      local.get 7
                      i32.add
                      i32.const 1
                      i32.store8
                      local.get 1
                      local.get 7
                      i32.const 1
                      i32.shl
                      i32.add
                      local.get 7
                      i32.store16
                    end
                    local.get 8
                    local.set 5
                  end
                  local.get 17
                  local.get 8
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 0
                  i64.load offset=68 align=4
                  i64.store align=4
                  local.get 17
                  local.get 5
                  i32.const 1
                  i32.add
                  i32.const 65535
                  i32.and
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 0
                  i64.load offset=76 align=4
                  i64.store align=4
                  local.get 17
                  local.get 5
                  i32.const 2
                  i32.add
                  i32.const 65535
                  i32.and
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 0
                  i64.load offset=160 align=4
                  i64.store align=4
                  local.get 17
                  local.get 5
                  i32.const 3
                  i32.add
                  i32.const 65535
                  i32.and
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 0
                  i64.load offset=168 align=4
                  i64.store align=4
                  local.get 4
                  local.get 0
                  local.get 4
                  i32.const -64
                  i32.sub
                  local.get 18
                  call $fn_3504
                  local.tee 5
                  i32.store offset=152
                  local.get 5
                  br_if 0 (;@7;)
                  local.get 8
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 15
                  i32.load offset=88
                  local.set 7
                  i32.const 0
                  local.set 5
                  loop  ;; label = @8
                    local.get 7
                    i32.load8_u offset=4
                    i32.const 2
                    i32.and
                    if  ;; label = @9
                      local.get 7
                      local.get 17
                      local.get 5
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 14
                      i32.load16_s
                      i32.store offset=8
                      local.get 7
                      local.get 14
                      i32.load16_s offset=4
                      i32.store offset=12
                    end
                    local.get 7
                    i32.const 32
                    i32.add
                    local.set 7
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 17
                if  ;; label = @7
                  local.get 11
                  local.get 17
                  local.get 11
                  i32.load offset=8
                  call_indirect (type 2)
                end
                local.get 3
                if  ;; label = @7
                  local.get 11
                  local.get 3
                  local.get 11
                  i32.load offset=8
                  call_indirect (type 2)
                end
                local.get 1
                if  ;; label = @7
                  local.get 11
                  local.get 1
                  local.get 11
                  i32.load offset=8
                  call_indirect (type 2)
                end
                local.get 18
                if  ;; label = @7
                  local.get 11
                  local.get 18
                  local.get 11
                  i32.load offset=8
                  call_indirect (type 2)
                end
                local.get 4
                i32.load offset=152
                br_if 3 (;@3;)
              end
              local.get 0
              i32.load offset=16
              local.tee 1
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 27
                local.get 0
                i64.load32_s offset=68
                i64.mul
                local.tee 26
                local.get 26
                i64.const 63
                i64.shr_s
                i64.add
                i64.const 32768
                i64.add
                i64.const 16
                i64.shr_u
                i64.store32 offset=68
                local.get 0
                local.get 27
                local.get 0
                i64.load32_s offset=76
                i64.mul
                local.tee 26
                local.get 26
                i64.const 63
                i64.shr_s
                i64.add
                i64.const 32768
                i64.add
                i64.const 16
                i64.shr_u
                i64.store32 offset=76
                local.get 0
                local.get 27
                local.get 0
                i64.load32_s offset=160
                i64.mul
                local.tee 26
                local.get 26
                i64.const 63
                i64.shr_s
                i64.add
                i64.const 32768
                i64.add
                i64.const 16
                i64.shr_u
                i64.store32 offset=160
                local.get 0
                local.get 28
                local.get 0
                i64.load32_s offset=164
                i64.mul
                local.tee 26
                local.get 26
                i64.const 63
                i64.shr_s
                i64.add
                i64.const 32768
                i64.add
                i64.const 16
                i64.shr_u
                i64.store32 offset=164
                local.get 0
                local.get 27
                local.get 0
                i64.load32_s offset=168
                i64.mul
                local.tee 26
                local.get 26
                i64.const 63
                i64.shr_s
                i64.add
                i64.const 32768
                i64.add
                i64.const 16
                i64.shr_u
                i64.store32 offset=168
                local.get 0
                local.get 28
                local.get 0
                i64.load32_s offset=172
                i64.mul
                local.tee 26
                local.get 26
                i64.const 63
                i64.shr_s
                i64.add
                i64.const 32768
                i64.add
                i64.const 16
                i64.shr_u
                i64.store32 offset=172
              end
              local.get 1
              i32.const 1024
              i32.and
              if  ;; label = @6
                local.get 15
                call $fn_2628
                local.get 0
                i32.load offset=8
                i32.const 1668246896
                i32.store offset=72
                br 3 (;@3;)
              end
              local.get 0
              i32.load offset=28
              local.set 17
              local.get 0
              i32.load offset=24
              local.set 20
              local.get 15
              i32.load offset=48
              local.set 19
              local.get 15
              i32.load offset=84
              local.set 11
              local.get 15
              call $fn_2628
              block  ;; label = @6
                local.get 11
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 3
                  local.get 9
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 1
                i32.add
                local.set 10
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 15
                  i32.load16_u offset=22
                  local.set 23
                  local.get 0
                  i32.load offset=156
                  local.set 14
                  local.get 0
                  i32.load offset=60
                  local.set 8
                  local.get 0
                  v128.load offset=160 align=4
                  local.set 30
                  local.get 0
                  v128.load offset=68 align=4
                  local.set 29
                  local.get 4
                  local.get 0
                  local.get 2
                  i32.const 5
                  i32.shl
                  local.tee 5
                  local.get 19
                  i32.const 5
                  i32.shl
                  local.tee 3
                  local.get 15
                  i32.load offset=52
                  i32.add
                  i32.add
                  i32.load
                  local.get 10
                  i32.const 0
                  call $fn_3511
                  local.tee 1
                  i32.store offset=152
                  local.get 1
                  br_if 4 (;@3;)
                  local.get 15
                  i32.load offset=52
                  local.get 3
                  i32.add
                  local.get 5
                  i32.add
                  local.tee 3
                  i32.load8_u offset=5
                  i32.const 2
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    local.get 30
                    v128.store offset=160 align=4
                    local.get 0
                    local.get 29
                    v128.store offset=68 align=4
                    local.get 0
                    local.get 14
                    i32.store offset=156
                    local.get 0
                    local.get 8
                    i32.store offset=60
                  end
                  local.get 23
                  local.get 15
                  i32.load16_u offset=22
                  local.tee 5
                  i32.ne
                  if  ;; label = @8
                    i32.const 0
                    local.set 13
                    global.get 0
                    i32.const 32
                    i32.sub
                    local.tee 24
                    global.set 0
                    local.get 24
                    local.get 0
                    i32.load offset=12
                    local.tee 18
                    i32.load offset=24
                    local.get 23
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.store offset=16
                    local.get 24
                    local.get 18
                    i32.load16_u offset=22
                    local.get 23
                    i32.sub
                    i32.store16 offset=14
                    local.get 3
                    i32.load16_u offset=4
                    local.tee 22
                    i32.const 200
                    i32.and
                    local.tee 1
                    if  ;; label = @9
                      local.get 24
                      i32.const 12
                      i32.add
                      local.get 3
                      i32.const 16
                      i32.add
                      call $fn_1554
                      local.get 3
                      i32.load16_u offset=4
                      local.set 22
                    end
                    local.get 3
                    i32.load offset=12
                    local.set 16
                    local.get 3
                    i32.load offset=8
                    local.set 7
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 22
                        i32.const 2
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          i32.const 21
                          local.set 13
                          local.get 7
                          local.get 9
                          i32.add
                          local.tee 8
                          local.get 23
                          i32.ge_u
                          br_if 2 (;@9;)
                          local.get 16
                          local.get 23
                          i32.add
                          local.tee 14
                          local.get 18
                          i32.load16_u offset=22
                          i32.ge_u
                          br_if 2 (;@9;)
                          local.get 18
                          i32.load offset=24
                          local.tee 1
                          local.get 8
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 8
                          i32.load offset=4
                          local.get 1
                          local.get 14
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 1
                          i32.load offset=4
                          i32.sub
                          local.set 16
                          local.get 8
                          i32.load
                          local.get 1
                          i32.load
                          i32.sub
                          local.set 7
                          br 1 (;@10;)
                        end
                        local.get 7
                        local.get 16
                        i32.or
                        i32.eqz
                        br_if 1 (;@9;)
                        block  ;; label = @11
                          local.get 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 22
                          i32.const 2048
                          i32.and
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 3
                          i32.load offset=16
                          local.get 3
                          i32.load offset=20
                          call $fn_1792
                          i64.extend_i32_s
                          local.get 7
                          i64.extend_i32_s
                          i64.mul
                          local.tee 26
                          local.get 26
                          i64.const 63
                          i64.shr_s
                          i64.add
                          i64.const 32768
                          i64.add
                          i64.const 16
                          i64.shr_u
                          i32.wrap_i64
                          local.set 7
                          local.get 3
                          i32.load offset=28
                          local.get 3
                          i32.load offset=24
                          call $fn_1792
                          i64.extend_i32_s
                          local.get 16
                          i64.extend_i32_s
                          i64.mul
                          local.tee 26
                          local.get 26
                          i64.const 63
                          i64.shr_s
                          i64.add
                          i64.const 32768
                          i64.add
                          i64.const 16
                          i64.shr_u
                          i32.wrap_i64
                          local.set 16
                        end
                        local.get 0
                        i32.load offset=16
                        local.tee 8
                        i32.const 1
                        i32.and
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load offset=4
                        i32.load offset=44
                        local.tee 1
                        i64.load32_s offset=8
                        local.get 16
                        i64.extend_i32_s
                        i64.mul
                        local.tee 26
                        local.get 26
                        i64.const 63
                        i64.shr_s
                        i64.add
                        i64.const 32768
                        i64.add
                        i64.const 16
                        i64.shr_u
                        i32.wrap_i64
                        local.set 16
                        local.get 1
                        i64.load32_s offset=4
                        local.get 7
                        i64.extend_i32_s
                        i64.mul
                        local.tee 26
                        local.get 26
                        i64.const 63
                        i64.shr_s
                        i64.add
                        i64.const 32768
                        i64.add
                        i64.const 16
                        i64.shr_u
                        i32.wrap_i64
                        local.set 7
                        local.get 8
                        i32.const 2
                        i32.and
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load16_u offset=4
                        i32.const 4
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            i32.load
                            local.tee 1
                            i32.load offset=96
                            i32.load offset=56
                            i32.const 40
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=140
                            i32.load offset=520
                            i32.const 2
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 1
                            i32.load8_u offset=9
                            i32.const 32
                            i32.and
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          local.get 7
                          i32.const 32
                          i32.add
                          i32.const -64
                          i32.and
                          local.set 7
                        end
                        local.get 16
                        i32.const 32
                        i32.add
                        i32.const -64
                        i32.and
                        local.set 16
                      end
                      i32.const 0
                      local.set 13
                      local.get 7
                      local.get 16
                      i32.or
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 24
                      i32.const 12
                      i32.add
                      local.get 7
                      local.get 16
                      call $fn_669
                    end
                    local.get 24
                    i32.const 32
                    i32.add
                    global.set 0
                    local.get 4
                    local.get 13
                    i32.store offset=152
                    local.get 13
                    br_if 5 (;@3;)
                  end
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.get 21
              i32.store offset=144
              local.get 0
              local.get 17
              i32.store offset=28
              local.get 0
              local.get 20
              i32.store offset=24
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=16
                i32.const 2
                i32.and
                br_if 0 (;@6;)
                local.get 3
                i32.load8_u offset=5
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                local.get 9
                i32.le_u
                br_if 0 (;@6;)
                global.get 0
                i32.const 16
                i32.sub
                local.tee 10
                global.set 0
                block  ;; label = @7
                  local.get 0
                  i32.load offset=12
                  local.tee 1
                  i32.load16_u offset=22
                  local.tee 2
                  local.get 1
                  i32.load16_u offset=58
                  i32.add
                  i32.const 4
                  i32.add
                  local.get 1
                  i32.load offset=4
                  i32.gt_u
                  if  ;; label = @8
                    local.get 1
                    i32.const 4
                    i32.const 0
                    call $fn_727
                    local.tee 2
                    br_if 1 (;@7;)
                    local.get 1
                    i32.load16_u offset=22
                    local.set 2
                  end
                  local.get 1
                  i32.load offset=24
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 0
                  i64.load offset=68 align=4
                  i64.store align=4
                  local.get 1
                  i32.load offset=24
                  local.get 1
                  i32.load16_u offset=22
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 0
                  i64.load offset=76 align=4
                  i64.store offset=8 align=4
                  local.get 1
                  i32.load offset=24
                  local.get 1
                  i32.load16_u offset=22
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 0
                  i64.load offset=160 align=4
                  i64.store offset=16 align=4
                  local.get 1
                  i32.load offset=24
                  local.get 1
                  i32.load16_u offset=22
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 0
                  i64.load offset=168 align=4
                  i64.store offset=24 align=4
                  local.get 0
                  i32.load offset=24
                  local.set 5
                  local.get 0
                  i32.load offset=140
                  local.tee 14
                  i32.load offset=8
                  local.set 3
                  local.get 14
                  i32.load offset=352
                  if  ;; label = @8
                    local.get 14
                    i32.load offset=356
                    local.tee 1
                    if  ;; label = @9
                      local.get 3
                      local.get 1
                      local.get 3
                      i32.load offset=8
                      call_indirect (type 2)
                    end
                    local.get 14
                    i32.const 0
                    i32.store offset=356
                  end
                  local.get 14
                  i32.const 0
                  i32.store offset=352
                  local.get 10
                  local.get 5
                  local.get 0
                  i32.load offset=144
                  call $fn_312
                  local.tee 2
                  i32.store offset=12
                  local.get 2
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 10
                  i32.const 12
                  i32.add
                  call $fn_332
                  local.set 8
                  local.get 10
                  i32.load offset=12
                  local.tee 2
                  br_if 0 (;@7;)
                  local.get 8
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 8
                  local.get 0
                  i32.load offset=28
                  i32.gt_u
                  if  ;; label = @8
                    i32.const 22
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 14
                  local.get 3
                  i32.const 1
                  i32.const 0
                  local.get 8
                  i32.const 0
                  local.get 10
                  i32.const 12
                  i32.add
                  call $fn_276
                  local.tee 1
                  i32.store offset=356
                  local.get 10
                  i32.load offset=12
                  local.tee 2
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 5
                  local.get 1
                  local.get 8
                  call $fn_760
                  local.tee 2
                  i32.store offset=12
                  local.get 2
                  br_if 0 (;@7;)
                  local.get 14
                  local.get 8
                  i32.store offset=352
                  local.get 0
                  local.get 0
                  i32.load offset=12
                  local.tee 3
                  i32.load16_u offset=22
                  local.tee 2
                  local.get 9
                  i32.sub
                  i32.const 4
                  i32.add
                  i32.store16 offset=112
                  local.get 0
                  local.get 3
                  i32.load16_u offset=20
                  local.get 6
                  i32.sub
                  i32.store16 offset=114
                  local.get 0
                  local.get 9
                  i32.const 3
                  i32.shl
                  local.tee 1
                  local.get 3
                  i32.load offset=40
                  i32.add
                  i32.store offset=116
                  local.get 0
                  local.get 3
                  i32.load offset=24
                  local.get 1
                  i32.add
                  i32.store offset=120
                  local.get 0
                  local.get 3
                  i32.load offset=44
                  local.get 1
                  i32.add
                  i32.store offset=124
                  local.get 0
                  local.get 3
                  i32.load offset=28
                  local.get 9
                  i32.add
                  i32.store offset=128
                  local.get 3
                  i32.load offset=32
                  local.set 1
                  local.get 0
                  local.get 9
                  i32.store16 offset=136
                  local.get 0
                  local.get 1
                  local.get 6
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.store offset=132
                  local.get 2
                  local.get 9
                  i32.ne
                  if  ;; label = @8
                    i32.const 0
                    local.set 1
                    loop  ;; label = @9
                      local.get 0
                      i32.load offset=128
                      local.get 1
                      i32.add
                      local.tee 2
                      local.get 2
                      i32.load8_u
                      i32.const 231
                      i32.and
                      i32.store8
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      local.get 0
                      i32.load16_u offset=112
                      i32.const 4
                      i32.sub
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  i32.const 1
                  call $fn_5657
                  local.set 2
                end
                local.get 10
                i32.const 16
                i32.add
                global.set 0
                local.get 4
                local.get 2
                i32.store offset=152
                local.get 2
                br_if 3 (;@3;)
              end
              local.get 15
              i32.load offset=48
              i32.eqz
              br_if 2 (;@3;)
              local.get 15
              i32.load offset=52
              i32.load8_u offset=5
              i32.const 4
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 15
              local.get 15
              i32.load offset=36
              i32.const 64
              i32.or
              i32.store offset=36
              br 2 (;@3;)
            end
            local.get 4
            i32.const 21
            i32.store offset=152
          end
          local.get 0
          local.get 12
          i32.load offset=564
          call_indirect (type 0)
        end
        local.get 0
        local.get 12
        i32.load offset=104
        i32.store offset=24
        local.get 25
        i32.eqz
        br_if 1 (;@1;)
        local.get 12
        i32.load offset=128
        i32.load offset=52
        local.tee 0
        i32.load offset=4
        local.get 4
        i32.const 104
        i32.add
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 0
      local.get 12
      i32.load offset=104
      i32.store offset=24
    end
    local.get 4
    i32.load offset=152
    local.get 4
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 3512
  ;; Public source: FT_Get_Var_Design_Coordinates | third_party/externals/freetype/src/base/ftmm.c | match: exact
  (func $fn_3512 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const 6
    local.set 4
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 35
        return
      end
      local.get 0
      i32.load8_u offset=9
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=128
          local.tee 5
          i32.load offset=32
          local.tee 3
          i32.const 2
          i32.add
          br_table 2 (;@1;) 1 (;@2;) 0 (;@3;) 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=96
          local.tee 3
          i32.load
          i32.load offset=32
          local.tee 6
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
          local.get 3
          i32.const 33454
          local.get 6
          call_indirect (type 3)
          local.set 3
          local.get 0
          i32.load offset=128
          local.set 5
        end
        local.get 5
        local.get 3
        i32.const -2
        local.get 3
        select
        i32.store offset=32
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=24
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      call_indirect (type 5)
      local.set 4
    end
    local.get 4)
  ;; Function 3513
  ;; Public source: FT_Get_MM_Var | third_party/externals/freetype/src/base/ftmm.c | match: exact
  (func $fn_3513 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const 6
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 35
        return
      end
      local.get 0
      i32.load8_u offset=9
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=128
          local.tee 4
          i32.load offset=32
          local.tee 2
          i32.const 2
          i32.add
          br_table 2 (;@1;) 1 (;@2;) 0 (;@3;) 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=96
          local.tee 2
          i32.load
          i32.load offset=32
          local.tee 5
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 2
          i32.const 33454
          local.get 5
          call_indirect (type 3)
          local.set 2
          local.get 0
          i32.load offset=128
          local.set 4
        end
        local.get 4
        local.get 2
        i32.const -2
        local.get 2
        select
        i32.store offset=32
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=16
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      call_indirect (type 3)
      local.set 3
    end
    local.get 3)
  ;; Function 3514
  ;; Public source: SkPathPriv::ComputeFirstDirection(SkPath const&) | src/core/SkPath.cpp | match: close
  (func $fn_3514 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load
      i32.atomic.load8_u offset=88
      local.tee 1
      i32.const 2
      i32.le_u
      if  ;; label = @2
        i32.const 1
        i32.const 2
        local.get 1
        i32.const 1
        i32.eq
        select
        i32.const 0
        local.get 1
        select
        br 1 (;@1;)
      end
      local.get 2
      i32.const 8
      i32.add
      local.tee 1
      local.get 0
      i32.load
      local.get 0
      i32.load8_u offset=4
      i32.const 0
      call $fn_1560
      local.get 2
      i32.const 1
      i32.store8 offset=60
      local.get 1
      call $fn_5857
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3515
  ;; Public source: af_glyph_hints_done | third_party/externals/freetype/src/autofit/autofit.c | match: close
  (func $fn_3515 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 0
      i64.const 0
      i64.store offset=52 align=4
      local.get 0
      i32.load offset=60
      local.tee 1
      local.get 0
      i32.const 80
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store offset=60
      end
      local.get 0
      i64.const 0
      i64.store offset=64 align=4
      local.get 0
      i32.load offset=72
      local.tee 1
      local.get 0
      i32.const 872
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store offset=72
      end
      local.get 0
      i64.const 0
      i64.store offset=1400 align=4
      local.get 0
      i32.load offset=1408
      local.tee 1
      local.get 0
      i32.const 1428
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store offset=1408
      end
      local.get 0
      i64.const 0
      i64.store offset=1412 align=4
      local.get 0
      i32.load offset=1420
      local.tee 1
      local.get 0
      i32.const 2220
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store offset=1420
      end
      local.get 0
      i32.load offset=40
      local.tee 1
      local.get 0
      i32.const 2760
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store offset=40
      end
      local.get 0
      i32.load offset=44
      local.tee 1
      local.get 0
      i32.const 2792
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store offset=44
      end
      local.get 0
      i32.load offset=48
      local.tee 1
      local.get 0
      i32.const 2824
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store offset=48
      end
      local.get 0
      i64.const 0
      i64.store offset=32 align=4
      local.get 0
      i32.load offset=28
      local.tee 1
      local.get 0
      i32.const 2856
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store offset=28
      end
      local.get 0
      i32.const 0
      i32.store
      local.get 0
      i64.const 0
      i64.store offset=20 align=4
    end)
  ;; Function 3516
  ;; Public source: open_face_from_buffer | third_party/externals/freetype/src/base/ftbase.c | match: close
  (func $fn_3516 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    local.get 0
    i32.load
    local.set 7
    local.get 8
    i32.const 0
    i32.store offset=20
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          if (result i32)  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 6
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.const 20
            i32.add
            local.set 9
            local.get 0
            i32.const 20
            i32.add
            local.set 6
            loop  ;; label = @5
              local.get 6
              i32.load
              local.tee 10
              i32.load
              i32.load offset=8
              local.get 4
              call $fn_235
              if  ;; label = @6
                local.get 9
                local.get 6
                i32.const 4
                i32.add
                local.tee 6
                i32.gt_u
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            local.get 8
            local.get 10
            i32.store offset=20
            i32.const 10
          else
            i32.const 2
          end
          local.set 4
          local.get 1
          br_if 1 (;@2;)
          i32.const 6
          local.set 6
          br 2 (;@1;)
        end
        i32.const 11
        local.set 6
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 7
        local.get 1
        local.get 7
        i32.load offset=8
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 7
      i32.const 40
      local.get 7
      i32.load offset=4
      call_indirect (type 3)
      local.tee 6
      i32.eqz
      if  ;; label = @2
        local.get 7
        local.get 1
        local.get 7
        i32.load offset=8
        call_indirect (type 2)
        i32.const 64
        local.set 6
        br 1 (;@1;)
      end
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=1
      local.get 6
      local.get 7
      i32.store offset=12
      local.get 6
      i32.const 0
      i32.store offset=8
      local.get 6
      local.get 2
      i32.store offset=4
      local.get 6
      local.get 1
      i32.store
      local.get 6
      i64.const 0
      i64.store offset=32 align=1
      local.get 6
      i32.const 1467
      i32.store offset=24
      local.get 8
      local.get 4
      i32.store
      local.get 8
      local.get 6
      i32.store offset=16
      local.get 0
      local.get 8
      local.get 3
      local.get 5
      i32.const 0
      call $fn_2095
      local.set 6
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 3517
  ;; Direct call path from pencil_path_compute_tight_bounds
  ;; Direct callers in the API: pencil_path_compute_tight_bounds
  (func $via_path_compute_tight_bounds_3517 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 1
      i32.load8_u offset=89
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        v128.load offset=60 align=4
        v128.store align=4
        br 1 (;@1;)
      end
      local.get 6
      local.get 1
      i64.load offset=36 align=4
      local.tee 21
      i64.store offset=40 align=4
      local.get 6
      local.get 1
      i64.load offset=52 align=4
      local.tee 22
      i64.store offset=32 align=4
      local.get 1
      i64.load offset=44 align=4
      local.set 20
      local.get 6
      local.get 21
      i64.store offset=16
      local.get 6
      local.get 22
      i64.store offset=8
      local.get 6
      local.get 20
      i64.store offset=24 align=4
      local.get 6
      local.get 20
      i64.store
      global.get 0
      i32.const 96
      i32.sub
      local.tee 1
      global.set 0
      block  ;; label = @2
        local.get 6
        i32.load offset=12
        i32.eqz
        if  ;; label = @3
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load offset=20
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=16
            local.tee 4
            f32.load offset=4
            local.set 14
            local.get 4
            f32.load
            local.set 15
            local.get 6
            i64.load offset=8 align=4
            local.tee 20
            i64.const 4294967296
            i64.lt_u
            if  ;; label = @5
              local.get 14
              local.set 16
              local.get 15
              local.set 17
              br 2 (;@3;)
            end
            local.get 20
            i32.wrap_i64
            local.tee 8
            local.get 20
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.add
            local.set 11
            local.get 6
            i32.load
            local.set 9
            local.get 15
            local.set 17
            local.get 14
            local.set 16
            loop  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 8
                  i32.load8_u
                  local.tee 3
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.const 5
                  i32.ge_u
                  if  ;; label = @8
                    local.get 3
                    br_if 4 (;@4;)
                    local.get 1
                    local.get 4
                    i64.load align=4
                    i64.store
                    i32.const 1
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.const 8
                  i32.sub
                  local.set 5
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            br_table 0 (;@12;) 1 (;@11;) 2 (;@10;) 3 (;@9;) 6 (;@6;)
                          end
                          local.get 1
                          local.get 4
                          i64.load align=4
                          i64.store
                          i32.const 1
                          br 4 (;@7;)
                        end
                        local.get 5
                        f32.load
                        local.get 4
                        f32.load
                        local.get 4
                        f32.load offset=8
                        local.get 1
                        i32.const -64
                        i32.sub
                        local.tee 7
                        call $via_path_compute_tight_bounds_4334
                        local.set 2
                        i32.const 0
                        local.set 3
                        local.get 4
                        i32.const 4
                        i32.sub
                        f32.load
                        local.get 4
                        f32.load offset=4
                        local.get 4
                        f32.load offset=12
                        local.get 2
                        i32.const 2
                        i32.shl
                        local.get 7
                        i32.add
                        call $via_path_compute_tight_bounds_4334
                        local.get 2
                        i32.add
                        local.tee 2
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 1
                            i32.const 56
                            i32.add
                            local.get 5
                            local.get 1
                            i32.const -64
                            i32.sub
                            local.get 3
                            i32.const 2
                            i32.shl
                            i32.add
                            f32.load
                            call $fn_1907
                            local.get 1
                            local.get 3
                            i32.const 3
                            i32.shl
                            i32.add
                            local.get 1
                            i64.load offset=56
                            i64.store
                            local.get 3
                            i32.const 1
                            i32.add
                            local.tee 3
                            local.get 2
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 1
                        local.get 2
                        i32.const 3
                        i32.shl
                        i32.add
                        local.get 4
                        i64.load offset=8 align=4
                        i64.store
                        br 2 (;@8;)
                      end
                      local.get 9
                      f32.load
                      local.set 12
                      local.get 1
                      local.get 5
                      i64.load align=4
                      i64.store offset=64
                      local.get 1
                      local.get 4
                      i64.load align=4
                      i64.store offset=72
                      local.get 4
                      i64.load offset=8 align=4
                      local.set 20
                      local.get 1
                      local.get 12
                      f32.const 0x1p+0 (;=1;)
                      local.get 12
                      local.get 12
                      f32.sub
                      local.tee 13
                      local.get 13
                      f32.eq
                      select
                      f32.const 0x1p+0 (;=1;)
                      local.get 12
                      f32.const 0x0p+0 (;=0;)
                      f32.gt
                      select
                      f32.store offset=88
                      local.get 1
                      local.get 20
                      i64.store offset=80
                      i32.const 0
                      local.set 3
                      global.get 0
                      i32.const 16
                      i32.sub
                      local.tee 5
                      global.set 0
                      local.get 1
                      i32.const -64
                      i32.sub
                      local.tee 2
                      f32.load offset=24
                      local.tee 13
                      local.get 2
                      f32.load offset=16
                      local.get 2
                      f32.load
                      local.tee 18
                      f32.sub
                      local.tee 12
                      f32.mul
                      local.get 12
                      f32.sub
                      local.get 12
                      local.get 13
                      local.get 2
                      f32.load offset=8
                      local.get 18
                      f32.sub
                      f32.mul
                      local.tee 12
                      local.get 12
                      f32.add
                      f32.sub
                      local.get 12
                      local.get 5
                      i32.const 8
                      i32.add
                      call $fn_711
                      local.tee 7
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 1
                        local.get 5
                        f32.load offset=8
                        f32.store offset=56
                      end
                      local.get 5
                      i32.const 16
                      i32.add
                      global.set 0
                      local.get 1
                      i32.const 56
                      i32.add
                      local.get 7
                      i32.const 1
                      i32.eq
                      local.tee 7
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 10
                      global.get 0
                      i32.const 16
                      i32.sub
                      local.tee 5
                      global.set 0
                      local.get 2
                      f32.load offset=24
                      local.tee 13
                      local.get 2
                      f32.load offset=20
                      local.get 2
                      f32.load offset=4
                      local.tee 18
                      f32.sub
                      local.tee 12
                      f32.mul
                      local.get 12
                      f32.sub
                      local.get 12
                      local.get 13
                      local.get 2
                      f32.load offset=12
                      local.get 18
                      f32.sub
                      f32.mul
                      local.tee 12
                      local.get 12
                      f32.add
                      f32.sub
                      local.get 12
                      local.get 5
                      i32.const 8
                      i32.add
                      call $fn_711
                      local.tee 2
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 10
                        local.get 5
                        f32.load offset=8
                        f32.store
                      end
                      local.get 5
                      i32.const 16
                      i32.add
                      global.set 0
                      local.get 7
                      local.get 2
                      i32.const 1
                      i32.eq
                      i32.add
                      local.tee 2
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 1
                          i32.const 48
                          i32.add
                          local.get 1
                          i32.const -64
                          i32.sub
                          local.get 1
                          i32.const 56
                          i32.add
                          local.get 3
                          i32.const 2
                          i32.shl
                          i32.add
                          f32.load
                          call $fn_3789
                          local.get 1
                          local.get 3
                          i32.const 3
                          i32.shl
                          i32.add
                          local.get 1
                          i64.load offset=48
                          i64.store
                          local.get 3
                          i32.const 1
                          i32.add
                          local.tee 3
                          local.get 2
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 1
                      local.get 2
                      i32.const 3
                      i32.shl
                      i32.add
                      local.get 4
                      i64.load offset=8 align=4
                      i64.store
                      local.get 2
                      i32.const 1
                      i32.add
                      br 2 (;@7;)
                    end
                    local.get 5
                    f32.load
                    local.get 4
                    f32.load
                    local.get 4
                    f32.load offset=8
                    local.get 4
                    f32.load offset=16
                    local.get 1
                    i32.const -64
                    i32.sub
                    local.tee 7
                    call $via_path_compute_tight_bounds_4137
                    local.set 2
                    i32.const 0
                    local.set 3
                    local.get 4
                    i32.const 4
                    i32.sub
                    f32.load
                    local.get 4
                    f32.load offset=4
                    local.get 4
                    f32.load offset=12
                    local.get 4
                    f32.load offset=20
                    local.get 2
                    i32.const 2
                    i32.shl
                    local.get 7
                    i32.add
                    call $via_path_compute_tight_bounds_4137
                    local.get 2
                    i32.add
                    local.tee 2
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 5
                        local.get 1
                        i32.const -64
                        i32.sub
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        f32.load
                        local.get 1
                        local.get 3
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.const 0
                        call $fn_1290
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 3
                        local.get 2
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 1
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    local.get 4
                    i64.load offset=16 align=4
                    i64.store
                  end
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 1
                  i32.add
                end
                local.tee 2
                i32.const 1
                i32.and
                i32.const 0
                local.set 3
                local.get 2
                i32.const 1
                i32.ne
                if  ;; label = @7
                  local.get 2
                  i32.const -2
                  i32.and
                  local.set 10
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    local.get 1
                    local.get 3
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 5
                    f32.load offset=8
                    local.set 12
                    local.get 5
                    f32.load
                    local.set 13
                    local.get 5
                    f32.load offset=12
                    local.set 18
                    local.get 5
                    f32.load offset=4
                    local.tee 19
                    i32.reinterpret_f32
                    i32.const 2147483647
                    i32.and
                    i32.const 2139095040
                    i32.le_u
                    if  ;; label = @9
                      local.get 19
                      local.get 16
                      local.get 19
                      f32.max
                      local.get 16
                      i32.reinterpret_f32
                      i32.const 2147483647
                      i32.and
                      i32.const 2139095040
                      i32.gt_u
                      select
                      local.set 16
                    end
                    local.get 18
                    i32.reinterpret_f32
                    i32.const 2147483647
                    i32.and
                    i32.const 2139095040
                    i32.le_u
                    if  ;; label = @9
                      local.get 18
                      local.get 16
                      local.get 18
                      f32.max
                      local.get 16
                      i32.reinterpret_f32
                      i32.const 2147483647
                      i32.and
                      i32.const 2139095040
                      i32.gt_u
                      select
                      local.set 16
                    end
                    local.get 13
                    i32.reinterpret_f32
                    i32.const 2147483647
                    i32.and
                    i32.const 2139095040
                    i32.le_u
                    if  ;; label = @9
                      local.get 13
                      local.get 13
                      local.get 17
                      f32.max
                      local.get 17
                      i32.reinterpret_f32
                      i32.const 2147483647
                      i32.and
                      i32.const 2139095040
                      i32.gt_u
                      select
                      local.set 17
                    end
                    local.get 12
                    i32.reinterpret_f32
                    i32.const 2147483647
                    i32.and
                    i32.const 2139095040
                    i32.le_u
                    if  ;; label = @9
                      local.get 12
                      local.get 12
                      local.get 17
                      f32.max
                      local.get 17
                      i32.reinterpret_f32
                      i32.const 2147483647
                      i32.and
                      i32.const 2139095040
                      i32.gt_u
                      select
                      local.set 17
                    end
                    local.get 19
                    i32.reinterpret_f32
                    i32.const 2147483647
                    i32.and
                    i32.const 2139095040
                    i32.le_u
                    if  ;; label = @9
                      local.get 19
                      local.get 14
                      local.get 19
                      f32.min
                      local.get 14
                      i32.reinterpret_f32
                      i32.const 2147483647
                      i32.and
                      i32.const 2139095040
                      i32.gt_u
                      select
                      local.set 14
                    end
                    local.get 18
                    i32.reinterpret_f32
                    i32.const 2147483647
                    i32.and
                    i32.const 2139095040
                    i32.le_u
                    if  ;; label = @9
                      local.get 18
                      local.get 14
                      local.get 18
                      f32.min
                      local.get 14
                      i32.reinterpret_f32
                      i32.const 2147483647
                      i32.and
                      i32.const 2139095040
                      i32.gt_u
                      select
                      local.set 14
                    end
                    local.get 13
                    i32.reinterpret_f32
                    i32.const 2147483647
                    i32.and
                    i32.const 2139095040
                    i32.le_u
                    if  ;; label = @9
                      local.get 13
                      local.get 13
                      local.get 15
                      f32.min
                      local.get 15
                      i32.reinterpret_f32
                      i32.const 2147483647
                      i32.and
                      i32.const 2139095040
                      i32.gt_u
                      select
                      local.set 15
                    end
                    local.get 12
                    i32.reinterpret_f32
                    i32.const 2147483647
                    i32.and
                    i32.const 2139095040
                    i32.le_u
                    if  ;; label = @9
                      local.get 12
                      local.get 12
                      local.get 15
                      f32.min
                      local.get 15
                      i32.reinterpret_f32
                      i32.const 2147483647
                      i32.and
                      i32.const 2139095040
                      i32.gt_u
                      select
                      local.set 15
                    end
                    local.get 3
                    i32.const 2
                    i32.add
                    local.set 3
                    local.get 2
                    i32.const 2
                    i32.add
                    local.tee 2
                    local.get 10
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 3
                i32.const 3
                i32.shl
                i32.add
                local.tee 3
                f32.load
                local.set 12
                local.get 3
                f32.load offset=4
                local.tee 13
                i32.reinterpret_f32
                i32.const 2147483647
                i32.and
                i32.const 2139095040
                i32.le_u
                if  ;; label = @7
                  local.get 13
                  local.get 13
                  local.get 16
                  f32.max
                  local.get 16
                  i32.reinterpret_f32
                  i32.const 2147483647
                  i32.and
                  i32.const 2139095040
                  i32.gt_u
                  select
                  local.set 16
                end
                local.get 12
                i32.reinterpret_f32
                i32.const 2147483647
                i32.and
                i32.const 2139095040
                i32.le_u
                if  ;; label = @7
                  local.get 12
                  local.get 12
                  local.get 17
                  f32.max
                  local.get 17
                  i32.reinterpret_f32
                  i32.const 2147483647
                  i32.and
                  i32.const 2139095040
                  i32.gt_u
                  select
                  local.set 17
                end
                local.get 13
                i32.reinterpret_f32
                i32.const 2147483647
                i32.and
                i32.const 2139095040
                i32.le_u
                if  ;; label = @7
                  local.get 13
                  local.get 13
                  local.get 14
                  f32.min
                  local.get 14
                  i32.reinterpret_f32
                  i32.const 2147483647
                  i32.and
                  i32.const 2139095040
                  i32.gt_u
                  select
                  local.set 14
                end
                local.get 12
                i32.reinterpret_f32
                i32.const 2147483647
                i32.and
                i32.const 2139095040
                i32.le_u
                if  ;; label = @7
                  local.get 12
                  local.get 12
                  local.get 15
                  f32.min
                  local.get 15
                  i32.reinterpret_f32
                  i32.const 2147483647
                  i32.and
                  i32.const 2139095040
                  i32.gt_u
                  select
                  local.set 15
                end
              end
              i32.const 1
              local.set 3
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 8
                        i32.load8_u
                        local.tee 2
                        br_table 2 (;@8;) 2 (;@8;) 3 (;@7;) 3 (;@7;) 1 (;@9;) 0 (;@10;) 6 (;@4;)
                      end
                      i32.const 0
                      local.set 3
                      br 1 (;@8;)
                    end
                    i32.const 3
                    local.set 3
                  end
                  local.get 4
                  local.get 3
                  i32.const 3
                  i32.shl
                  i32.add
                  br 1 (;@6;)
                end
                local.get 9
                i32.const 4
                i32.const 0
                local.get 2
                i32.const 3
                i32.eq
                select
                i32.add
                local.set 9
                local.get 4
                i32.const 16
                i32.add
              end
              local.set 4
              local.get 11
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          unreachable
        end
        local.get 0
        local.get 16
        f32.store offset=12
        local.get 0
        local.get 17
        f32.store offset=8
        local.get 0
        local.get 14
        f32.store offset=4
        local.get 0
        local.get 15
        f32.store
      end
      local.get 1
      i32.const 96
      i32.add
      global.set 0
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 3518
  ;; Direct call path from pencil_path_contains
  ;; Direct callers in the API: pencil_path_contains
  (func $via_path_contains_3518 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 24
    global.set 0
    local.get 24
    i32.const 24
    i32.add
    local.tee 19
    local.get 0
    i32.load
    local.get 0
    i32.load8_u offset=4
    i32.const 0
    call $fn_1560
    local.get 24
    i32.const 1
    i32.store8 offset=76
    local.get 24
    local.get 1
    i64.load align=4
    local.tee 34
    i64.store offset=8
    local.get 24
    local.get 34
    i64.store offset=16
    global.get 0
    i32.const 176
    i32.sub
    local.tee 18
    global.set 0
    local.get 19
    i32.load8_u offset=40
    local.tee 30
    i32.const 2
    i32.and
    local.tee 29
    i32.const 1
    i32.shr_u
    local.set 0
    block  ;; label = @1
      local.get 19
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 24
      f32.load offset=8
      local.tee 7
      local.get 19
      f32.load offset=24
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      local.get 19
      f32.load offset=32
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 24
      f32.load offset=12
      local.tee 5
      local.get 19
      f32.load offset=28
      f32.ge
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 19
      f32.load offset=36
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 18
      i32.const 0
      i32.store offset=44
      local.get 18
      i32.const 4
      i32.add
      local.get 19
      call $fn_1790
      local.tee 22
      i32.const 20
      i32.add
      local.set 28
      local.get 18
      i32.const 112
      i32.add
      local.set 31
      local.get 18
      i32.const 124
      i32.add
      local.set 32
      loop  ;; label = @2
        local.get 22
        i32.load offset=16
        local.set 26
        local.get 22
        i32.load offset=8
        local.set 20
        local.get 22
        i32.load8_u offset=36
        local.set 23
        local.get 22
        i32.load
        local.set 0
        local.get 22
        i32.load offset=4
        local.set 27
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result f32)  ;; label = @11
                          loop  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 0
                                    local.get 27
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 23
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 20
                                        local.set 1
                                        br 4 (;@14;)
                                      end
                                      local.get 0
                                      i32.load8_u
                                      local.set 21
                                      local.get 0
                                      i32.const 1
                                      i32.add
                                      local.set 0
                                      local.get 20
                                      local.set 1
                                      local.get 21
                                      br_table 1 (;@16;) 4 (;@13;) 4 (;@13;) 4 (;@13;) 4 (;@13;) 2 (;@15;) 4 (;@13;)
                                    end
                                    local.get 23
                                    i32.const 1
                                    i32.and
                                    i32.eqz
                                    br_if 9 (;@7;)
                                    local.get 22
                                    local.get 22
                                    i32.load offset=8
                                    i32.const 8
                                    i32.sub
                                    i64.load align=4
                                    local.tee 34
                                    i64.store offset=20 align=4
                                    local.get 22
                                    local.get 22
                                    i32.load offset=12
                                    i64.load align=4
                                    i64.store offset=28 align=4
                                    local.get 22
                                    i32.const 256
                                    i32.store16 offset=36
                                    local.get 28
                                    local.set 0
                                    local.get 34
                                    i32.wrap_i64
                                    f32.reinterpret_i32
                                    br 5 (;@11;)
                                  end
                                  local.get 22
                                  local.get 0
                                  i32.store
                                  local.get 22
                                  local.get 22
                                  i32.load offset=8
                                  local.tee 0
                                  i32.const 8
                                  i32.sub
                                  i64.load align=4
                                  local.tee 34
                                  i64.store offset=20 align=4
                                  local.get 22
                                  local.get 22
                                  i32.load offset=12
                                  i64.load align=4
                                  i64.store offset=28 align=4
                                  local.get 22
                                  local.get 0
                                  i32.const 8
                                  i32.add
                                  i32.store offset=8
                                  local.get 22
                                  local.get 0
                                  i32.store offset=12
                                  local.get 22
                                  i32.const 256
                                  i32.store16 offset=36
                                  local.get 28
                                  local.set 0
                                  local.get 34
                                  i32.wrap_i64
                                  f32.reinterpret_i32
                                  br 4 (;@11;)
                                end
                                local.get 22
                                local.get 0
                                i32.store
                                local.get 22
                                local.get 22
                                i32.load offset=8
                                i32.const 8
                                i32.sub
                                i64.load align=4
                                local.tee 34
                                i64.store offset=20 align=4
                                local.get 22
                                local.get 22
                                i32.load offset=12
                                i64.load align=4
                                i64.store offset=28 align=4
                                local.get 22
                                i32.const 256
                                i32.store16 offset=36
                                local.get 28
                                local.set 0
                                local.get 34
                                i32.wrap_i64
                                f32.reinterpret_i32
                                br 3 (;@11;)
                              end
                              loop  ;; label = @14
                                local.get 0
                                i32.load8_u
                                local.set 21
                                local.get 0
                                i32.const 1
                                i32.add
                                local.set 0
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 21
                                    br_table 0 (;@16;) 3 (;@13;) 3 (;@13;) 3 (;@13;) 3 (;@13;) 1 (;@15;) 3 (;@13;)
                                  end
                                  local.get 22
                                  local.get 1
                                  i32.store offset=12
                                  local.get 22
                                  local.get 1
                                  i32.const 8
                                  i32.add
                                  local.tee 1
                                  i32.store offset=8
                                end
                                local.get 0
                                local.get 27
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              br 6 (;@7;)
                            end
                            local.get 22
                            local.get 0
                            i32.store
                            i32.const 1
                            local.set 23
                            local.get 22
                            i32.const 1
                            i32.store16 offset=36
                            local.get 22
                            local.get 26
                            local.get 21
                            i32.const 1
                            i32.sub
                            local.tee 33
                            local.get 21
                            i32.and
                            i32.const 1
                            i32.shl
                            i32.add
                            local.tee 26
                            i32.store offset=16
                            local.get 22
                            local.get 1
                            local.get 21
                            i32.const 2
                            i32.shl
                            i32.const 8
                            i32.add
                            i32.const 2040
                            i32.and
                            i32.add
                            local.tee 20
                            i32.store offset=8
                            block  ;; label = @13
                              local.get 33
                              br_table 0 (;@13;) 3 (;@10;) 4 (;@9;) 5 (;@8;) 1 (;@12;)
                            end
                          end
                          local.get 1
                          i32.const 8
                          i32.sub
                          local.tee 0
                          f32.load
                        end
                        local.set 4
                        i32.const 0
                        local.set 23
                        local.get 5
                        local.get 0
                        f32.load offset=12
                        local.tee 3
                        local.get 0
                        f32.load offset=4
                        local.tee 2
                        local.get 2
                        local.get 3
                        f32.gt
                        local.tee 1
                        select
                        f32.lt
                        br_if 7 (;@3;)
                        local.get 5
                        local.get 2
                        local.get 3
                        local.get 1
                        select
                        local.tee 8
                        f32.gt
                        br_if 7 (;@3;)
                        local.get 0
                        f32.load offset=8
                        local.set 6
                        block  ;; label = @11
                          local.get 2
                          local.get 3
                          f32.eq
                          if  ;; label = @12
                            local.get 4
                            local.get 7
                            f32.sub
                            local.get 6
                            local.get 7
                            f32.sub
                            f32.mul
                            f32.const 0x0p+0 (;=0;)
                            f32.le
                            i32.eqz
                            br_if 8 (;@4;)
                            local.get 6
                            local.get 7
                            f32.ne
                            br_if 1 (;@11;)
                            br 8 (;@4;)
                          end
                          local.get 4
                          local.get 7
                          f32.ne
                          br_if 7 (;@4;)
                          local.get 2
                          local.get 5
                          f32.ne
                          br_if 7 (;@4;)
                        end
                        local.get 18
                        local.get 18
                        i32.load offset=44
                        i32.const 1
                        i32.add
                        i32.store offset=44
                        br 8 (;@2;)
                      end
                      local.get 1
                      i32.const 8
                      i32.sub
                      local.set 0
                      local.get 24
                      f32.load offset=12
                      local.set 2
                      local.get 24
                      f32.load offset=8
                      local.set 3
                      block  ;; label = @10
                        local.get 1
                        i32.const 4
                        i32.sub
                        f32.load
                        local.tee 8
                        local.get 1
                        f32.load offset=4
                        local.tee 4
                        f32.eq
                        br_if 0 (;@10;)
                        local.get 1
                        f32.load offset=12
                        local.set 6
                        local.get 4
                        local.get 8
                        f32.gt
                        if  ;; label = @11
                          local.get 4
                          local.get 6
                          f32.le
                          br_if 1 (;@10;)
                          br 6 (;@5;)
                        end
                        local.get 4
                        local.get 6
                        f32.ge
                        i32.eqz
                        br_if 5 (;@5;)
                      end
                      local.get 0
                      i32.const 3
                      local.get 3
                      local.get 2
                      local.get 18
                      i32.const 44
                      i32.add
                      call $via_path_contains_3602
                      local.get 25
                      i32.add
                      local.set 25
                      br 7 (;@2;)
                    end
                    local.get 24
                    f32.load offset=12
                    local.set 6
                    local.get 24
                    f32.load offset=8
                    local.set 8
                    local.get 26
                    f32.load
                    local.set 2
                    local.get 18
                    i32.const -64
                    i32.sub
                    local.get 1
                    i64.load offset=8 align=4
                    i64.store
                    local.get 18
                    local.get 1
                    i32.const 8
                    i32.sub
                    v128.load align=4
                    v128.store offset=48 align=8
                    local.get 18
                    local.get 2
                    f32.const 0x1p+0 (;=1;)
                    local.get 2
                    local.get 2
                    f32.sub
                    local.tee 3
                    local.get 3
                    f32.eq
                    select
                    f32.const 0x1p+0 (;=1;)
                    local.get 2
                    f32.const 0x0p+0 (;=0;)
                    f32.gt
                    select
                    f32.store offset=72
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.const 4
                        i32.sub
                        f32.load
                        local.tee 4
                        local.get 1
                        f32.load offset=4
                        local.tee 2
                        f32.eq
                        br_if 0 (;@10;)
                        local.get 1
                        f32.load offset=12
                        local.set 3
                        block  ;; label = @11
                          local.get 2
                          local.get 4
                          f32.gt
                          if  ;; label = @12
                            local.get 2
                            local.get 3
                            f32.le
                            i32.eqz
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                          local.get 2
                          local.get 3
                          f32.ge
                          br_if 1 (;@10;)
                        end
                        global.get 0
                        i32.const 16
                        i32.sub
                        local.tee 0
                        global.set 0
                        block (result i32)  ;; label = @11
                          i32.const 0
                          local.get 18
                          f32.load offset=72
                          local.tee 3
                          local.get 18
                          f32.load offset=68
                          local.tee 9
                          local.get 18
                          f32.load offset=52
                          local.tee 4
                          f32.sub
                          local.tee 2
                          f32.mul
                          local.get 2
                          f32.sub
                          local.get 2
                          local.get 3
                          local.get 18
                          f32.load offset=60
                          local.tee 11
                          local.get 4
                          f32.sub
                          f32.mul
                          local.tee 2
                          local.get 2
                          f32.add
                          f32.sub
                          local.get 2
                          local.get 0
                          i32.const 8
                          i32.add
                          call $fn_711
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          drop
                          local.get 0
                          f32.load offset=8
                          local.set 2
                          local.get 18
                          f32.load offset=48
                          local.set 10
                          local.get 18
                          f32.load offset=64
                          local.set 12
                          local.get 18
                          f32.load offset=56
                          local.set 13
                          local.get 18
                          local.get 18
                          i64.load offset=48 align=4
                          local.tee 35
                          i64.store offset=96 align=4
                          local.get 18
                          local.get 3
                          local.get 11
                          f32.mul
                          local.tee 11
                          local.get 2
                          local.get 9
                          local.get 11
                          f32.sub
                          f32.mul
                          f32.add
                          local.tee 14
                          local.get 3
                          local.get 2
                          f32.const 0x1p+0 (;=1;)
                          local.get 3
                          f32.sub
                          f32.mul
                          f32.add
                          local.tee 9
                          f32.div
                          local.tee 15
                          f32.store offset=136
                          local.get 18
                          local.get 4
                          local.get 2
                          local.get 11
                          local.get 4
                          f32.sub
                          f32.mul
                          f32.add
                          local.tee 11
                          local.get 2
                          local.get 3
                          f32.const -0x1p+0 (;=-1;)
                          f32.add
                          f32.mul
                          f32.const 0x1p+0 (;=1;)
                          f32.add
                          local.tee 4
                          f32.div
                          local.tee 16
                          f32.store offset=108
                          local.get 18
                          local.get 3
                          local.get 13
                          f32.mul
                          local.tee 3
                          local.get 2
                          local.get 12
                          local.get 3
                          f32.sub
                          f32.mul
                          f32.add
                          local.tee 12
                          local.get 9
                          f32.div
                          local.tee 13
                          f32.store offset=132
                          local.get 18
                          local.get 10
                          local.get 2
                          local.get 3
                          local.get 10
                          f32.sub
                          f32.mul
                          f32.add
                          local.tee 10
                          local.get 4
                          f32.div
                          local.tee 17
                          f32.store offset=104
                          local.get 18
                          local.get 11
                          local.get 2
                          local.get 14
                          local.get 11
                          f32.sub
                          f32.mul
                          f32.add
                          local.get 4
                          local.get 2
                          local.get 9
                          local.get 4
                          f32.sub
                          f32.mul
                          f32.add
                          local.tee 11
                          f32.div
                          local.tee 3
                          f32.store offset=128
                          local.get 18
                          local.get 3
                          f32.store offset=116
                          local.get 18
                          local.get 10
                          local.get 2
                          local.get 12
                          local.get 10
                          f32.sub
                          f32.mul
                          f32.add
                          local.get 11
                          f32.div
                          local.tee 2
                          f32.store offset=124
                          local.get 18
                          local.get 2
                          f32.store offset=112
                          local.get 18
                          i64.load offset=64 align=4
                          local.set 34
                          local.get 18
                          local.get 9
                          local.get 11
                          f32.sqrt
                          local.tee 9
                          f32.div
                          local.tee 10
                          f32.store offset=148
                          local.get 18
                          local.get 4
                          local.get 9
                          f32.div
                          local.tee 4
                          f32.store offset=120
                          local.get 18
                          local.get 34
                          i64.store offset=140 align=4
                          i32.const 0
                          local.get 10
                          local.get 15
                          local.get 13
                          local.get 3
                          local.get 2
                          local.get 4
                          local.get 3
                          local.get 2
                          local.get 16
                          local.get 17
                          local.get 35
                          i32.wrap_i64
                          f32.reinterpret_i32
                          local.tee 2
                          local.get 2
                          f32.sub
                          local.get 35
                          i64.const 32
                          i64.shr_u
                          i32.wrap_i64
                          f32.reinterpret_i32
                          f32.mul
                          f32.mul
                          f32.mul
                          f32.mul
                          f32.mul
                          f32.mul
                          f32.mul
                          f32.mul
                          f32.mul
                          f32.mul
                          local.get 34
                          i32.wrap_i64
                          f32.reinterpret_i32
                          f32.mul
                          local.get 34
                          i64.const 32
                          i64.shr_u
                          i32.wrap_i64
                          f32.reinterpret_i32
                          f32.mul
                          f32.mul
                          local.tee 2
                          local.get 2
                          f32.ne
                          br_if 0 (;@11;)
                          drop
                          local.get 18
                          local.get 3
                          f32.store offset=136
                          local.get 18
                          local.get 3
                          f32.store offset=128
                          local.get 18
                          local.get 3
                          f32.store offset=108
                          i32.const 1
                        end
                        local.get 0
                        i32.const 16
                        i32.add
                        global.set 0
                        br_if 1 (;@9;)
                      end
                      local.get 18
                      i32.const 48
                      i32.add
                      local.get 8
                      local.get 6
                      local.get 18
                      i32.const 44
                      i32.add
                      call $via_path_contains_3601
                      local.get 25
                      i32.add
                      local.set 25
                      br 7 (;@2;)
                    end
                    local.get 18
                    i32.const 96
                    i32.add
                    local.get 8
                    local.get 6
                    local.get 18
                    i32.const 44
                    i32.add
                    local.tee 0
                    call $via_path_contains_3601
                    local.get 32
                    local.get 8
                    local.get 6
                    local.get 0
                    call $via_path_contains_3601
                    i32.add
                    local.get 25
                    i32.add
                    local.set 25
                    br 6 (;@2;)
                  end
                  local.get 24
                  f32.load offset=12
                  local.set 3
                  local.get 24
                  f32.load offset=8
                  local.set 2
                  i32.const 0
                  local.set 23
                  local.get 1
                  i32.const 8
                  i32.sub
                  local.get 18
                  i32.const 96
                  i32.add
                  call $fn_2221
                  local.tee 27
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                  i32.const 0
                  local.set 21
                  local.get 18
                  i32.load offset=44
                  local.set 26
                  loop  ;; label = @8
                    local.get 21
                    local.tee 0
                    i32.const 3
                    i32.eq
                    br_if 2 (;@6;)
                    i32.const 0
                    local.set 1
                    block  ;; label = @9
                      local.get 3
                      local.get 18
                      i32.const 96
                      i32.add
                      local.get 0
                      i32.const 24
                      i32.mul
                      i32.add
                      local.tee 21
                      f32.load offset=28
                      local.tee 9
                      local.get 21
                      f32.load offset=4
                      local.tee 8
                      local.get 8
                      local.get 9
                      f32.gt
                      local.tee 20
                      select
                      f32.lt
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 8
                      local.get 9
                      local.get 20
                      select
                      local.tee 10
                      f32.gt
                      br_if 0 (;@9;)
                      local.get 21
                      f32.load offset=24
                      local.set 4
                      local.get 21
                      f32.load
                      local.set 6
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 8
                          local.get 9
                          f32.eq
                          if  ;; label = @12
                            local.get 6
                            local.get 2
                            f32.sub
                            local.get 4
                            local.get 2
                            f32.sub
                            f32.mul
                            f32.const 0x0p+0 (;=0;)
                            f32.le
                            i32.eqz
                            br_if 2 (;@10;)
                            local.get 2
                            local.get 4
                            f32.ne
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                          local.get 3
                          local.get 8
                          f32.ne
                          br_if 1 (;@10;)
                          local.get 2
                          local.get 6
                          f32.ne
                          br_if 1 (;@10;)
                        end
                        local.get 26
                        i32.const 1
                        i32.add
                        local.set 26
                        br 1 (;@9;)
                      end
                      local.get 3
                      local.get 10
                      f32.eq
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 4
                      local.get 21
                      f32.load offset=16
                      local.tee 8
                      local.get 21
                      f32.load offset=8
                      local.tee 9
                      local.get 6
                      local.get 6
                      local.get 9
                      f32.gt
                      select
                      local.tee 10
                      local.get 8
                      local.get 10
                      f32.lt
                      select
                      local.tee 10
                      local.get 4
                      local.get 10
                      f32.lt
                      select
                      f32.lt
                      br_if 0 (;@9;)
                      i32.const -1
                      i32.const 1
                      local.get 20
                      select
                      local.set 20
                      local.get 4
                      local.get 8
                      local.get 9
                      local.get 6
                      local.get 6
                      local.get 9
                      f32.lt
                      select
                      local.tee 6
                      local.get 6
                      local.get 8
                      f32.lt
                      select
                      local.tee 6
                      local.get 4
                      local.get 6
                      f32.gt
                      select
                      local.get 2
                      f32.lt
                      if  ;; label = @10
                        local.get 20
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 21
                      local.get 3
                      local.get 18
                      i32.const 48
                      i32.add
                      call $via_path_contains_2763
                      i32.eqz
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 21
                        f32.load
                        local.tee 4
                        local.get 18
                        f32.load offset=48
                        local.tee 8
                        local.get 21
                        f32.load offset=8
                        local.tee 6
                        local.get 4
                        f32.sub
                        f32.const 0x1.8p+1 (;=3;)
                        f32.mul
                        local.get 8
                        local.get 4
                        local.get 21
                        f32.load offset=16
                        local.tee 9
                        local.get 6
                        f32.sub
                        local.get 6
                        f32.sub
                        f32.add
                        f32.const 0x1.8p+1 (;=3;)
                        f32.mul
                        local.get 8
                        local.get 21
                        f32.load offset=24
                        local.tee 8
                        local.get 6
                        local.get 9
                        f32.sub
                        f32.const 0x1.8p+1 (;=3;)
                        f32.mul
                        f32.add
                        local.get 4
                        f32.sub
                        f32.mul
                        f32.add
                        f32.mul
                        f32.add
                        f32.mul
                        f32.add
                        local.tee 4
                        local.get 2
                        f32.sub
                        f32.abs
                        f32.const 0x1p-12 (;=0.000244141;)
                        f32.le
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        local.get 8
                        f32.eq
                        if  ;; label = @11
                          local.get 3
                          local.get 21
                          f32.load offset=28
                          f32.eq
                          br_if 1 (;@10;)
                        end
                        local.get 26
                        i32.const 1
                        i32.add
                        local.set 26
                        br 1 (;@9;)
                      end
                      local.get 20
                      i32.const 0
                      local.get 2
                      local.get 4
                      f32.gt
                      select
                      local.set 1
                    end
                    local.get 0
                    i32.const 1
                    i32.add
                    local.set 21
                    local.get 1
                    local.get 23
                    i32.add
                    local.set 23
                    local.get 0
                    local.get 27
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 18
                  local.get 26
                  i32.store offset=44
                  br 4 (;@3;)
                end
                local.get 25
                i32.const 1
                i32.and
                local.get 25
                local.get 30
                i32.const 253
                i32.and
                local.tee 1
                i32.const 1
                i32.eq
                select
                if  ;; label = @7
                  local.get 29
                  i32.eqz
                  local.set 0
                  br 6 (;@1;)
                end
                local.get 18
                i32.load offset=44
                local.tee 0
                i32.const 1
                i32.le_s
                if  ;; label = @7
                  local.get 29
                  i32.const 0
                  i32.ne
                  local.get 0
                  i32.const 0
                  i32.ne
                  i32.xor
                  local.set 0
                  br 6 (;@1;)
                end
                local.get 0
                i32.const 1
                i32.and
                local.tee 0
                i32.eqz
                local.get 1
                i32.const 1
                i32.ne
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 29
                  i32.const 0
                  i32.ne
                  local.get 0
                  i32.xor
                  local.set 0
                  br 6 (;@1;)
                end
                local.get 18
                i32.const 48
                i32.add
                local.tee 1
                i32.const 0
                i32.store offset=12
                local.get 1
                i64.const 0
                i64.store offset=4 align=4
                local.get 1
                i32.const 8
                i32.store
                local.get 18
                i32.const 4
                i32.add
                local.get 19
                call $fn_1790
                local.tee 20
                i32.const 20
                i32.add
                local.set 28
                local.get 18
                i32.const 144
                i32.add
                local.set 22
                local.get 18
                i32.const 120
                i32.add
                local.set 25
                loop  ;; label = @7
                  local.get 20
                  i32.load8_u offset=36
                  local.set 21
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 20
                                    i32.load
                                    local.tee 0
                                    local.get 20
                                    i32.load offset=4
                                    local.tee 23
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 21
                                      i32.const 1
                                      i32.and
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 0
                                      i32.load8_u
                                      local.set 21
                                      local.get 0
                                      i32.const 1
                                      i32.add
                                      local.set 0
                                      local.get 21
                                      br_table 6 (;@11;) 3 (;@14;) 3 (;@14;) 3 (;@14;) 3 (;@14;) 5 (;@12;) 3 (;@14;)
                                    end
                                    local.get 21
                                    i32.const 1
                                    i32.and
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    local.get 20
                                    local.get 20
                                    i32.load offset=8
                                    i32.const 8
                                    i32.sub
                                    i64.load align=4
                                    i64.store offset=20 align=4
                                    local.get 20
                                    local.get 20
                                    i32.load offset=12
                                    i64.load align=4
                                    i64.store offset=28 align=4
                                    br 6 (;@10;)
                                  end
                                  local.get 20
                                  i32.load offset=8
                                  local.set 19
                                  loop  ;; label = @16
                                    local.get 0
                                    i32.load8_u
                                    local.set 21
                                    local.get 0
                                    i32.const 1
                                    i32.add
                                    local.set 0
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 21
                                        br_table 0 (;@18;) 5 (;@13;) 5 (;@13;) 5 (;@13;) 5 (;@13;) 1 (;@17;) 5 (;@13;)
                                      end
                                      local.get 20
                                      local.get 19
                                      i32.store offset=12
                                      local.get 20
                                      local.get 19
                                      i32.const 8
                                      i32.add
                                      local.tee 19
                                      i32.store offset=8
                                    end
                                    local.get 0
                                    local.get 23
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 1
                                i32.load offset=12
                                local.set 0
                                local.get 1
                                call $fn_264
                                drop
                                local.get 29
                                i32.const 0
                                i32.ne
                                local.get 0
                                i32.const 0
                                i32.ne
                                i32.xor
                                local.set 0
                                br 13 (;@1;)
                              end
                              local.get 20
                              i32.load offset=8
                              local.set 19
                            end
                            local.get 20
                            local.get 0
                            i32.store
                            local.get 20
                            i32.const 1
                            i32.store16 offset=36
                            local.get 20
                            local.get 19
                            local.get 21
                            i32.const 2
                            i32.shl
                            i32.const 8
                            i32.add
                            i32.const 2040
                            i32.and
                            i32.add
                            i32.store offset=8
                            local.get 20
                            local.get 20
                            i32.load offset=16
                            local.get 21
                            i32.const 1
                            i32.sub
                            local.tee 23
                            local.get 21
                            i32.and
                            i32.const 1
                            i32.shl
                            i32.add
                            local.tee 26
                            i32.store offset=16
                            local.get 19
                            i32.const 8
                            i32.sub
                            local.set 0
                            local.get 1
                            i32.load offset=12
                            local.set 21
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 23
                                  br_table 6 (;@9;) 0 (;@15;) 1 (;@14;) 2 (;@13;) 8 (;@7;)
                                end
                                local.get 24
                                f32.load offset=8
                                local.set 4
                                local.get 19
                                i32.const 4
                                i32.sub
                                f32.load
                                local.tee 7
                                local.get 24
                                f32.load offset=12
                                local.tee 5
                                f32.sub
                                local.tee 3
                                local.get 19
                                f32.load offset=4
                                local.tee 2
                                local.get 5
                                f32.sub
                                local.tee 6
                                f32.mul
                                f32.const 0x0p+0 (;=0;)
                                f32.le
                                i32.eqz
                                if  ;; label = @15
                                  local.get 6
                                  local.get 19
                                  f32.load offset=12
                                  local.get 5
                                  f32.sub
                                  f32.mul
                                  f32.const 0x0p+0 (;=0;)
                                  f32.le
                                  i32.eqz
                                  br_if 7 (;@8;)
                                end
                                local.get 0
                                f32.load
                                local.get 4
                                f32.sub
                                local.get 19
                                f32.load
                                local.get 4
                                f32.sub
                                local.tee 5
                                f32.mul
                                f32.const 0x0p+0 (;=0;)
                                f32.le
                                i32.eqz
                                if  ;; label = @15
                                  local.get 5
                                  local.get 19
                                  f32.load offset=8
                                  local.get 4
                                  f32.sub
                                  f32.mul
                                  f32.const 0x0p+0 (;=0;)
                                  f32.le
                                  i32.eqz
                                  br_if 7 (;@8;)
                                end
                                i32.const 0
                                local.set 23
                                local.get 7
                                local.get 2
                                local.get 2
                                f32.add
                                f32.sub
                                local.get 19
                                f32.load offset=12
                                f32.add
                                local.get 2
                                local.get 7
                                f32.sub
                                local.tee 2
                                local.get 2
                                f32.add
                                local.get 3
                                local.get 18
                                i32.const 96
                                i32.add
                                call $fn_711
                                local.tee 26
                                i32.const 0
                                i32.le_s
                                br_if 6 (;@8;)
                                loop  ;; label = @15
                                  local.get 4
                                  local.get 0
                                  f32.load
                                  local.tee 2
                                  local.get 18
                                  i32.const 96
                                  i32.add
                                  local.get 23
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  f32.load
                                  local.tee 5
                                  local.get 19
                                  f32.load
                                  local.tee 7
                                  local.get 2
                                  f32.sub
                                  local.tee 3
                                  local.get 3
                                  f32.add
                                  local.get 5
                                  local.get 2
                                  local.get 19
                                  f32.load offset=8
                                  local.get 7
                                  local.get 7
                                  f32.add
                                  f32.sub
                                  f32.add
                                  f32.mul
                                  f32.add
                                  f32.mul
                                  f32.add
                                  f32.sub
                                  f32.abs
                                  f32.const 0x1p-12 (;=0.000244141;)
                                  f32.le
                                  if  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 5
                                            f32.const 0x0p+0 (;=0;)
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 0
                                            f32.load offset=8
                                            local.get 2
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 0
                                            f32.load offset=4
                                            local.tee 7
                                            local.get 0
                                            f32.load offset=12
                                            f32.ne
                                            br_if 0 (;@20;)
                                            local.get 0
                                            f32.load offset=20
                                            local.set 3
                                            local.get 0
                                            f32.load offset=16
                                            local.set 6
                                            br 1 (;@19;)
                                          end
                                          local.get 5
                                          f32.const 0x1p+0 (;=1;)
                                          f32.ne
                                          if  ;; label = @20
                                            local.get 0
                                            f32.load offset=20 align=1
                                            local.set 3
                                            local.get 0
                                            f32.load offset=16 align=1
                                            local.set 6
                                            local.get 0
                                            f32.load offset=12 align=1
                                            local.set 2
                                            local.get 0
                                            f32.load offset=8 align=1
                                            local.set 7
                                            br 2 (;@18;)
                                          end
                                          local.get 0
                                          f32.load offset=20
                                          local.set 3
                                          local.get 0
                                          f32.load offset=12
                                          local.set 2
                                          local.get 0
                                          f32.load offset=8
                                          local.tee 7
                                          local.get 0
                                          f32.load offset=16
                                          local.tee 6
                                          f32.ne
                                          br_if 1 (;@18;)
                                          local.get 2
                                          local.get 3
                                          f32.ne
                                          br_if 1 (;@18;)
                                          local.get 0
                                          f32.load offset=4
                                          local.set 7
                                          local.get 0
                                          f32.load
                                          local.set 2
                                        end
                                        local.get 18
                                        local.get 3
                                        local.get 7
                                        f32.sub
                                        f32.store offset=92
                                        local.get 18
                                        local.get 6
                                        local.get 2
                                        f32.sub
                                        f32.store offset=88
                                        br 1 (;@17;)
                                      end
                                      local.get 0
                                      f32.load align=1
                                      local.set 8
                                      local.get 18
                                      local.get 2
                                      local.get 0
                                      f32.load offset=4 align=1
                                      f32.sub
                                      local.tee 9
                                      local.get 5
                                      local.get 3
                                      local.get 2
                                      f32.sub
                                      local.get 9
                                      f32.sub
                                      f32.mul
                                      f32.add
                                      local.tee 2
                                      local.get 2
                                      f32.add
                                      f32.store offset=92
                                      local.get 18
                                      local.get 7
                                      local.get 8
                                      f32.sub
                                      local.tee 2
                                      local.get 5
                                      local.get 6
                                      local.get 7
                                      f32.sub
                                      local.get 2
                                      f32.sub
                                      f32.mul
                                      f32.add
                                      local.tee 2
                                      local.get 2
                                      f32.add
                                      f32.store offset=88
                                    end
                                    local.get 1
                                    call $fn_238
                                    local.get 1
                                    i32.load offset=12
                                    local.tee 27
                                    i32.eqz
                                    br_if 10 (;@6;)
                                    local.get 1
                                    i32.load offset=4
                                    local.get 27
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    i32.const 8
                                    i32.sub
                                    local.get 18
                                    i64.load offset=88
                                    i64.store align=4
                                  end
                                  local.get 23
                                  i32.const 1
                                  i32.add
                                  local.tee 23
                                  local.get 26
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                br 6 (;@8;)
                              end
                              local.get 26
                              f32.load
                              local.set 5
                              local.get 24
                              f32.load offset=8
                              local.set 8
                              local.get 19
                              i32.const 4
                              i32.sub
                              f32.load
                              local.tee 7
                              local.get 24
                              f32.load offset=12
                              local.tee 2
                              f32.sub
                              local.tee 3
                              local.get 19
                              f32.load offset=4
                              local.tee 4
                              local.get 2
                              f32.sub
                              local.tee 6
                              f32.mul
                              f32.const 0x0p+0 (;=0;)
                              f32.le
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                local.get 19
                                f32.load offset=12
                                local.get 2
                                f32.sub
                                f32.mul
                                f32.const 0x0p+0 (;=0;)
                                f32.le
                                i32.eqz
                                br_if 6 (;@8;)
                              end
                              local.get 0
                              f32.load
                              local.get 8
                              f32.sub
                              local.get 19
                              f32.load
                              local.get 8
                              f32.sub
                              local.tee 6
                              f32.mul
                              f32.const 0x0p+0 (;=0;)
                              f32.le
                              i32.eqz
                              if  ;; label = @14
                                local.get 6
                                local.get 19
                                f32.load offset=8
                                local.get 8
                                f32.sub
                                f32.mul
                                f32.const 0x0p+0 (;=0;)
                                f32.le
                                i32.eqz
                                br_if 6 (;@8;)
                              end
                              local.get 7
                              local.get 2
                              local.get 5
                              local.get 4
                              f32.mul
                              local.get 2
                              local.get 5
                              f32.mul
                              f32.sub
                              f32.add
                              local.tee 2
                              local.get 2
                              f32.add
                              f32.sub
                              local.get 19
                              f32.load offset=12
                              f32.add
                              local.get 2
                              local.get 7
                              f32.sub
                              local.tee 2
                              local.get 2
                              f32.add
                              local.get 3
                              local.get 18
                              i32.const 88
                              i32.add
                              call $fn_711
                              local.tee 26
                              i32.const 0
                              i32.le_s
                              br_if 5 (;@8;)
                              local.get 5
                              f32.const 0x1p+0 (;=1;)
                              local.get 5
                              local.get 5
                              f32.sub
                              local.tee 2
                              local.get 2
                              f32.eq
                              select
                              f32.const 0x1p+0 (;=1;)
                              local.get 5
                              f32.const 0x0p+0 (;=0;)
                              f32.gt
                              select
                              local.set 12
                              local.get 5
                              f32.const -0x1p+0 (;=-1;)
                              f32.add
                              local.tee 2
                              local.get 2
                              f32.add
                              local.set 9
                              i32.const 0
                              local.set 23
                              loop  ;; label = @14
                                local.get 8
                                local.get 0
                                f32.load
                                local.tee 2
                                local.get 18
                                i32.const 88
                                i32.add
                                local.get 23
                                i32.const 2
                                i32.shl
                                i32.add
                                f32.load
                                local.tee 7
                                local.get 5
                                local.get 19
                                f32.load
                                f32.mul
                                local.tee 3
                                local.get 2
                                f32.sub
                                local.tee 4
                                local.get 4
                                f32.add
                                local.get 7
                                local.get 2
                                local.get 19
                                f32.load offset=8
                                local.get 3
                                local.get 3
                                f32.add
                                f32.sub
                                f32.add
                                f32.mul
                                f32.add
                                f32.mul
                                f32.add
                                local.get 7
                                local.get 9
                                local.get 9
                                local.get 7
                                f32.mul
                                f32.sub
                                f32.mul
                                f32.const 0x1p+0 (;=1;)
                                f32.add
                                f32.div
                                f32.sub
                                f32.abs
                                f32.const 0x1p-12 (;=0.000244141;)
                                f32.le
                                if  ;; label = @15
                                  local.get 18
                                  local.get 0
                                  i64.load offset=16 align=4
                                  i64.store offset=112
                                  local.get 18
                                  local.get 0
                                  v128.load align=4
                                  v128.store offset=96 align=8
                                  local.get 18
                                  local.get 12
                                  f32.store offset=120
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 7
                                          f32.const 0x0p+0 (;=0;)
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 18
                                          f32.load offset=96
                                          local.tee 3
                                          local.get 18
                                          f32.load offset=104
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 18
                                          f32.load offset=100
                                          local.tee 4
                                          local.get 18
                                          f32.load offset=108
                                          f32.ne
                                          br_if 0 (;@19;)
                                          local.get 18
                                          f32.load offset=116
                                          local.set 6
                                          local.get 18
                                          f32.load offset=112
                                          local.set 2
                                          br 1 (;@18;)
                                        end
                                        local.get 7
                                        f32.const 0x1p+0 (;=1;)
                                        f32.ne
                                        if  ;; label = @19
                                          local.get 18
                                          f32.load offset=116
                                          local.set 6
                                          local.get 18
                                          f32.load offset=112
                                          local.set 2
                                          local.get 18
                                          f32.load offset=108
                                          local.set 3
                                          local.get 18
                                          f32.load offset=104
                                          local.set 4
                                          br 2 (;@17;)
                                        end
                                        local.get 18
                                        f32.load offset=116
                                        local.set 6
                                        local.get 18
                                        f32.load offset=108
                                        local.set 3
                                        local.get 18
                                        f32.load offset=104
                                        local.tee 4
                                        local.get 18
                                        f32.load offset=112
                                        local.tee 2
                                        f32.ne
                                        br_if 1 (;@17;)
                                        local.get 3
                                        local.get 6
                                        f32.ne
                                        br_if 1 (;@17;)
                                        local.get 18
                                        f32.load offset=100
                                        local.set 4
                                        local.get 18
                                        f32.load offset=96
                                        local.set 3
                                      end
                                      local.get 18
                                      local.get 6
                                      local.get 4
                                      f32.sub
                                      f32.store offset=84
                                      local.get 18
                                      local.get 2
                                      local.get 3
                                      f32.sub
                                      f32.store offset=80
                                      br 1 (;@16;)
                                    end
                                    local.get 18
                                    f32.load offset=96
                                    local.set 10
                                    local.get 18
                                    local.get 3
                                    local.get 18
                                    f32.load offset=100
                                    local.tee 13
                                    f32.sub
                                    local.get 18
                                    f32.load offset=120
                                    local.tee 3
                                    f32.mul
                                    local.tee 11
                                    local.get 7
                                    local.get 7
                                    local.get 3
                                    local.get 6
                                    local.get 13
                                    f32.sub
                                    local.tee 6
                                    f32.mul
                                    local.get 6
                                    f32.sub
                                    f32.mul
                                    local.get 6
                                    local.get 11
                                    f32.sub
                                    local.get 11
                                    f32.sub
                                    f32.add
                                    f32.mul
                                    f32.add
                                    f32.store offset=84
                                    local.get 18
                                    local.get 3
                                    local.get 4
                                    local.get 10
                                    f32.sub
                                    f32.mul
                                    local.tee 4
                                    local.get 7
                                    local.get 7
                                    local.get 3
                                    local.get 2
                                    local.get 10
                                    f32.sub
                                    local.tee 2
                                    f32.mul
                                    local.get 2
                                    f32.sub
                                    f32.mul
                                    local.get 2
                                    local.get 4
                                    f32.sub
                                    local.get 4
                                    f32.sub
                                    f32.add
                                    f32.mul
                                    f32.add
                                    f32.store offset=80
                                  end
                                  local.get 1
                                  call $fn_238
                                  local.get 1
                                  i32.load offset=12
                                  local.tee 27
                                  i32.eqz
                                  br_if 9 (;@6;)
                                  local.get 1
                                  i32.load offset=4
                                  local.get 27
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  i32.const 8
                                  i32.sub
                                  local.get 18
                                  i64.load offset=80
                                  i64.store align=4
                                end
                                local.get 23
                                i32.const 1
                                i32.add
                                local.tee 23
                                local.get 26
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              br 5 (;@8;)
                            end
                            local.get 24
                            f32.load offset=8
                            local.set 2
                            block  ;; label = @13
                              local.get 19
                              i32.const 4
                              i32.sub
                              f32.load
                              local.get 24
                              f32.load offset=12
                              local.tee 7
                              f32.sub
                              local.get 19
                              f32.load offset=4
                              local.get 7
                              f32.sub
                              local.tee 5
                              f32.mul
                              f32.const 0x0p+0 (;=0;)
                              f32.le
                              br_if 0 (;@13;)
                              local.get 5
                              local.get 19
                              f32.load offset=12
                              local.get 7
                              f32.sub
                              local.tee 5
                              f32.mul
                              f32.const 0x0p+0 (;=0;)
                              f32.le
                              br_if 0 (;@13;)
                              local.get 5
                              local.get 19
                              f32.load offset=20
                              local.get 7
                              f32.sub
                              f32.mul
                              f32.const 0x0p+0 (;=0;)
                              f32.le
                              i32.eqz
                              br_if 5 (;@8;)
                            end
                            block  ;; label = @13
                              local.get 0
                              f32.load
                              local.get 2
                              f32.sub
                              local.get 19
                              f32.load
                              local.get 2
                              f32.sub
                              local.tee 5
                              f32.mul
                              f32.const 0x0p+0 (;=0;)
                              f32.le
                              br_if 0 (;@13;)
                              local.get 5
                              local.get 19
                              f32.load offset=8
                              local.get 2
                              f32.sub
                              local.tee 5
                              f32.mul
                              f32.const 0x0p+0 (;=0;)
                              f32.le
                              br_if 0 (;@13;)
                              local.get 5
                              local.get 19
                              f32.load offset=16
                              local.get 2
                              f32.sub
                              f32.mul
                              f32.const 0x0p+0 (;=0;)
                              f32.le
                              i32.eqz
                              br_if 5 (;@8;)
                            end
                            local.get 0
                            local.get 18
                            i32.const 96
                            i32.add
                            local.tee 0
                            call $fn_2221
                            local.tee 19
                            i32.const 0
                            i32.lt_s
                            br_if 4 (;@8;)
                            block  ;; label = @13
                              local.get 0
                              local.get 7
                              local.get 18
                              i32.const 80
                              i32.add
                              call $via_path_contains_2763
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 2
                              local.get 18
                              f32.load offset=96
                              local.tee 5
                              local.get 18
                              f32.load offset=80
                              local.tee 3
                              local.get 18
                              f32.load offset=104
                              local.tee 4
                              local.get 5
                              f32.sub
                              f32.const 0x1.8p+1 (;=3;)
                              f32.mul
                              local.get 3
                              local.get 5
                              local.get 18
                              f32.load offset=112
                              local.tee 6
                              local.get 4
                              f32.sub
                              local.get 4
                              f32.sub
                              f32.add
                              f32.const 0x1.8p+1 (;=3;)
                              f32.mul
                              local.get 3
                              local.get 18
                              f32.load offset=120
                              local.get 4
                              local.get 6
                              f32.sub
                              f32.const 0x1.8p+1 (;=3;)
                              f32.mul
                              f32.add
                              local.get 5
                              f32.sub
                              f32.mul
                              f32.add
                              f32.mul
                              f32.add
                              f32.mul
                              f32.add
                              f32.sub
                              f32.abs
                              f32.const 0x1p-12 (;=0.000244141;)
                              f32.le
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 3
                              i32.const 0
                              local.get 18
                              i32.const 88
                              i32.add
                              call $fn_1290
                              local.get 1
                              call $fn_238
                              local.get 1
                              i32.load offset=12
                              local.tee 0
                              i32.eqz
                              br_if 7 (;@6;)
                              local.get 1
                              i32.load offset=4
                              local.get 0
                              i32.const 3
                              i32.shl
                              i32.add
                              i32.const 8
                              i32.sub
                              local.get 18
                              i64.load offset=88
                              i64.store align=4
                            end
                            local.get 19
                            i32.eqz
                            br_if 4 (;@8;)
                            block  ;; label = @13
                              local.get 25
                              local.get 7
                              local.get 18
                              i32.const 80
                              i32.add
                              call $via_path_contains_2763
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 2
                              local.get 18
                              f32.load offset=120
                              local.tee 5
                              local.get 18
                              f32.load offset=80
                              local.tee 3
                              local.get 18
                              f32.load offset=128
                              local.tee 4
                              local.get 5
                              f32.sub
                              f32.const 0x1.8p+1 (;=3;)
                              f32.mul
                              local.get 3
                              local.get 5
                              local.get 18
                              f32.load offset=136
                              local.tee 6
                              local.get 4
                              f32.sub
                              local.get 4
                              f32.sub
                              f32.add
                              f32.const 0x1.8p+1 (;=3;)
                              f32.mul
                              local.get 3
                              local.get 18
                              f32.load offset=144
                              local.get 4
                              local.get 6
                              f32.sub
                              f32.const 0x1.8p+1 (;=3;)
                              f32.mul
                              f32.add
                              local.get 5
                              f32.sub
                              f32.mul
                              f32.add
                              f32.mul
                              f32.add
                              f32.mul
                              f32.add
                              f32.sub
                              f32.abs
                              f32.const 0x1p-12 (;=0.000244141;)
                              f32.le
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 25
                              local.get 3
                              i32.const 0
                              local.get 18
                              i32.const 88
                              i32.add
                              call $fn_1290
                              local.get 1
                              call $fn_238
                              local.get 1
                              i32.load offset=12
                              local.tee 0
                              i32.eqz
                              br_if 7 (;@6;)
                              local.get 1
                              i32.load offset=4
                              local.get 0
                              i32.const 3
                              i32.shl
                              i32.add
                              i32.const 8
                              i32.sub
                              local.get 18
                              i64.load offset=88
                              i64.store align=4
                            end
                            local.get 19
                            i32.const 1
                            i32.add
                            local.tee 0
                            i32.const 2
                            i32.eq
                            br_if 4 (;@8;)
                            block  ;; label = @13
                              local.get 22
                              local.get 7
                              local.get 18
                              i32.const 80
                              i32.add
                              call $via_path_contains_2763
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 2
                              local.get 18
                              f32.load offset=144
                              local.tee 2
                              local.get 18
                              f32.load offset=80
                              local.tee 7
                              local.get 18
                              f32.load offset=152
                              local.tee 5
                              local.get 2
                              f32.sub
                              f32.const 0x1.8p+1 (;=3;)
                              f32.mul
                              local.get 7
                              local.get 2
                              local.get 18
                              f32.load offset=160
                              local.tee 3
                              local.get 5
                              f32.sub
                              local.get 5
                              f32.sub
                              f32.add
                              f32.const 0x1.8p+1 (;=3;)
                              f32.mul
                              local.get 7
                              local.get 18
                              f32.load offset=168
                              local.get 5
                              local.get 3
                              f32.sub
                              f32.const 0x1.8p+1 (;=3;)
                              f32.mul
                              f32.add
                              local.get 2
                              f32.sub
                              f32.mul
                              f32.add
                              f32.mul
                              f32.add
                              f32.mul
                              f32.add
                              f32.sub
                              f32.abs
                              f32.const 0x1p-12 (;=0.000244141;)
                              f32.le
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 22
                              local.get 7
                              i32.const 0
                              local.get 18
                              i32.const 88
                              i32.add
                              call $fn_1290
                              local.get 1
                              call $fn_238
                              local.get 1
                              i32.load offset=12
                              local.tee 19
                              i32.eqz
                              br_if 7 (;@6;)
                              local.get 1
                              i32.load offset=4
                              local.get 19
                              i32.const 3
                              i32.shl
                              i32.add
                              i32.const 8
                              i32.sub
                              local.get 18
                              i64.load offset=88
                              i64.store align=4
                            end
                            local.get 0
                            i32.const 3
                            i32.ne
                            br_if 6 (;@6;)
                            br 4 (;@8;)
                          end
                          local.get 20
                          local.get 0
                          i32.store
                          local.get 20
                          local.get 20
                          i32.load offset=8
                          i32.const 8
                          i32.sub
                          i64.load align=4
                          i64.store offset=20 align=4
                          local.get 20
                          local.get 20
                          i32.load offset=12
                          i64.load align=4
                          i64.store offset=28 align=4
                          br 1 (;@10;)
                        end
                        local.get 20
                        local.get 0
                        i32.store
                        local.get 20
                        local.get 20
                        i32.load offset=8
                        local.tee 0
                        i32.const 8
                        i32.sub
                        i64.load align=4
                        i64.store offset=20 align=4
                        local.get 20
                        local.get 20
                        i32.load offset=12
                        i64.load align=4
                        i64.store offset=28 align=4
                        local.get 20
                        local.get 0
                        i32.const 8
                        i32.add
                        i32.store offset=8
                        local.get 20
                        local.get 0
                        i32.store offset=12
                      end
                      local.get 20
                      i32.const 256
                      i32.store16 offset=36
                      local.get 1
                      i32.load offset=12
                      local.set 21
                      local.get 28
                      local.set 0
                    end
                    local.get 0
                    f32.load offset=4
                    local.tee 2
                    local.get 24
                    f32.load offset=12
                    local.tee 7
                    f32.sub
                    local.get 0
                    f32.load offset=12
                    local.tee 4
                    local.get 7
                    f32.sub
                    f32.mul
                    f32.const 0x0p+0 (;=0;)
                    f32.le
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    f32.load
                    local.tee 5
                    local.get 24
                    f32.load offset=8
                    local.tee 3
                    f32.sub
                    local.get 0
                    f32.load offset=8
                    local.tee 6
                    local.get 3
                    f32.sub
                    f32.mul
                    f32.const 0x0p+0 (;=0;)
                    f32.le
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 2
                    f32.sub
                    local.tee 4
                    local.get 3
                    local.get 5
                    f32.sub
                    f32.mul
                    local.get 7
                    local.get 2
                    f32.sub
                    local.get 6
                    local.get 5
                    f32.sub
                    local.tee 2
                    f32.mul
                    f32.sub
                    f32.abs
                    f32.const 0x1p-12 (;=0.000244141;)
                    f32.le
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    call $fn_238
                    local.get 1
                    i32.load offset=12
                    local.tee 0
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 1
                    i32.load offset=4
                    local.get 0
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 0
                    i32.const 4
                    i32.sub
                    local.get 4
                    f32.store
                    local.get 0
                    i32.const 8
                    i32.sub
                    local.get 2
                    f32.store
                  end
                  local.get 1
                  i32.load offset=12
                  local.tee 0
                  local.get 21
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 1
                  i32.load offset=4
                  local.tee 19
                  local.get 0
                  i32.const 1
                  i32.sub
                  local.tee 21
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 0
                  f32.load
                  local.tee 2
                  local.get 2
                  f32.mul
                  local.get 0
                  f32.load offset=4
                  local.tee 7
                  local.get 7
                  f32.mul
                  f32.add
                  f32.abs
                  f32.const 0x1p-12 (;=0.000244141;)
                  f32.le
                  if  ;; label = @8
                    local.get 1
                    local.get 21
                    call $via_path_contains_2735
                  else
                    i32.const 0
                    local.set 0
                    local.get 21
                    i32.eqz
                    br_if 1 (;@7;)
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 7
                        local.get 19
                        local.get 0
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 23
                        f32.load
                        local.tee 5
                        f32.mul
                        local.get 2
                        local.get 23
                        f32.load offset=4
                        local.tee 3
                        f32.mul
                        f32.sub
                        f32.abs
                        f32.const 0x1p-12 (;=0.000244141;)
                        f32.le
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        local.get 5
                        f32.mul
                        f32.const 0x0p+0 (;=0;)
                        f32.gt
                        br_if 0 (;@10;)
                        local.get 7
                        local.get 3
                        f32.mul
                        f32.const 0x0p+0 (;=0;)
                        f32.gt
                        br_if 0 (;@10;)
                        local.get 1
                        local.get 21
                        call $via_path_contains_2735
                        local.get 1
                        local.get 0
                        call $via_path_contains_1066
                        br 3 (;@7;)
                      end
                      local.get 21
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 0
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  br 0 (;@7;)
                end
                unreachable
              end
              unreachable
            end
            local.get 0
            local.get 18
            i32.const 96
            i32.add
            local.tee 0
            call $fn_2319
            local.get 0
            i32.const 5
            local.get 3
            local.get 2
            local.get 18
            i32.const 44
            i32.add
            local.tee 0
            call $via_path_contains_3602
            local.set 23
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 31
            i32.const 3
            local.get 3
            local.get 2
            local.get 0
            call $via_path_contains_3602
            local.get 23
            i32.add
            local.get 25
            i32.add
            local.set 25
            br 2 (;@2;)
          end
          local.get 5
          local.get 8
          f32.eq
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          f32.sub
          local.get 6
          local.get 4
          f32.sub
          f32.mul
          local.get 7
          local.get 4
          f32.sub
          local.get 3
          local.get 2
          f32.sub
          f32.mul
          f32.sub
          local.tee 2
          f32.const 0x0p+0 (;=0;)
          f32.eq
          if  ;; label = @4
            local.get 6
            local.get 7
            f32.eq
            local.get 3
            local.get 5
            f32.eq
            i32.and
            br_if 1 (;@3;)
            local.get 18
            local.get 18
            i32.load offset=44
            i32.const 1
            i32.add
            i32.store offset=44
            br 2 (;@2;)
          end
          i32.const 0
          i32.const -1
          i32.const 1
          local.get 1
          select
          local.get 1
          local.get 1
          i32.eqz
          local.get 2
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.and
          local.get 2
          f32.const 0x0p+0 (;=0;)
          f32.lt
          select
          select
          local.get 25
          i32.add
          local.set 25
          br 1 (;@2;)
        end
        local.get 23
        local.get 25
        i32.add
        local.set 25
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 18
    i32.const 176
    i32.add
    global.set 0
    local.get 24
    i32.const 80
    i32.add
    global.set 0
    local.get 0)
  ;; Function 3519
  ;; Public source: FT_Stream_ReadAt | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_3519 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const 85
    local.set 4
    local.get 1
    local.get 0
    i32.load offset=4
    local.tee 5
    i32.lt_u
    if (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 4
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          local.get 4
          call_indirect (type 8)
          local.set 4
          br 1 (;@2;)
        end
        local.get 5
        local.get 1
        i32.sub
        local.tee 4
        local.get 3
        local.get 3
        local.get 4
        i32.gt_u
        select
        local.set 4
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.load
        local.get 1
        i32.add
        local.get 4
        memory.copy
      end
      local.get 0
      local.get 1
      local.get 4
      i32.add
      i32.store offset=8
      i32.const 85
      i32.const 0
      local.get 3
      local.get 4
      i32.gt_u
      select
    else
      i32.const 85
    end)
  ;; Function 3520
  ;; Public source: raccess_guess_linux_netatalk | third_party/externals/freetype/src/base/ftbase.c | match: exact
  ;; Initial table slot: 1476
  (func $fn_3520 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 6
    local.get 2
    i32.const 106880
    call $fn_1234
    local.tee 5
    i32.eqz
    if  ;; label = @1
      i32.const 64
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      i32.const 40
      local.get 1
      i32.load offset=4
      call_indirect (type 3)
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i32.const 64
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=1
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=1
      local.get 0
      i64.const 0
      i64.store offset=32 align=1
      local.get 0
      local.get 1
      i32.store offset=28
      local.get 0
      local.get 5
      call $fn_2098
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 0
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 333319
      local.get 4
      call $fn_1551
      local.set 2
      local.get 0
      i32.load offset=28
      local.set 1
      local.get 0
      i32.load offset=24
      local.tee 4
      if  ;; label = @2
        local.get 0
        local.get 4
        call_indirect (type 0)
      end
      local.get 1
      local.get 0
      local.get 1
      i32.load offset=8
      call_indirect (type 2)
      local.get 2
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      i32.store
      i32.const 0
      return
    end
    local.get 6
    local.get 5
    local.get 6
    i32.load offset=8
    call_indirect (type 2)
    local.get 2)
  ;; Function 3521
  ;; Public source: raccess_guess_linux_double | third_party/externals/freetype/src/base/ftbase.c | match: exact
  ;; Initial table slot: 1475
  (func $fn_3521 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 6
    local.get 2
    i32.const 113993
    call $fn_1234
    local.tee 5
    i32.eqz
    if  ;; label = @1
      i32.const 64
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      i32.const 40
      local.get 1
      i32.load offset=4
      call_indirect (type 3)
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i32.const 64
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=1
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=1
      local.get 0
      i64.const 0
      i64.store offset=32 align=1
      local.get 0
      local.get 1
      i32.store offset=28
      local.get 0
      local.get 5
      call $fn_2098
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 0
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 333319
      local.get 4
      call $fn_1551
      local.set 2
      local.get 0
      i32.load offset=28
      local.set 1
      local.get 0
      i32.load offset=24
      local.tee 4
      if  ;; label = @2
        local.get 0
        local.get 4
        call_indirect (type 0)
      end
      local.get 1
      local.get 0
      local.get 1
      i32.load offset=8
      call_indirect (type 2)
      local.get 2
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      i32.store
      i32.const 0
      return
    end
    local.get 6
    local.get 5
    local.get 6
    i32.load offset=8
    call_indirect (type 2)
    local.get 2)
  ;; Function 3522
  ;; Public source: raccess_guess_darwin_ufs_export | third_party/externals/freetype/src/base/ftbase.c | match: exact
  ;; Initial table slot: 1470
  (func $fn_3522 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 6
    local.get 2
    i32.const 70223
    call $fn_1234
    local.tee 5
    i32.eqz
    if  ;; label = @1
      i32.const 64
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      i32.const 40
      local.get 1
      i32.load offset=4
      call_indirect (type 3)
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i32.const 64
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=1
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=1
      local.get 0
      i64.const 0
      i64.store offset=32 align=1
      local.get 0
      local.get 1
      i32.store offset=28
      local.get 0
      local.get 5
      call $fn_2098
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 0
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 333319
      local.get 4
      call $fn_1551
      local.set 2
      local.get 0
      i32.load offset=28
      local.set 1
      local.get 0
      i32.load offset=24
      local.tee 4
      if  ;; label = @2
        local.get 0
        local.get 4
        call_indirect (type 0)
      end
      local.get 1
      local.get 0
      local.get 1
      i32.load offset=8
      call_indirect (type 2)
      local.get 2
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      i32.store
      i32.const 0
      return
    end
    local.get 6
    local.get 5
    local.get 6
    i32.load offset=8
    call_indirect (type 2)
    local.get 2)
  ;; Function 3523
  ;; Public source: FT_Get_Paint | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_3523 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=8
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=580
      i32.load offset=160
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i64.load align=4
      i64.store offset=8
      local.get 0
      local.get 3
      i32.const 8
      i32.add
      local.get 2
      local.get 5
      call_indirect (type 5)
      local.set 4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 3524
  ;; Public source: FT_New_Library | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_3524 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 6
    local.set 1
    local.get 0
    if (result i32)  ;; label = @1
      i32.const 927892
      i32.const 208
      i32.const 927896
      i32.load
      call_indirect (type 3)
      local.tee 1
      i32.eqz
      if  ;; label = @2
        i32.const 64
        return
      end
      local.get 1
      i32.const 16
      i32.add
      i32.const 0
      i32.const 192
      memory.fill
      local.get 1
      i32.const 0
      i32.store offset=12
      local.get 1
      i64.const 64424509442
      i64.store offset=4 align=4
      local.get 1
      i32.const 927892
      i32.store
      local.get 0
      local.get 1
      i32.store
      i32.const 0
    else
      i32.const 6
    end)
  ;; Function 3525
  ;; Public source: SkPath::isRRect(SkRRect*) const | src/core/SkPath.cpp | match: exact
  ;; Direct callers in the API: pencil_path_is_rrect
  (func $fn_3525 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i32.const 4
    i32.add
    local.get 0
    i32.load
    call $fn_5807
    local.get 2
    i32.load8_u offset=60
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      v128.load offset=4 align=4
      v128.store align=4
      local.get 1
      local.get 2
      i32.load offset=52
      i32.store offset=48
      local.get 1
      local.get 2
      v128.load offset=36 align=4
      v128.store offset=32 align=4
      local.get 1
      local.get 2
      v128.load offset=20 align=4
      v128.store offset=16 align=4
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0
    local.get 0
    i32.const 1
    i32.and)
  ;; Function 3526
  ;; Public source: FT_Set_Char_Size | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_3526 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store offset=12
    local.get 5
    local.get 3
    local.get 4
    local.get 3
    select
    local.tee 6
    i32.const 72
    local.get 6
    select
    i32.store offset=24
    local.get 5
    local.get 4
    local.get 3
    local.get 4
    select
    local.get 4
    local.get 3
    select
    i32.const 72
    local.get 6
    select
    i32.store offset=28
    local.get 5
    i32.const 64
    local.get 1
    local.get 2
    local.get 1
    select
    local.tee 3
    local.get 3
    i32.const 64
    i32.le_s
    select
    i32.store offset=16
    local.get 5
    i32.const 64
    local.get 2
    local.get 1
    local.get 2
    select
    local.get 2
    local.get 1
    select
    local.tee 1
    local.get 1
    i32.const 64
    i32.le_s
    select
    i32.store offset=20
    local.get 5
    i32.const 12
    i32.add
    local.set 1
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 35
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=88
      local.tee 4
      i32.eqz
      if  ;; label = @2
        i32.const 36
        local.set 2
        br 1 (;@1;)
      end
      i32.const 6
      local.set 2
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      i32.load
      i32.const 4
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=40
      i32.const 0
      i32.store offset=12
      local.get 0
      i32.load offset=96
      i32.load offset=12
      i32.load offset=88
      local.tee 2
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 2
        call_indirect (type 3)
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      i32.const 3
      i32.and
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        i32.const 12
        i32.add
        call $fn_5713
        local.tee 2
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.load offset=12
        call $fn_5712
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      call $fn_3527
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 3527
  ;; Public source: FT_Request_Metrics | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_3527 (type 3) (param i32 i32) (result i32)
    (local i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=88
    local.set 5
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=8
              i32.const 1
              i32.and
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.load
                                local.tee 12
                                br_table 0 (;@14;) 4 (;@10;) 1 (;@13;) 2 (;@12;) 3 (;@11;) 6 (;@8;)
                              end
                              local.get 0
                              i32.load16_u offset=68
                              local.tee 8
                              local.set 10
                              br 5 (;@8;)
                            end
                            local.get 0
                            i32.load offset=60
                            local.get 0
                            i32.load offset=52
                            i32.sub
                            local.set 8
                            local.get 0
                            i32.load offset=64
                            local.get 0
                            i32.load offset=56
                            i32.sub
                            br 3 (;@9;)
                          end
                          local.get 0
                          i32.load16_s offset=76
                          local.set 8
                          local.get 0
                          i32.load16_s offset=70
                          local.get 0
                          i32.load16_s offset=72
                          i32.sub
                          br 2 (;@9;)
                        end
                        local.get 5
                        local.get 1
                        i32.load offset=4
                        local.tee 6
                        i32.store offset=16
                        local.get 5
                        local.get 1
                        i32.load offset=8
                        local.tee 1
                        i32.store offset=20
                        local.get 6
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 1
                        br_if 6 (;@4;)
                        br 5 (;@5;)
                      end
                      local.get 0
                      i32.load16_s offset=70
                      local.get 0
                      i32.load16_s offset=72
                      i32.sub
                      local.tee 8
                    end
                    local.tee 7
                    i32.const 31
                    i32.shr_s
                    local.tee 6
                    local.get 7
                    i32.xor
                    local.get 6
                    i32.sub
                    local.set 10
                    local.get 8
                    local.get 8
                    i32.const 31
                    i32.shr_s
                    local.tee 6
                    i32.xor
                    local.get 6
                    i32.sub
                    local.set 8
                  end
                  local.get 1
                  i32.load offset=4
                  local.tee 6
                  local.set 7
                  local.get 1
                  i32.load offset=12
                  local.tee 9
                  if  ;; label = @8
                    local.get 6
                    local.get 9
                    i32.mul
                    i32.const 36
                    i32.add
                    i32.const 72
                    i32.div_s
                    local.set 7
                  end
                  local.get 1
                  i32.load offset=8
                  local.tee 11
                  local.set 9
                  local.get 1
                  i32.load offset=16
                  local.tee 1
                  if  ;; label = @8
                    local.get 1
                    local.get 11
                    i32.mul
                    i32.const 36
                    i32.add
                    i32.const 72
                    i32.div_s
                    local.set 9
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 11
                      i32.const 1
                      local.get 6
                      select
                      if  ;; label = @10
                        local.get 10
                        i32.eqz
                        if  ;; label = @11
                          i32.const 133
                          return
                        end
                        local.get 5
                        i32.const 0
                        local.get 10
                        i64.extend_i32_u
                        local.tee 2
                        i64.const 1
                        i64.shr_u
                        local.tee 3
                        i64.const 0
                        local.get 9
                        i64.extend_i32_s
                        local.tee 4
                        i64.sub
                        local.get 4
                        local.get 9
                        i32.const 0
                        i32.lt_s
                        local.tee 1
                        select
                        local.tee 4
                        i64.const 16
                        i64.shl
                        i64.add
                        local.get 2
                        i64.div_u
                        i32.wrap_i64
                        local.tee 13
                        i32.sub
                        local.get 13
                        local.get 1
                        select
                        i32.store offset=20
                        local.get 6
                        i32.eqz
                        br_if 1 (;@9;)
                      end
                      local.get 8
                      i32.eqz
                      if  ;; label = @10
                        i32.const 133
                        return
                      end
                      local.get 5
                      i32.const 0
                      i64.const 0
                      local.get 7
                      i64.extend_i32_s
                      local.tee 2
                      i64.sub
                      local.get 2
                      local.get 7
                      i32.const 0
                      i32.lt_s
                      local.tee 1
                      select
                      i64.const 16
                      i64.shl
                      local.get 8
                      i64.extend_i32_u
                      local.tee 2
                      i64.const 1
                      i64.shr_u
                      i64.add
                      local.get 2
                      i64.div_u
                      i32.wrap_i64
                      local.tee 6
                      i32.sub
                      local.get 6
                      local.get 1
                      select
                      local.tee 6
                      i32.store offset=16
                      br 1 (;@8;)
                    end
                    local.get 5
                    local.get 5
                    i32.load offset=20
                    local.tee 6
                    i32.store offset=16
                    i32.const 0
                    local.get 4
                    local.get 8
                    i64.extend_i32_u
                    i64.mul
                    local.get 3
                    i64.add
                    local.get 2
                    i64.div_u
                    i32.wrap_i64
                    local.tee 7
                    i32.sub
                    local.get 7
                    local.get 1
                    select
                    local.set 7
                  end
                  local.get 11
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 6
                    i32.store offset=20
                    i32.const 0
                    local.get 8
                    if (result i32)  ;; label = @9
                      local.get 10
                      i64.extend_i32_u
                      i64.const 0
                      local.get 7
                      i64.extend_i32_s
                      local.tee 2
                      i64.sub
                      local.get 2
                      local.get 7
                      i32.const 0
                      i32.lt_s
                      select
                      i64.mul
                      local.get 8
                      i64.extend_i32_u
                      local.tee 2
                      i64.const 1
                      i64.shr_u
                      i64.add
                      local.get 2
                      i64.div_u
                      i32.wrap_i64
                    else
                      i32.const 2147483647
                    end
                    local.tee 1
                    i32.sub
                    local.get 1
                    local.get 7
                    i32.const 0
                    i32.lt_s
                    select
                    local.set 9
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 12
                      br_table 6 (;@3;) 0 (;@9;) 0 (;@9;) 1 (;@8;) 0 (;@9;)
                    end
                    local.get 5
                    i32.load offset=20
                    local.set 1
                    br 4 (;@4;)
                  end
                  local.get 5
                  i32.load offset=20
                  local.tee 1
                  local.get 6
                  i32.gt_s
                  br_if 2 (;@5;)
                end
                local.get 5
                local.get 1
                i32.store offset=16
                local.get 1
                local.set 6
                br 2 (;@4;)
              end
              local.get 5
              i32.const 12
              i32.add
              local.tee 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
              local.get 0
              i32.const 0
              i32.store offset=24
              local.get 0
              i64.const 0
              i64.store offset=16 align=4
              local.get 5
              i32.const 65536
              i32.store offset=16
              i32.const 20
              local.set 1
              i32.const 65536
              br 3 (;@2;)
            end
            local.get 5
            local.get 6
            i32.store offset=20
            local.get 6
            local.set 1
          end
          local.get 0
          i64.load16_u offset=68
          local.tee 2
          local.get 1
          i64.extend_i32_s
          i64.mul
          local.tee 3
          local.get 3
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          local.set 9
          local.get 6
          i64.extend_i32_s
          local.get 2
          i64.mul
          local.tee 2
          local.get 2
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          local.set 7
        end
        i32.const 23
        local.set 1
        local.get 7
        i32.const 32
        i32.add
        i32.const 6
        i32.shr_s
        local.tee 7
        i32.const 65535
        i32.gt_s
        br_if 1 (;@1;)
        local.get 9
        i32.const 32
        i32.add
        i32.const 6
        i32.shr_s
        local.tee 8
        i32.const 65535
        i32.gt_s
        br_if 1 (;@1;)
        local.get 5
        local.get 8
        i32.store16 offset=14
        local.get 5
        local.get 7
        i32.store16 offset=12
        local.get 5
        local.get 5
        i64.load32_s offset=20
        local.tee 2
        local.get 0
        i64.load16_s offset=70
        i64.mul
        local.tee 3
        local.get 3
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.const 63
        i32.add
        i32.const -64
        i32.and
        i32.store offset=24
        local.get 5
        local.get 2
        local.get 0
        i64.load16_s offset=72
        i64.mul
        local.tee 3
        local.get 3
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.const -64
        i32.and
        i32.store offset=28
        local.get 5
        local.get 2
        local.get 0
        i64.load16_s offset=74
        i64.mul
        local.tee 2
        local.get 2
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.const 32
        i32.add
        i32.const -64
        i32.and
        i32.store offset=32
        i32.const 36
        local.set 1
        local.get 0
        i64.load16_s offset=76
        local.get 6
        i64.extend_i32_s
        i64.mul
        local.tee 2
        local.get 2
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.const 32
        i32.add
        i32.const -64
        i32.and
      end
      local.set 0
      local.get 1
      local.get 5
      i32.add
      local.get 0
      i32.store
      i32.const 0
      local.set 1
    end
    local.get 1)
  ;; Function 3528
  ;; Public source: IsMacResource | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_3528 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 9
    global.set 0
    local.get 0
    i32.load
    local.set 16
    global.get 0
    i32.const 48
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 5
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 0
            i32.const 0
            local.get 5
            call_indirect (type 8)
            i32.eqz
            br_if 1 (;@3;)
            i32.const 85
            local.set 5
            br 3 (;@1;)
          end
          local.get 2
          local.get 1
          i32.load offset=4
          local.tee 6
          i32.le_u
          br_if 1 (;@2;)
          i32.const 85
          local.set 5
          br 2 (;@1;)
        end
        local.get 1
        i32.load offset=4
        local.set 6
      end
      local.get 1
      local.get 2
      i32.store offset=8
      local.get 7
      i32.const 0
      i32.store offset=44
      i32.const 85
      local.set 5
      local.get 2
      local.get 6
      i32.ge_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 10
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 7
          i32.const 16
          i32.add
          i32.const 16
          local.get 10
          call_indirect (type 8)
          local.set 6
          br 1 (;@2;)
        end
        i32.const 16
        local.get 6
        local.get 2
        i32.sub
        local.tee 6
        local.get 6
        i32.const 16
        i32.ge_u
        select
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.const 16
        i32.add
        local.get 1
        i32.load
        local.get 2
        i32.add
        local.get 6
        memory.copy
      end
      local.get 1
      local.get 2
      local.get 6
      i32.add
      i32.store offset=8
      local.get 6
      i32.const 16
      i32.lt_u
      br_if 0 (;@1;)
      local.get 7
      i32.load8_s offset=16
      local.tee 6
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 7
      i32.load8_s offset=20
      local.tee 10
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 7
      i32.load8_s offset=24
      local.tee 11
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 7
      i32.load8_s offset=28
      local.tee 8
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 9
      local.get 7
      i32.load8_u offset=19
      local.get 7
      i32.load8_u offset=17
      i32.const 16
      i32.shl
      local.get 6
      i32.const 24
      i32.shl
      i32.or
      local.get 7
      i32.load8_u offset=18
      i32.const 8
      i32.shl
      i32.or
      i32.or
      local.tee 6
      i32.store offset=16
      local.get 7
      i32.load8_u offset=23
      local.get 7
      i32.load8_u offset=21
      i32.const 16
      i32.shl
      local.get 10
      i32.const 24
      i32.shl
      i32.or
      local.get 7
      i32.load8_u offset=22
      i32.const 8
      i32.shl
      i32.or
      i32.or
      local.tee 10
      i32.eqz
      if  ;; label = @2
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 7
      i32.load8_u offset=31
      local.tee 12
      local.get 7
      i32.load8_u offset=29
      i32.const 16
      i32.shl
      local.get 8
      i32.const 24
      i32.shl
      i32.or
      local.get 7
      i32.load8_u offset=30
      i32.const 8
      i32.shl
      i32.or
      i32.or
      local.set 8
      local.get 7
      i32.load8_u offset=27
      local.get 7
      i32.load8_u offset=25
      i32.const 16
      i32.shl
      local.get 11
      i32.const 24
      i32.shl
      i32.or
      local.get 7
      i32.load8_u offset=26
      i32.const 8
      i32.shl
      i32.or
      i32.or
      local.set 11
      block  ;; label = @2
        local.get 6
        local.get 10
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.get 10
          local.get 11
          i32.sub
          i32.le_s
          br_if 1 (;@2;)
          i32.const 2
          local.set 5
          br 2 (;@1;)
        end
        local.get 10
        local.get 6
        local.get 8
        i32.sub
        i32.le_s
        br_if 0 (;@2;)
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 6
      local.get 11
      i32.const 2147483647
      i32.xor
      i32.gt_u
      if  ;; label = @2
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 10
      local.get 8
      i32.const 2147483647
      i32.xor
      i32.gt_u
      if  ;; label = @2
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 2
      local.get 6
      local.get 11
      i32.add
      i32.const 2147483647
      i32.xor
      i32.gt_s
      if  ;; label = @2
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 2
      local.get 8
      local.get 10
      i32.add
      i32.const 2147483647
      i32.xor
      i32.gt_s
      if  ;; label = @2
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.tee 13
      local.get 11
      local.get 2
      local.get 6
      i32.add
      local.tee 6
      i32.add
      i32.lt_u
      if  ;; label = @2
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 13
      local.get 8
      local.get 2
      local.get 10
      i32.add
      local.tee 2
      i32.add
      i32.lt_u
      if  ;; label = @2
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 9
      local.get 6
      i32.store offset=16
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 6
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.const 0
          i32.const 0
          local.get 6
          call_indirect (type 8)
          br_if 2 (;@1;)
          local.get 7
          i32.load8_u offset=31
          local.set 12
          br 1 (;@2;)
        end
        local.get 2
        local.get 1
        i32.load offset=4
        i32.gt_u
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.store offset=8
      local.get 7
      local.get 12
      i32.const 1
      i32.add
      i32.store8 offset=15
      local.get 1
      local.get 7
      i32.const 16
      call $fn_760
      local.tee 5
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        v128.load
        local.tee 19
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        i8x16.ne
        v128.any_true
        i32.eqz
        br_if 0 (;@2;)
        local.get 19
        local.get 7
        v128.load offset=16
        i8x16.ne
        i8x16.bitmask
        i32.eqz
        br_if 0 (;@2;)
        i32.const 2
        local.set 5
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      i32.const 8
      i32.add
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 6
          if  ;; label = @4
            local.get 1
            local.get 5
            i32.const 0
            i32.const 0
            local.get 6
            call_indirect (type 8)
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 5
          local.get 1
          i32.load offset=4
          i32.gt_u
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 5
        i32.store offset=8
      end
      local.get 1
      local.get 7
      i32.const 44
      i32.add
      call $fn_332
      local.get 7
      i32.load offset=44
      local.tee 5
      br_if 0 (;@1;)
      i32.const 2
      local.set 5
      i32.extend16_s
      local.tee 6
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 6
      i32.add
      local.set 2
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 6
        if  ;; label = @3
          i32.const 85
          local.set 5
          local.get 1
          local.get 2
          i32.const 0
          i32.const 0
          local.get 6
          call_indirect (type 8)
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        i32.const 85
        local.set 5
        local.get 2
        local.get 1
        i32.load offset=4
        i32.gt_u
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.store offset=8
      local.get 9
      local.get 2
      i32.store offset=20
      i32.const 0
      local.set 5
    end
    local.get 7
    i32.const 48
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 5
      local.tee 2
      br_if 0 (;@1;)
      i32.const 1
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 1
              local.get 9
              i32.load offset=20
              local.tee 7
              local.get 9
              i32.load offset=16
              local.tee 5
              i32.const 1347375956
              i32.const 1
              local.get 9
              i32.const 12
              i32.add
              local.get 9
              i32.const 8
              i32.add
              call $fn_5702
              i32.eqz
              if  ;; label = @6
                local.get 9
                i32.load offset=12
                local.set 11
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.add
                    i32.const 1
                    i32.gt_u
                    br_if 0 (;@8;)
                    i32.const 10
                    local.set 2
                    local.get 9
                    i32.load offset=8
                    local.tee 18
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load
                    local.set 13
                    i32.const 0
                    local.set 7
                    loop  ;; label = @9
                      local.get 11
                      local.get 7
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.set 3
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=20
                        local.tee 5
                        if  ;; label = @11
                          local.get 1
                          local.get 3
                          i32.const 0
                          i32.const 0
                          local.get 5
                          call_indirect (type 8)
                          br_if 4 (;@7;)
                          local.get 1
                          i32.load offset=4
                          local.set 5
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get 1
                        i32.load offset=4
                        local.tee 5
                        i32.gt_u
                        br_if 3 (;@7;)
                      end
                      local.get 1
                      local.get 3
                      i32.store offset=8
                      local.get 3
                      i32.const 3
                      i32.add
                      local.get 5
                      i32.ge_u
                      br_if 2 (;@7;)
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          block (result i32)  ;; label = @12
                            local.get 1
                            i32.load offset=20
                            local.tee 5
                            if  ;; label = @13
                              local.get 1
                              local.get 3
                              local.get 9
                              i32.const 28
                              i32.add
                              local.tee 6
                              i32.const 4
                              local.get 5
                              call_indirect (type 8)
                              i32.const 4
                              i32.ne
                              br_if 6 (;@7;)
                              local.get 1
                              i32.load offset=8
                              local.set 3
                              local.get 6
                              br 1 (;@12;)
                            end
                            local.get 1
                            i32.load
                            local.tee 5
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 3
                            local.get 5
                            i32.add
                          end
                          local.tee 5
                          i32.load8_u offset=2
                          local.set 6
                          local.get 5
                          i32.load8_u offset=3
                          local.set 10
                          local.get 5
                          i32.load8_u offset=1
                          local.get 5
                          i32.load8_u
                          local.set 5
                          local.get 1
                          local.get 3
                          i32.const 4
                          i32.add
                          i32.store offset=8
                          i32.const 16
                          i32.shl
                          local.get 5
                          i32.const 24
                          i32.shl
                          i32.or
                          local.get 10
                          i32.or
                          local.get 6
                          i32.const 8
                          i32.shl
                          i32.or
                          local.get 5
                          i32.eqz
                          br_if 1 (;@10;)
                          drop
                          i32.const 9
                          local.set 2
                          br 7 (;@4;)
                        end
                        local.get 1
                        local.get 3
                        i32.const 4
                        i32.add
                        i32.store offset=8
                        i32.const 0
                      end
                      local.set 3
                      local.get 15
                      i32.const 6
                      i32.add
                      local.tee 5
                      i32.const 16777215
                      local.get 3
                      i32.sub
                      i32.gt_u
                      if  ;; label = @10
                        i32.const 9
                        local.set 2
                        br 6 (;@4;)
                      end
                      local.get 3
                      local.get 5
                      i32.add
                      local.set 15
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 7
                      local.get 18
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 15
                    i32.const 4
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 13
                    local.get 15
                    i32.const 2
                    i32.add
                    local.tee 17
                    local.get 13
                    i32.load offset=4
                    call_indirect (type 3)
                    local.tee 8
                    i32.eqz
                    if  ;; label = @9
                      i32.const 64
                      local.set 2
                      br 5 (;@4;)
                    end
                    local.get 8
                    i32.const 0
                    i32.store offset=2 align=1
                    local.get 8
                    i32.const 384
                    i32.store16 align=1
                    i32.const 2
                    local.set 12
                    i32.const 6
                    local.set 7
                    i32.const 0
                    local.set 2
                    i32.const 1
                    local.set 10
                    i32.const 0
                    local.set 3
                    loop  ;; label = @9
                      local.get 11
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.set 5
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=20
                        local.tee 6
                        if  ;; label = @11
                          local.get 1
                          local.get 5
                          i32.const 0
                          i32.const 0
                          local.get 6
                          call_indirect (type 8)
                          i32.eqz
                          br_if 1 (;@10;)
                          br 6 (;@5;)
                        end
                        local.get 5
                        local.get 1
                        i32.load offset=4
                        i32.gt_u
                        br_if 5 (;@5;)
                      end
                      local.get 1
                      local.get 5
                      i32.store offset=8
                      local.get 1
                      local.get 9
                      i32.const 24
                      i32.add
                      local.tee 6
                      call $fn_496
                      local.set 5
                      local.get 9
                      i32.load offset=24
                      br_if 4 (;@5;)
                      local.get 5
                      i32.const 0
                      i32.lt_s
                      br_if 4 (;@5;)
                      local.get 1
                      local.get 6
                      call $fn_332
                      local.set 6
                      local.get 9
                      i32.load offset=24
                      br_if 4 (;@5;)
                      local.get 9
                      i32.const 10
                      i32.store offset=24
                      block  ;; label = @10
                        local.get 6
                        i32.const 256
                        i32.ge_u
                        if  ;; label = @11
                          local.get 5
                          i32.const 2
                          i32.sub
                          local.tee 14
                          i32.const 0
                          local.get 5
                          local.get 14
                          i32.ge_u
                          select
                          local.set 14
                          block (result i32)  ;; label = @12
                            local.get 6
                            i32.const 8
                            i32.shr_u
                            local.tee 6
                            local.get 10
                            i32.eq
                            if  ;; label = @13
                              local.get 7
                              local.set 5
                              local.get 2
                              local.get 14
                              i32.add
                              br 1 (;@12;)
                            end
                            local.get 12
                            i32.const 3
                            i32.add
                            local.tee 10
                            local.get 17
                            i32.gt_u
                            br_if 7 (;@5;)
                            local.get 8
                            local.get 12
                            i32.add
                            local.tee 5
                            local.get 2
                            i32.store8
                            local.get 5
                            local.get 2
                            i32.const 16
                            i32.shr_u
                            i32.store8 offset=2
                            local.get 5
                            local.get 2
                            i32.const 8
                            i32.shr_u
                            i32.store8 offset=1
                            local.get 8
                            local.get 10
                            i32.add
                            local.get 2
                            i32.const 24
                            i32.shr_u
                            i32.store8
                            local.get 6
                            i32.const 5
                            i32.eq
                            br_if 2 (;@10;)
                            local.get 7
                            i32.const 6
                            i32.add
                            local.tee 5
                            local.get 17
                            i32.gt_u
                            br_if 7 (;@5;)
                            local.get 7
                            local.get 8
                            i32.add
                            local.tee 2
                            i32.const 128
                            i32.store8
                            local.get 8
                            local.get 7
                            i32.const 2
                            i32.add
                            local.tee 12
                            i32.add
                            i32.const 0
                            i32.store align=1
                            local.get 2
                            local.get 6
                            i32.store8 offset=1
                            local.get 6
                            local.set 10
                            local.get 14
                          end
                          local.set 2
                          local.get 5
                          local.get 15
                          i32.gt_u
                          br_if 6 (;@5;)
                          local.get 5
                          local.get 14
                          i32.add
                          local.tee 7
                          local.get 15
                          i32.gt_u
                          br_if 6 (;@5;)
                          local.get 9
                          local.get 1
                          local.get 5
                          local.get 8
                          i32.add
                          local.get 14
                          call $fn_760
                          local.tee 5
                          i32.store offset=24
                          local.get 5
                          br_if 6 (;@5;)
                        end
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 3
                        local.get 18
                        i32.ne
                        br_if 1 (;@9;)
                      end
                    end
                    local.get 7
                    i32.const 2
                    i32.add
                    local.tee 3
                    local.get 17
                    i32.gt_u
                    br_if 3 (;@5;)
                    local.get 7
                    local.get 8
                    i32.add
                    i32.const 896
                    i32.store16 align=1
                    local.get 12
                    i32.const 3
                    i32.add
                    local.tee 7
                    local.get 17
                    i32.gt_u
                    br_if 3 (;@5;)
                    local.get 8
                    local.get 12
                    i32.add
                    local.tee 1
                    local.get 2
                    i32.store8
                    local.get 1
                    local.get 2
                    i32.const 16
                    i32.shr_u
                    i32.store8 offset=2
                    local.get 1
                    local.get 2
                    i32.const 8
                    i32.shr_u
                    i32.store8 offset=1
                    local.get 7
                    local.get 8
                    i32.add
                    local.get 2
                    i32.const 24
                    i32.shr_u
                    i32.store8
                    local.get 0
                    local.get 8
                    local.get 3
                    i32.const 0
                    i32.const 106312
                    local.get 4
                    call $fn_3516
                    local.set 2
                  end
                  local.get 11
                  br_if 3 (;@4;)
                  br 4 (;@3;)
                end
                i32.const 85
                local.set 2
                br 2 (;@4;)
              end
              local.get 0
              local.get 1
              local.get 7
              local.get 5
              i32.const 1936092788
              i32.const 0
              local.get 9
              i32.const 12
              i32.add
              local.get 9
              i32.const 8
              i32.add
              call $fn_5702
              local.tee 2
              br_if 4 (;@1;)
              local.get 9
              i32.load offset=12
              local.set 6
              block  ;; label = @6
                local.get 3
                local.get 9
                i32.load offset=8
                local.tee 10
                i32.rem_s
                local.tee 8
                i32.const 31
                i32.shr_s
                local.get 8
                i32.xor
                local.tee 11
                local.get 10
                i32.lt_s
                if  ;; label = @7
                  local.get 0
                  i32.load
                  local.set 7
                  local.get 6
                  local.get 11
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 5
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=20
                    local.tee 2
                    if  ;; label = @9
                      local.get 1
                      local.get 5
                      i32.const 0
                      i32.const 0
                      local.get 2
                      call_indirect (type 8)
                      i32.eqz
                      br_if 1 (;@8;)
                      i32.const 85
                      local.set 2
                      br 3 (;@6;)
                    end
                    local.get 5
                    local.get 1
                    i32.load offset=4
                    i32.le_u
                    br_if 0 (;@8;)
                    i32.const 85
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 1
                  local.get 5
                  i32.store offset=8
                  local.get 1
                  local.get 9
                  i32.const 28
                  i32.add
                  call $fn_496
                  local.set 3
                  local.get 9
                  i32.load offset=28
                  local.tee 2
                  br_if 1 (;@6;)
                  local.get 3
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 3
                  i32.const 16777215
                  i32.gt_u
                  if  ;; label = @8
                    i32.const 9
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 0
                  local.get 1
                  local.get 11
                  local.get 4
                  call $fn_5715
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 5
                  i32.const 4
                  i32.add
                  local.set 2
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=20
                    local.tee 5
                    if  ;; label = @9
                      local.get 1
                      local.get 2
                      i32.const 0
                      i32.const 0
                      local.get 5
                      call_indirect (type 8)
                      i32.eqz
                      br_if 1 (;@8;)
                      i32.const 85
                      local.set 2
                      br 3 (;@6;)
                    end
                    local.get 2
                    local.get 1
                    i32.load offset=4
                    i32.le_u
                    br_if 0 (;@8;)
                    i32.const 85
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 1
                  local.get 2
                  i32.store offset=8
                  local.get 7
                  local.get 3
                  local.get 7
                  i32.load offset=4
                  call_indirect (type 3)
                  local.tee 5
                  i32.eqz
                  if  ;; label = @8
                    i32.const 64
                    local.set 2
                    br 2 (;@6;)
                  end
                  local.get 1
                  local.get 5
                  local.get 3
                  call $fn_760
                  local.tee 2
                  if  ;; label = @8
                    local.get 7
                    local.get 5
                    local.get 7
                    i32.load offset=8
                    call_indirect (type 2)
                    br 2 (;@6;)
                  end
                  local.get 0
                  local.get 5
                  local.get 3
                  i32.const 0
                  local.get 3
                  i32.const 5
                  i32.lt_u
                  if (result i32)  ;; label = @8
                    i32.const 59556
                  else
                    i32.const 57886
                    i32.const 59556
                    local.get 5
                    i32.load align=1
                    i32.const 1330926671
                    i32.eq
                    select
                  end
                  local.get 4
                  call $fn_3516
                  local.set 2
                  br 1 (;@6;)
                end
                i32.const 1
                local.set 2
                local.get 6
                i32.eqz
                br_if 5 (;@1;)
              end
              local.get 16
              local.get 6
              local.get 16
              i32.load offset=8
              call_indirect (type 2)
              local.get 2
              br_if 4 (;@1;)
              local.get 4
              i32.load
              local.tee 0
              local.get 8
              i32.store offset=4
              local.get 0
              local.get 10
              i32.store
              br 3 (;@2;)
            end
            local.get 13
            local.get 8
            local.get 13
            i32.load offset=8
            call_indirect (type 2)
            i32.const 1
            local.set 2
            local.get 11
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 16
          local.get 11
          local.get 16
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 2
        br_if 1 (;@1;)
        local.get 4
        i32.load
        i32.const 1
        i32.store
      end
      i32.const 0
      local.set 2
    end
    local.get 9
    i32.const 32
    i32.add
    global.set 0
    local.get 2)
  ;; Function 3529
  ;; Public source: find_unicode_charmap | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_3529 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const 38
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.load offset=40
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.get 4
          local.get 4
          local.get 0
          i32.load offset=36
          local.tee 1
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.tee 3
          i32.le_u
          if (result i32)  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load
                local.tee 1
                i32.load offset=4
                i32.const 1970170211
                i32.ne
                br_if 0 (;@6;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load16_u offset=8
                    br_table 0 (;@8;) 2 (;@6;) 2 (;@6;) 1 (;@7;) 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 1
                    i32.load16_u offset=10
                    i32.const 4
                    i32.sub
                    br_table 6 (;@2;) 2 (;@6;) 0 (;@8;) 2 (;@6;)
                  end
                  local.get 1
                  i32.load
                  local.tee 2
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 2
                  i32.load offset=96
                  local.tee 2
                  i32.load
                  i32.load offset=32
                  local.tee 6
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 34133
                  local.get 6
                  call_indirect (type 3)
                  local.tee 2
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 5
                  i32.const 8
                  i32.add
                  local.get 2
                  i32.load
                  call_indirect (type 3)
                  br_if 1 (;@6;)
                  local.get 5
                  i32.load offset=12
                  i32.const 13
                  i32.ne
                  br_if 1 (;@6;)
                  br 4 (;@3;)
                end
                local.get 1
                i32.load16_u offset=10
                i32.const 10
                i32.eq
                br_if 4 (;@2;)
              end
              local.get 3
              i32.const 4
              i32.sub
              local.tee 3
              local.get 4
              i32.ge_u
              br_if 0 (;@5;)
            end
            local.get 0
            i32.load offset=36
          else
            local.get 1
          end
          i32.const 2
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.tee 3
          local.get 4
          i32.lt_u
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 3
            i32.load
            local.tee 1
            i32.load offset=4
            i32.const 1970170211
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.load
              local.tee 2
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=96
              local.tee 2
              i32.load
              i32.load offset=32
              local.tee 6
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              i32.const 34133
              local.get 6
              call_indirect (type 3)
              local.tee 2
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              local.get 5
              i32.const 8
              i32.add
              local.get 2
              i32.load
              call_indirect (type 3)
              br_if 2 (;@3;)
              local.get 5
              i32.load offset=12
              i32.const -2
              i32.and
              i32.const 14
              i32.ne
              br_if 2 (;@3;)
            end
            local.get 3
            i32.const 4
            i32.sub
            local.tee 3
            local.get 4
            i32.ge_u
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 3
        i32.load
        local.set 1
      end
      local.get 0
      local.get 1
      i32.store offset=92
      i32.const 0
      local.set 7
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 3530
  ;; Public source: ft_glyphslot_alloc_bitmap | third_party/externals/freetype/src/base/ftbase.c | match: exact
  ;; Initial table slot: 1811
  (func $fn_3530 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    i32.load offset=100
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=156
      local.tee 1
      i32.load offset=4
      local.tee 2
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=88
        local.tee 1
        if  ;; label = @3
          local.get 4
          local.get 1
          local.get 4
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store offset=88
        br 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.const 1
      i32.or
      i32.store offset=4
    end
    local.get 0
    i32.load offset=76
    local.tee 1
    local.get 0
    i32.load offset=84
    local.tee 3
    i32.or
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=88
      i32.const 6
      return
    end
    i32.const 0
    local.set 2
    local.get 3
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=88
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      i32.const 2147483647
      local.get 3
      i32.div_u
      local.get 1
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=88
        i32.const 10
        return
      end
      i32.const 0
      i32.const 64
      local.get 4
      local.get 1
      local.get 3
      i32.mul
      local.tee 3
      local.get 4
      i32.load offset=4
      call_indirect (type 3)
      local.tee 2
      select
      local.set 5
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 5
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      local.get 3
      memory.fill
    end
    local.get 0
    local.get 2
    i32.store offset=88
    local.get 5)
  ;; Function 3531
  ;; Public source: ft_glyphslot_preset_bitmap | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_3531 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 0
      i32.load offset=72
      local.tee 3
      i32.const 1869968492
      i32.ne
      if  ;; label = @2
        i32.const 1
        local.set 2
        local.get 3
        i32.const 1398163232
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.tee 1
        i32.load offset=20
        local.tee 4
        i32.load
        local.tee 5
        i32.load offset=8
        i32.const 57029
        call $fn_235
        if  ;; label = @3
          local.get 1
          i32.const 20
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 2
            i32.load offset=4
            local.set 4
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 4
            i32.load
            local.tee 5
            i32.load offset=8
            i32.const 57029
            call $fn_235
            br_if 0 (;@4;)
          end
        end
        local.get 4
        local.get 0
        i32.const 0
        local.get 5
        i32.load offset=20
        i32.load
        call_indirect (type 5)
        local.set 2
        br 1 (;@1;)
      end
      local.get 2
      if  ;; label = @2
        local.get 2
        i32.load offset=4
        local.set 12
        local.get 2
        i32.load
        local.set 11
      end
      i32.const 0
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load16_u offset=110
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=112
        local.tee 2
        i32.load offset=4
        local.set 4
        local.get 2
        i32.load
        local.set 3
        local.get 7
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          local.set 5
          local.get 3
          local.set 8
          br 1 (;@2;)
        end
        local.get 2
        i32.const 8
        i32.add
        local.set 6
        block  ;; label = @3
          local.get 2
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          local.tee 9
          local.get 2
          i32.const 16
          i32.add
          local.tee 5
          local.get 5
          local.get 9
          i32.lt_u
          select
          local.get 2
          i32.sub
          i32.const 9
          i32.sub
          local.tee 5
          i32.const 24
          i32.lt_u
          if  ;; label = @4
            local.get 6
            local.set 7
            local.get 3
            local.set 8
            local.get 4
            local.set 5
            br 1 (;@3;)
          end
          local.get 2
          local.get 5
          i32.const 3
          i32.shr_u
          i32.const 1
          i32.add
          local.tee 13
          i32.const 1073741820
          i32.and
          local.tee 10
          i32.const 3
          i32.shl
          local.tee 5
          i32.add
          local.set 2
          local.get 5
          local.get 6
          i32.add
          local.set 7
          i32.const 0
          local.set 5
          local.get 3
          i32x4.splat
          local.tee 14
          local.set 15
          local.get 4
          i32x4.splat
          local.tee 17
          local.set 16
          loop  ;; label = @4
            local.get 6
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            v128.load align=4
            local.tee 18
            local.get 3
            v128.load offset=16 align=4
            local.tee 19
            i8x16.shuffle 4 5 6 7 12 13 14 15 20 21 22 23 28 29 30 31
            local.tee 20
            local.get 16
            i32x4.max_s
            local.set 16
            local.get 20
            local.get 17
            i32x4.min_s
            local.set 17
            local.get 18
            local.get 19
            i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
            local.tee 18
            local.get 15
            i32x4.max_s
            local.set 15
            local.get 18
            local.get 14
            i32x4.min_s
            local.set 14
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 16
          local.get 16
          local.get 14
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.max_s
          local.tee 16
          local.get 16
          local.get 14
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.max_s
          i32x4.extract_lane 0
          local.set 5
          local.get 15
          local.get 15
          local.get 14
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.max_s
          local.tee 15
          local.get 15
          local.get 14
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.max_s
          i32x4.extract_lane 0
          local.set 8
          local.get 17
          local.get 17
          local.get 14
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.min_s
          local.tee 15
          local.get 15
          local.get 14
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.min_s
          i32x4.extract_lane 0
          local.set 4
          local.get 14
          local.get 14
          local.get 14
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
          i32x4.min_s
          local.tee 14
          local.get 14
          local.get 14
          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
          i32x4.min_s
          i32x4.extract_lane 0
          local.set 3
          local.get 10
          local.get 13
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.load offset=12
          local.tee 2
          local.get 5
          local.get 2
          local.get 5
          i32.gt_s
          select
          local.set 5
          local.get 2
          local.get 4
          local.get 2
          local.get 4
          i32.lt_s
          select
          local.set 4
          local.get 7
          i32.load
          local.tee 2
          local.get 8
          local.get 2
          local.get 8
          i32.gt_s
          select
          local.set 8
          local.get 2
          local.get 3
          local.get 2
          local.get 3
          i32.lt_s
          select
          local.set 3
          local.get 7
          local.tee 2
          i32.const 8
          i32.add
          local.tee 7
          local.get 9
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 12
      i32.const 63
      i32.and
      local.tee 6
      local.get 5
      i32.const 63
      i32.and
      i32.add
      local.set 2
      local.get 11
      i32.const 63
      i32.and
      local.tee 10
      local.get 8
      i32.const 63
      i32.and
      i32.add
      local.set 7
      local.get 4
      i32.const 63
      i32.and
      local.get 6
      i32.add
      local.set 9
      local.get 3
      i32.const 63
      i32.and
      local.get 10
      i32.add
      local.set 6
      local.get 12
      i32.const 6
      i32.shr_s
      local.tee 10
      local.get 5
      i32.const 6
      i32.shr_s
      i32.add
      local.set 12
      local.get 11
      i32.const 6
      i32.shr_s
      local.tee 5
      local.get 8
      i32.const 6
      i32.shr_s
      i32.add
      local.set 11
      local.get 4
      i32.const 6
      i32.shr_s
      local.get 10
      i32.add
      local.set 10
      local.get 3
      i32.const 6
      i32.shr_s
      local.get 5
      i32.add
      local.set 13
      i32.const 2
      local.set 8
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.const 2
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;)
              end
              block  ;; label = @6
                local.get 6
                i32.const 31
                i32.add
                local.tee 3
                i32.const 6
                i32.shr_u
                local.get 13
                i32.add
                local.tee 6
                local.get 7
                i32.const 32
                i32.add
                local.tee 4
                i32.const 6
                i32.shr_u
                local.get 11
                i32.add
                local.tee 1
                i32.ne
                if  ;; label = @7
                  local.get 6
                  local.set 5
                  local.get 1
                  local.set 6
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 63
                i32.and
                local.get 3
                i32.const 63
                i32.and
                i32.add
                i32.const 31
                i32.sub
                i32.const 31
                i32.le_s
                if  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 6
                local.tee 5
                i32.const 1
                i32.add
                local.set 6
              end
              i32.const 1
              local.set 8
              local.get 9
              i32.const 31
              i32.add
              local.tee 4
              i32.const 6
              i32.shr_u
              local.get 10
              i32.add
              local.tee 3
              local.get 2
              i32.const 32
              i32.add
              local.tee 2
              i32.const 6
              i32.shr_u
              local.get 12
              i32.add
              local.tee 1
              i32.ne
              if  ;; label = @6
                local.get 3
                local.set 9
                local.get 1
                local.set 3
                br 4 (;@2;)
              end
              local.get 2
              i32.const 63
              i32.and
              local.get 4
              i32.const 63
              i32.and
              i32.add
              i32.const 31
              i32.sub
              i32.const 31
              i32.le_s
              if  ;; label = @6
                local.get 3
                i32.const 1
                i32.sub
                local.set 9
                br 4 (;@2;)
              end
              local.get 3
              local.tee 9
              i32.const 1
              i32.add
              local.set 3
              br 3 (;@2;)
            end
            local.get 2
            local.get 0
            i32.load
            local.tee 1
            i32.load offset=184
            local.tee 3
            local.get 1
            i32.load offset=192
            local.tee 4
            local.get 3
            local.get 4
            i32.lt_s
            select
            local.tee 2
            local.get 1
            i32.load offset=200
            local.tee 5
            local.get 2
            local.get 5
            i32.lt_s
            select
            i32.sub
            local.set 2
            local.get 9
            local.get 3
            local.get 4
            local.get 3
            local.get 4
            i32.gt_s
            select
            local.tee 3
            local.get 5
            local.get 3
            local.get 5
            i32.gt_s
            select
            i32.sub
            local.set 9
            local.get 7
            local.get 1
            i32.load offset=180
            local.tee 3
            local.get 1
            i32.load offset=188
            local.tee 4
            local.get 3
            local.get 4
            i32.lt_s
            select
            local.tee 5
            local.get 1
            i32.load offset=196
            local.tee 1
            local.get 1
            local.get 5
            i32.gt_s
            select
            i32.sub
            local.set 7
            local.get 6
            local.get 3
            local.get 4
            local.get 3
            local.get 4
            i32.gt_s
            select
            local.tee 3
            local.get 1
            local.get 1
            local.get 3
            i32.lt_s
            select
            i32.sub
            local.set 6
            i32.const 5
            local.set 8
            br 1 (;@3;)
          end
          local.get 2
          local.get 0
          i32.load
          local.tee 1
          i32.load offset=180
          local.tee 3
          local.get 1
          i32.load offset=188
          local.tee 4
          local.get 3
          local.get 4
          i32.gt_s
          select
          local.tee 2
          local.get 1
          i32.load offset=196
          local.tee 5
          local.get 2
          local.get 5
          i32.gt_s
          select
          i32.add
          local.set 2
          local.get 3
          local.get 4
          local.get 3
          local.get 4
          i32.lt_s
          select
          local.tee 3
          local.get 5
          local.get 3
          local.get 5
          i32.lt_s
          select
          local.get 9
          i32.add
          local.set 9
          local.get 7
          local.get 1
          i32.load offset=184
          local.tee 3
          local.get 1
          i32.load offset=192
          local.tee 4
          local.get 3
          local.get 4
          i32.lt_s
          select
          local.tee 5
          local.get 1
          i32.load offset=200
          local.tee 1
          local.get 1
          local.get 5
          i32.gt_s
          select
          i32.sub
          local.set 7
          local.get 6
          local.get 3
          local.get 4
          local.get 3
          local.get 4
          i32.gt_s
          select
          local.tee 3
          local.get 1
          local.get 1
          local.get 3
          i32.lt_s
          select
          i32.sub
          local.set 6
          i32.const 6
          local.set 8
        end
        local.get 9
        i32.const 6
        i32.shr_s
        local.get 10
        i32.add
        local.set 9
        local.get 6
        i32.const 6
        i32.shr_s
        local.get 13
        i32.add
        local.set 5
        local.get 2
        i32.const 63
        i32.add
        i32.const 6
        i32.shr_s
        local.get 12
        i32.add
        local.set 3
        local.get 7
        i32.const 63
        i32.add
        i32.const 6
        i32.shr_s
        local.get 11
        i32.add
        local.set 6
      end
      local.get 3
      local.get 9
      i32.sub
      local.set 7
      local.get 6
      local.get 5
      i32.sub
      local.set 4
      i32.const 1
      local.set 2
      block  ;; label = @2
        local.get 6
        i32.const 16777215
        i32.gt_s
        br_if 0 (;@2;)
        local.get 5
        i32.const -16777216
        i32.lt_s
        br_if 0 (;@2;)
        local.get 4
        i32.const 65535
        i32.gt_s
        br_if 0 (;@2;)
        local.get 7
        i32.const 65535
        i32.gt_s
        br_if 0 (;@2;)
        local.get 9
        i32.const -16777216
        i32.lt_s
        br_if 0 (;@2;)
        local.get 3
        i32.const 16777215
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 4
        local.get 1
        i32.load offset=88
        local.tee 1
        i32.load16_u offset=12
        i32.const 4
        i32.shl
        i32.gt_s
        br_if 0 (;@2;)
        local.get 7
        local.get 1
        i32.load16_u offset=14
        i32.const 4
        i32.shl
        i32.gt_s
        local.set 2
      end
      local.get 4
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 3 (;@2;) 3 (;@2;) 3 (;@2;) 1 (;@4;) 2 (;@3;) 3 (;@2;)
            end
            local.get 4
            i32.const 15
            i32.add
            i32.const 3
            i32.shr_s
            i32.const -2
            i32.and
            local.set 6
            br 2 (;@2;)
          end
          local.get 4
          i32.const 3
          i32.mul
          local.tee 4
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          local.set 6
          br 1 (;@2;)
        end
        local.get 7
        i32.const 3
        i32.mul
        local.set 7
      end
      local.get 0
      local.get 3
      i32.store offset=104
      local.get 0
      local.get 5
      i32.store offset=100
      local.get 0
      local.get 8
      i32.store8 offset=94
      local.get 0
      i32.const 256
      i32.store16 offset=92
      local.get 0
      local.get 4
      i32.store offset=80
      local.get 0
      local.get 6
      i32.store offset=84
      local.get 0
      local.get 7
      i32.store offset=76
    end
    local.get 2
    i32.const 255
    i32.and)
  ;; Function 3532
  ;; Public source: FT_Get_Advance | third_party/externals/freetype/src/base/ftbase.c | match: close
  (func $fn_3532 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      return
    end
    local.get 2
    i32.eqz
    if  ;; label = @1
      return
    end
    local.get 0
    i32.load offset=16
    local.get 1
    i32.le_u
    if  ;; label = @1
      return
    end
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=96
      i32.load offset=12
      i32.load offset=84
      local.tee 3
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        i32.const 2051
        local.get 2
        local.get 3
        call_indirect (type 10)
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.const 255
        i32.and
        i32.const 7
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=84
      local.get 0
      local.get 1
      i32.const 2307
      call $fn_1135
      br_if 0 (;@1;)
      i32.const -64
      i32.sub
      i32.load
      i32.store
    end)
  ;; Function 3533
  ;; Initial table slot: 1454, 4852, 9020
  (func $fn_3533 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store)
  ;; Function 3534
  ;; Public source: SkPath::conservativelyContainsRect(SkRect const&) const | src/core/SkPath.cpp | match: likely
  (func $fn_3534 (type 3) (param i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 15
    global.set 0
    block  ;; label = @1
      local.get 0
      call $fn_5725
      local.tee 13
      i32.const 2
      i32.gt_u
      br_if 0 (;@1;)
      i32.const 1
      local.set 14
      block  ;; label = @2
        block  ;; label = @3
          local.get 13
          br_table 1 (;@2;) 0 (;@3;) 2 (;@1;)
        end
        i32.const 0
        local.set 14
      end
      local.get 0
      i32.load
      local.tee 13
      i32.load offset=56
      local.set 0
      local.get 13
      i32.load offset=52
      local.set 16
      local.get 13
      i32.load offset=44
      local.set 20
      local.get 13
      i32.load offset=36
      local.set 17
      call $fn_729
      local.get 13
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 16
      i32.add
      local.set 22
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 16
                        i32.load8_u
                        local.tee 0
                        i32.const 1
                        i32.sub
                        i32.const 5
                        i32.ge_u
                        if  ;; label = @11
                          local.get 0
                          br_if 7 (;@4;)
                          local.get 18
                          i32.const 0
                          i32.le_s
                          br_if 1 (;@10;)
                          br 8 (;@3;)
                        end
                        local.get 0
                        i32.const 5
                        i32.eq
                        br_if 7 (;@3;)
                        block  ;; label = @11
                          local.get 0
                          i32.const 126514
                          i32.add
                          i32.load8_u
                          local.tee 21
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 17
                          i32.const 4
                          i32.sub
                          f32.load
                          local.set 3
                          local.get 17
                          i32.const 8
                          i32.sub
                          local.tee 19
                          f32.load
                          local.set 2
                          i32.const 1
                          local.set 12
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 2
                              local.get 19
                              local.get 12
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 13
                              f32.load
                              f32.ne
                              br_if 0 (;@13;)
                              local.get 3
                              local.get 13
                              f32.load offset=4
                              f32.ne
                              br_if 0 (;@13;)
                              local.get 12
                              local.get 21
                              i32.eq
                              local.get 12
                              i32.const 1
                              i32.add
                              local.set 12
                              i32.eqz
                              br_if 1 (;@12;)
                              br 2 (;@11;)
                            end
                          end
                          local.get 19
                          local.get 21
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 13
                          f32.load offset=4
                          local.set 3
                          i32.const 0
                          local.set 12
                          local.get 13
                          f32.load
                          local.tee 6
                          local.get 5
                          f32.eq
                          local.get 3
                          local.get 4
                          f32.eq
                          i32.and
                          br_if 10 (;@1;)
                          block  ;; label = @12
                            local.get 0
                            i32.const 3
                            i32.eq
                            if  ;; label = @13
                              local.get 20
                              f32.load
                              local.set 3
                              local.get 15
                              i32.const -64
                              i32.sub
                              local.get 19
                              i64.load offset=16 align=4
                              i64.store
                              local.get 15
                              local.get 19
                              v128.load align=4
                              v128.store offset=48 align=8
                              local.get 15
                              local.get 3
                              f32.const 0x1p+0 (;=1;)
                              local.get 3
                              local.get 3
                              f32.sub
                              local.tee 2
                              local.get 2
                              f32.eq
                              select
                              f32.const 0x1p+0 (;=1;)
                              local.get 3
                              f32.const 0x0p+0 (;=0;)
                              f32.gt
                              select
                              f32.store offset=72
                              local.get 15
                              i32.const 48
                              i32.add
                              local.get 15
                              i32.const 1
                              call $fn_2776
                              i32.const 2
                              i32.ne
                              br_if 7 (;@6;)
                              local.get 15
                              f32.load offset=16
                              local.tee 8
                              local.get 15
                              f32.load
                              local.tee 2
                              local.get 14
                              select
                              local.get 2
                              local.get 8
                              local.get 14
                              select
                              local.tee 4
                              f32.sub
                              local.tee 5
                              f32.const 0x0p+0 (;=0;)
                              f32.eq
                              local.get 15
                              f32.load offset=20
                              local.tee 9
                              local.get 15
                              f32.load offset=4
                              local.tee 2
                              local.get 14
                              select
                              local.get 2
                              local.get 9
                              local.get 14
                              select
                              local.tee 3
                              f32.sub
                              local.tee 2
                              f32.const 0x0p+0 (;=0;)
                              f32.eq
                              i32.and
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                local.get 1
                                f32.load
                                local.get 4
                                f32.sub
                                f32.mul
                                local.tee 7
                                local.get 7
                                f32.sub
                                local.get 5
                                local.get 1
                                f32.load offset=4
                                local.get 3
                                f32.sub
                                f32.mul
                                local.tee 6
                                f32.mul
                                local.get 2
                                local.get 1
                                f32.load offset=8
                                local.get 4
                                f32.sub
                                f32.mul
                                local.tee 4
                                f32.mul
                                local.get 5
                                local.get 1
                                f32.load offset=12
                                local.get 3
                                f32.sub
                                f32.mul
                                local.tee 3
                                f32.mul
                                local.tee 2
                                local.get 2
                                f32.ne
                                br_if 13 (;@1;)
                                local.get 3
                                local.get 4
                                f32.lt
                                br_if 13 (;@1;)
                                local.get 6
                                local.get 7
                                f32.lt
                                br_if 13 (;@1;)
                                local.get 4
                                local.get 6
                                f32.gt
                                br_if 13 (;@1;)
                                local.get 3
                                local.get 7
                                f32.lt
                                br_if 13 (;@1;)
                              end
                              local.get 15
                              f32.load offset=32
                              local.tee 2
                              local.get 8
                              local.get 14
                              select
                              local.get 8
                              local.get 2
                              local.get 14
                              select
                              local.tee 4
                              f32.sub
                              local.tee 5
                              f32.const 0x0p+0 (;=0;)
                              f32.eq
                              local.get 15
                              f32.load offset=36
                              local.tee 2
                              local.get 9
                              local.get 14
                              select
                              local.get 9
                              local.get 2
                              local.get 14
                              select
                              local.tee 3
                              f32.sub
                              local.tee 2
                              f32.const 0x0p+0 (;=0;)
                              f32.eq
                              i32.and
                              br_if 1 (;@12;)
                              local.get 2
                              local.get 1
                              f32.load
                              local.get 4
                              f32.sub
                              f32.mul
                              local.tee 7
                              local.get 7
                              f32.sub
                              local.get 5
                              local.get 1
                              f32.load offset=4
                              local.get 3
                              f32.sub
                              f32.mul
                              local.tee 6
                              f32.mul
                              local.get 2
                              local.get 1
                              f32.load offset=8
                              local.get 4
                              f32.sub
                              f32.mul
                              local.tee 4
                              f32.mul
                              local.get 5
                              local.get 1
                              f32.load offset=12
                              local.get 3
                              f32.sub
                              f32.mul
                              local.tee 3
                              f32.mul
                              local.tee 2
                              local.get 2
                              f32.ne
                              br_if 12 (;@1;)
                              local.get 3
                              local.get 4
                              f32.lt
                              br_if 12 (;@1;)
                              local.get 6
                              local.get 7
                              f32.lt
                              br_if 12 (;@1;)
                              local.get 4
                              local.get 6
                              f32.gt
                              br_if 12 (;@1;)
                              local.get 3
                              local.get 7
                              f32.lt
                              i32.eqz
                              br_if 1 (;@12;)
                              br 12 (;@1;)
                            end
                            block  ;; label = @13
                              local.get 14
                              if  ;; label = @14
                                local.get 6
                                local.get 5
                                f32.sub
                                local.set 8
                                local.get 3
                                local.set 2
                                br 1 (;@13;)
                              end
                              local.get 5
                              local.get 6
                              f32.sub
                              local.set 8
                              local.get 4
                              local.set 2
                              local.get 6
                              local.set 5
                              local.get 3
                              local.set 4
                            end
                            local.get 8
                            f32.const 0x0p+0 (;=0;)
                            f32.eq
                            local.get 2
                            local.get 4
                            f32.sub
                            local.tee 2
                            f32.const 0x0p+0 (;=0;)
                            f32.eq
                            i32.and
                            br_if 0 (;@12;)
                            local.get 2
                            local.get 1
                            f32.load
                            local.get 5
                            f32.sub
                            f32.mul
                            local.tee 9
                            local.get 9
                            f32.sub
                            local.get 8
                            local.get 1
                            f32.load offset=4
                            local.get 4
                            f32.sub
                            f32.mul
                            local.tee 7
                            f32.mul
                            local.get 2
                            local.get 1
                            f32.load offset=8
                            local.get 5
                            f32.sub
                            f32.mul
                            local.tee 6
                            f32.mul
                            local.get 8
                            local.get 1
                            f32.load offset=12
                            local.get 4
                            f32.sub
                            f32.mul
                            local.tee 3
                            f32.mul
                            local.tee 2
                            local.get 2
                            f32.ne
                            br_if 11 (;@1;)
                            local.get 3
                            local.get 6
                            f32.lt
                            br_if 11 (;@1;)
                            local.get 7
                            local.get 9
                            f32.lt
                            br_if 11 (;@1;)
                            local.get 6
                            local.get 7
                            f32.gt
                            br_if 11 (;@1;)
                            local.get 3
                            local.get 9
                            f32.lt
                            br_if 11 (;@1;)
                          end
                          local.get 18
                          i32.const 1
                          i32.add
                          local.set 18
                          local.get 16
                          i32.load8_u
                          local.set 0
                          local.get 13
                          f32.load offset=4
                          local.set 4
                          local.get 13
                          f32.load
                          local.set 5
                        end
                        i32.const 1
                        local.set 12
                        local.get 16
                        i32.const 1
                        i32.add
                        local.set 16
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 0
                            br_table 3 (;@9;) 3 (;@9;) 4 (;@8;) 4 (;@8;) 0 (;@12;) 1 (;@11;) 8 (;@4;)
                          end
                          i32.const 3
                          local.set 12
                          br 2 (;@9;)
                        end
                        i32.const 0
                        local.set 12
                        br 1 (;@9;)
                      end
                      i32.const 1
                      local.set 12
                      local.get 16
                      i32.const 1
                      i32.add
                      local.set 16
                      local.get 17
                      f32.load
                      local.tee 11
                      local.set 5
                      local.get 17
                      f32.load offset=4
                      local.tee 10
                      local.set 4
                    end
                    local.get 17
                    local.get 12
                    i32.const 3
                    i32.shl
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 20
                  i32.const 4
                  i32.const 0
                  local.get 0
                  i32.const 3
                  i32.eq
                  select
                  i32.add
                  local.set 20
                  local.get 17
                  i32.const 16
                  i32.add
                end
                local.set 17
                local.get 16
                local.get 22
                i32.ne
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
            end
            global.get 0
            i32.const 16
            i32.sub
            local.tee 0
            global.set 0
            local.get 0
            i32.const 251
            i32.store offset=4
            local.get 0
            i32.const 29563
            i32.store offset=8
            local.get 0
            i32.const 44403
            i32.store
            i32.const 125774
            local.get 0
            call $fn_231
            unreachable
          end
          unreachable
        end
        local.get 18
        i32.const 1
        i32.add
        local.set 18
      end
      i32.const 0
      local.set 12
      local.get 18
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      local.get 4
      local.get 14
      select
      local.get 4
      local.get 10
      local.get 14
      select
      local.tee 10
      f32.sub
      local.set 4
      local.get 11
      local.get 5
      local.get 14
      select
      local.get 5
      local.get 11
      local.get 14
      select
      local.tee 3
      f32.sub
      local.tee 2
      f32.const 0x0p+0 (;=0;)
      f32.eq
      if  ;; label = @2
        i32.const 1
        local.set 12
        local.get 4
        f32.const 0x0p+0 (;=0;)
        f32.eq
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 12
      local.get 4
      local.get 1
      f32.load
      local.get 3
      f32.sub
      f32.mul
      local.tee 5
      local.get 5
      f32.sub
      local.get 2
      local.get 1
      f32.load offset=4
      local.get 10
      f32.sub
      f32.mul
      local.tee 6
      f32.mul
      local.get 4
      local.get 1
      f32.load offset=8
      local.get 3
      f32.sub
      f32.mul
      local.tee 4
      f32.mul
      local.get 2
      local.get 1
      f32.load offset=12
      local.get 10
      f32.sub
      f32.mul
      local.tee 3
      f32.mul
      local.tee 2
      local.get 2
      f32.ne
      br_if 0 (;@1;)
      local.get 3
      local.get 5
      f32.lt
      i32.eqz
      local.get 5
      local.get 6
      f32.gt
      i32.const -1
      i32.xor
      local.get 4
      local.get 6
      f32.gt
      i32.const -1
      i32.xor
      i32.and
      i32.and
      local.get 3
      local.get 4
      f32.lt
      i32.const -1
      i32.xor
      i32.and
      local.set 12
    end
    local.get 15
    i32.const 80
    i32.add
    global.set 0
    local.get 12)
  ;; Function 3535
  (func $fn_3535 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 1
    local.get 2
    local.get 1
    i32.load
    i32.load offset=24
    call_indirect (type 4)
    local.get 3
    i32.load offset=12
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 8
      call $allocate_or_abort_207
      local.tee 1
      i32.const 1
      i32.store offset=4
      local.get 1
      i32.const 916528
      i32.store
    end
    local.get 0
    local.get 1
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3536
  ;; Public source: decltype(auto) std::__2::__variant_detail::__visitation::__base::__dispatcher<0ul>::__dispatch[abi:nn190106]<void std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<sk_sp<SkStrike>, std::__2::unique_ptr<SkStrikeSpec, std::__2::default_delete<SkStrikeSpec>>, std::__2::unique_ptr<SkAutoDescriptor, std::__2::default_delete<SkAutoDescriptor>>>>::__generic_construct[abi:nn190106]<std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<sk_sp<SkStrike>, std::__2::unique_ptr<SkStrikeSpec, std::__2::default_delete<SkStrikeSpec>>, std::__2::unique_ptr<SkAutoDescriptor, std::__2::default_delete<SkAutoDescriptor>>>, (std::__2::__variant_detail::_Trait)1>>(std::__2::__variant_detail::__ctor<std::__2::__variant_detail::__traits<sk_sp<SkStrike>, std::__2::unique_ptr<SkStrikeSpec, std::__2::default_delete<SkStrikeSpec>>, std::__2::unique_ptr<SkAutoDescriptor, std::__2::default_delete<SkAutoDescriptor>>>>&, std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<sk_sp<SkStrike>, std::__2::unique_ptr<SkStrikeSpec, std::__2::default_delete<SkStrikeSpec>>, std::__2::unique_ptr<SkAutoDescriptor, std::__2::default_delete<SkAutoDescriptor>>>, (std::__2::__variant_detail::_Trait)1>&&)::'lambda'(std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<sk_sp<SkStrike>, std::__2::unique_ptr<SkStrikeSpec, std::__2::default_delete<SkStrikeSpec>>, std::__2::unique_ptr<SkAutoDescriptor, std::__2::default_delete<SkAutoDescriptor>>>, (std::__2::__variant_detail::_Trait)1>&&)&&, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, sk_sp<SkStrike>, std::__2::unique_ptr<SkStrikeSpec, std::__2::default_delete<SkStrikeSpec>>, std::__2::unique_ptr<SkAutoDescriptor, std::__2::default_delete<SkAutoDescriptor>>>&&>(std::__2::__variant_detail::__move_constructor<std::__2::__variant_detail::__traits<sk_sp<SkStrike>, std::__2::unique_ptr<SkStrikeSpec, std::__2::default_delete<SkStrikeSpec>>, std::__2::unique_ptr<SkAutoDescriptor, std::__2::default_delete<SkAutoDescriptor>>>, (std::__2::__variant_detail::_Trait)1>, std::__2::__variant_detail::__base<(std::__2::__variant_detail::_Trait)1, sk_sp<SkStrike>, std::__2::unique_ptr<SkStrikeSpec, std::__2::default_delete<SkStrikeSpec>>, std::__2::unique_ptr<SkAutoDescriptor, std::__2::default_delete<SkAutoDescriptor>>>&&) | src/text/StrikeForGPU.cpp | match: exact
  ;; Initial table slot: 1426, 1427, 1428
  (func $fn_3536 (type 2) (param i32 i32)
    (local i32)
    local.get 1
    i32.load
    local.set 2
    local.get 0
    i32.load
    local.get 1
    i32.const 0
    i32.store
    local.get 2
    i32.store)
  ;; Function 3537
  ;; Public source: sktext::SkStrikePromise::flatten(SkWriteBuffer&) const | src/text/StrikeForGPU.cpp | match: exact
  (func $fn_3537 (type 2) (param i32 i32)
    local.get 1
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=4
            br_table 2 (;@2;) 0 (;@4;) 0 (;@4;) 1 (;@3;)
          end
          local.get 0
          i32.load
          br 2 (;@1;)
        end
        call $fn_237
        unreachable
      end
      local.get 0
      i32.load
      i32.const 96
      i32.add
    end
    i32.load
    local.tee 0
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 4))
  ;; Function 3538
  (func $fn_3538 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      i32.const 1853436
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853436
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.const 0
      i32.store8 offset=4
      local.get 2
      i32.const 1
      i32.store
      i32.const 1853432
      local.get 2
      i32.store
      i32.const 1853436
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      local.get 0
      br_if 0 (;@1;)
      local.get 1
      i32.const 64
      i32.ne
      br_if 0 (;@1;)
      i32.const 1853452
      i32.atomic.load8_u
      i32.const 1
      i32.and
      if  ;; label = @2
        i32.const 1853440
        return
      end
      i32.const 1853452
      call $fn_215
      i32.eqz
      if  ;; label = @2
        i32.const 1853440
        return
      end
      i32.const 1853444
      i64.const 1
      i64.store align=4
      i32.const 1853440
      i32.const 916360
      i32.store
      i32.const 1853452
      i32.const 257
      i32.store16 align=1
      i32.const 1853440
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 128
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        br_if 0 (;@2;)
        i32.const 1853420
        i32.load
        local.tee 2
        br_if 1 (;@1;)
        i32.const 1853420
        i32.const 12
        call $allocate_or_abort_207
        f32.const 0x1.010102p-1 (;=0.501961;)
        f32.const 0x0p+0 (;=0;)
        call $fn_5742
        local.tee 0
        i32.store
        local.get 0
        return
      end
      block  ;; label = @2
        i32.const 1853424
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1853428
        i32.load8_u
        local.get 0
        i32.ne
        br_if 0 (;@2;)
        i32.const 1853429
        i32.load8_u
        local.get 1
        i32.eq
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      i32.const 12
      call $allocate_or_abort_207
      local.get 0
      f32.convert_i32_u
      f32.const 0x1.fep+7 (;=255;)
      f32.div
      local.get 1
      f32.convert_i32_u
      f32.const 0x1p-6 (;=0.015625;)
      f32.mul
      call $fn_5742
      local.set 2
      i32.const 1853428
      local.get 0
      i32.store8
      i32.const 1853424
      local.get 2
      i32.store
      i32.const 1853429
      local.get 1
      i32.store8
    end
    local.get 2)
  ;; Function 3539
  (func $fn_3539 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 v128 v128 v128 i64)
    global.get 0
    i32.const 3328
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      v128.const i32x4 0xff800000 0xff800000 0x7f800000 0x7f800000
      local.get 0
      v128.load offset=24 align=4
      v128.const i32x4 0xbf000000 0xbf000000 0x3f000000 0x3f000000
      f32x4.add
      local.get 0
      i32.load8_u offset=40
      i32.const 2
      i32.and
      select
      local.tee 16
      f32x4.extract_lane 3
      f32.ceil
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=16
      local.get 4
      local.get 16
      f32x4.extract_lane 2
      f32.ceil
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=12
      local.get 4
      local.get 16
      f32x4.extract_lane 1
      f32.floor
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=8
      local.get 4
      local.get 16
      f32x4.extract_lane 0
      f32.floor
      local.tee 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 12
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 12
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      i32.store offset=4
      local.get 6
      i64.const 0
      i64.store offset=24
      local.get 6
      i32.const 0
      i32.store offset=432
      local.get 4
      v128.load offset=4 align=4
      local.set 16
      local.get 6
      i32.const 1
      i32.store8 offset=456
      local.get 6
      i32.const 0
      i32.store offset=452
      local.get 6
      local.get 16
      v128.store offset=436 align=4
      local.get 6
      i32.const 0
      i32.store8 offset=184
      local.get 6
      i64.const 0
      i64.store offset=176
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=160 align=8
      local.get 2
      local.get 6
      i32.const 160
      i32.add
      local.get 6
      i32.const 432
      i32.add
      local.tee 9
      local.get 3
      local.get 6
      i32.const 24
      i32.add
      local.get 2
      i32.load
      i32.load offset=32
      call_indirect (type 10)
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 1
      v128.load align=4
      local.tee 16
      i64x2.extend_low_i32x4_s
      local.get 6
      v128.load64_zero offset=24
      v128.const i32x4 0x00000080 0x00000080 0x00000080 0x00000080
      i32x4.min_s
      i64x2.extend_low_i32x4_s
      local.tee 18
      i64x2.sub
      local.tee 17
      v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
      local.get 17
      v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
      i64x2.lt_s
      v128.bitselect
      local.tee 17
      v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
      local.get 17
      v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
      i64x2.gt_s
      v128.bitselect
      local.get 18
      local.get 16
      i64x2.extend_high_i32x4_s
      i64x2.add
      local.tee 16
      v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
      local.get 16
      v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
      i64x2.lt_s
      v128.bitselect
      local.tee 16
      v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
      local.get 16
      v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
      i64x2.gt_s
      v128.bitselect
      i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
      v128.store offset=3184
      local.get 4
      i32.const 4
      i32.add
      local.tee 1
      local.get 1
      local.get 6
      i32.const 3184
      i32.add
      local.tee 1
      call $fn_248
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.store8 offset=24
      local.get 4
      local.get 4
      i32.load offset=12
      local.get 4
      i32.load offset=4
      i32.sub
      i32.store offset=20
      local.get 4
      i64.load32_s offset=20
      local.get 4
      i32.load offset=16
      local.get 4
      i32.load offset=8
      i32.sub
      i64.extend_i32_s
      i64.mul
      local.tee 19
      i32.wrap_i64
      i32.const 0
      local.get 19
      i64.const 1
      i64.sub
      i64.const 2147483647
      i64.lt_u
      select
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      i32.const 1
      call $fn_1248
      i32.store
      local.get 6
      local.get 0
      i32.load offset=48
      i32.store offset=72
      local.get 6
      local.get 0
      v128.load offset=32 align=4
      v128.store offset=56 align=8
      local.get 6
      local.get 0
      v128.load offset=16 align=4
      v128.store offset=40 align=8
      local.get 6
      local.get 0
      v128.load align=4
      v128.store offset=24 align=8
      local.get 6
      i64.const 0
      i64.store offset=3300 align=4
      local.get 6
      i32.const 3308
      i32.add
      local.tee 10
      local.tee 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 0
      i32.const 0
      i32.store
      local.get 0
      i64.const 0
      i64.store offset=12 align=4
      local.get 6
      i32.const 3300
      i32.add
      local.set 2
      global.get 0
      i32.const 32
      i32.sub
      local.tee 0
      global.set 0
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=24
        local.tee 8
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.load offset=12
          local.get 4
          i32.load offset=4
          i32.sub
          local.set 7
          local.get 4
          i32.load offset=16
          local.get 4
          i32.load offset=8
          i32.sub
          local.set 11
          local.get 0
          i32.const 12
          i32.add
          local.tee 3
          i64.const 8589934593
          i64.store offset=4 align=4
          local.get 3
          i32.const 0
          i32.store
          local.get 3
          local.get 7
          i64.extend_i32_u
          local.get 11
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          i64.store offset=12 align=4
          local.get 4
          i32.load
          local.set 7
          local.get 2
          local.get 4
          i32.load offset=20
          i32.store offset=4
          local.get 2
          local.get 7
          i32.store
          local.get 2
          i32.const 8
          i32.add
          local.get 3
          call $fn_360
          br 1 (;@2;)
        end
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 12
        i32.add
        local.tee 3
        i64.const 0
        i64.store offset=4 align=4
        local.get 3
        i32.const 0
        i32.store
        local.get 3
        i64.const 0
        i64.store offset=12 align=4
        local.get 2
        i32.const 8
        i32.add
        local.get 3
        call $fn_390
      end
      local.get 2
      local.get 0
      i64.load offset=24 align=4
      i64.store offset=20 align=4
      local.get 3
      call $fn_211
      drop
      local.get 0
      i32.const 32
      i32.add
      global.set 0
      local.get 8
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.load offset=4
        local.set 0
        local.get 4
        i32.load offset=8
        local.set 3
        local.get 6
        i64.const 69784829952
        i64.store offset=3280
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=3264
        local.get 6
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=3248
        local.get 6
        i32.const 3248
        i32.add
        i32.const 0
        local.get 0
        i32.sub
        f32.convert_i32_s
        local.tee 12
        i32.const 0
        local.get 3
        i32.sub
        f32.convert_i32_s
        local.tee 14
        call $fn_292
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 1
        i32.const 0
        i32.store offset=48
        local.get 1
        i64.const 4647714815446351872
        i64.store offset=40 align=4
        local.get 1
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=4
        local.get 1
        i64.const 4575657221408423936
        i64.store offset=32 align=4
        local.get 1
        local.get 1
        i32.load offset=48
        i32.const 1
        i32.or
        i32.store offset=48
        local.get 6
        i32.const 3168
        i32.add
        local.get 9
        i32.const 2736
        i32.const 2736
        call $fn_375
        local.get 6
        i32.const 0
        i32.store offset=428
        local.get 1
        local.set 3
        local.set 1
        i32.const 0
        local.set 0
        global.get 0
        i32.const 16
        i32.sub
        local.tee 9
        global.set 0
        block  ;; label = @3
          local.get 2
          i32.load offset=12
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=4
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=12
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=428
          br_if 0 (;@3;)
          local.get 9
          i32.const 8
          i32.add
          local.set 8
          block  ;; label = @4
            local.get 3
            i32.load offset=20
            local.tee 7
            if  ;; label = @5
              local.get 8
              local.get 7
              local.get 7
              i32.load
              i32.load offset=28
              call_indirect (type 2)
              br 1 (;@4;)
            end
            local.get 8
            i32.const 1
            i32.store8 offset=4
            local.get 8
            i32.const 3
            i32.store
          end
          local.get 9
          i32.load8_u offset=12
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 9
          i32.load offset=8
          i32.const -3
          i32.and
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          global.get 0
          i32.const 16
          i32.sub
          local.tee 8
          global.set 0
          local.get 1
          i32.const 61
          i32.const 4
          call $fn_261
          local.set 0
          local.get 1
          i32.load offset=4
          local.set 7
          local.get 1
          local.get 0
          i32.const 56
          i32.add
          i32.store offset=4
          local.get 1
          i32.const 942
          local.get 0
          local.get 7
          i32.sub
          call $fn_262
          local.get 0
          i32.const 913076
          i32.store
          local.get 0
          i64.const 0
          i64.store offset=4 align=4
          local.get 0
          local.get 2
          i64.load align=4
          i64.store offset=12 align=4
          local.get 2
          i32.load offset=8
          local.tee 7
          if  ;; label = @4
            local.get 7
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 0
          local.get 7
          i32.store offset=20
          local.get 0
          local.get 2
          i64.load offset=12 align=4
          i64.store offset=24 align=4
          local.get 0
          local.get 2
          i64.load offset=20 align=4
          i64.store offset=32 align=4
          local.get 8
          i32.const 8
          i32.add
          local.set 2
          block  ;; label = @4
            local.get 3
            i32.load offset=20
            local.tee 7
            if  ;; label = @5
              local.get 2
              local.get 7
              local.get 7
              i32.load
              i32.load offset=28
              call_indirect (type 2)
              br 1 (;@4;)
            end
            local.get 2
            i32.const 1
            i32.store8 offset=4
            local.get 2
            i32.const 3
            i32.store
          end
          local.get 0
          i32.const 913136
          i32.const 913152
          i32.const 0
          local.get 8
          i32.load offset=8
          local.tee 2
          i32.const 1
          i32.eq
          select
          local.get 2
          i32.const 3
          i32.eq
          select
          local.tee 2
          i32.load offset=4
          i32.store offset=40
          local.get 0
          local.get 2
          i32.load offset=8
          i32.store offset=44
          local.get 0
          local.get 2
          i32.load offset=12
          i32.store offset=48
          local.get 0
          local.get 3
          f32.load offset=36
          f32.const 0x1.fep+7 (;=255;)
          f32.mul
          f64.promote_f32
          f64.const 0x1p-1 (;=0.5;)
          f64.add
          f64.floor
          f32.demote_f64
          local.tee 13
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          local.get 13
          f32.const 0x1.fffffep+30 (;=2.14748e+09;)
          f32.lt
          select
          local.tee 13
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          local.get 13
          f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
          f32.gt
          select
          i32.trunc_sat_f32_s
          i32.store8 offset=52
          local.get 8
          i32.const 16
          i32.add
          global.set 0
        end
        local.get 9
        i32.const 16
        i32.add
        global.set 0
        local.get 0
        local.set 9
        block  ;; label = @3
          local.get 6
          i32.load offset=428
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
          i32.load offset=8
          call_indirect (type 0)
        end
        i32.const 0
        local.set 2
        local.get 6
        i32.const 0
        i32.store offset=420
        local.get 6
        i32.const 0
        i32.store offset=160
        local.get 6
        i32.load offset=28
        local.tee 0
        if  ;; label = @3
          i32.const 0
          call $free_if_nonzero_208
          block (result i32)  ;; label = @4
            local.get 0
            i32.const 33
            i32.ge_s
            if  ;; label = @5
              local.get 0
              i32.const 8
              call $fn_277
              br 1 (;@4;)
            end
            local.get 6
            i32.const 164
            i32.add
            i32.const 0
            local.get 0
            i32.const 0
            i32.gt_s
            select
          end
          local.set 2
          local.get 6
          local.get 0
          i32.store offset=420
          local.get 6
          local.get 2
          i32.store offset=160
        end
        local.get 6
        local.get 0
        i32.store offset=156
        local.get 6
        local.get 2
        i32.store offset=152
        local.get 6
        local.get 6
        i64.load offset=24
        local.tee 19
        i64.store offset=144
        local.get 6
        local.get 19
        i64.store offset=8
        local.get 6
        local.get 6
        i64.load offset=152 align=4
        i64.store offset=16
        local.get 6
        i32.const 3248
        i32.add
        local.get 6
        i32.const 16
        i32.add
        local.get 6
        i32.const 8
        i32.add
        call $fn_362
        local.get 6
        local.get 6
        i32.load offset=420
        local.tee 2
        i32.store offset=28
        local.get 6
        local.get 6
        i32.load offset=160
        local.tee 0
        i32.store offset=24
        local.get 6
        local.get 6
        f32.load offset=52
        local.get 14
        f32.add
        local.tee 15
        f32.store offset=52
        local.get 6
        local.get 6
        f32.load offset=48
        local.get 12
        f32.add
        local.tee 13
        f32.store offset=48
        local.get 6
        local.get 6
        f32.load offset=56
        local.get 12
        f32.add
        local.tee 12
        f32.store offset=56
        local.get 6
        local.get 6
        f32.load offset=60
        local.get 14
        f32.add
        local.tee 14
        f32.store offset=60
        block  ;; label = @3
          local.get 13
          local.get 13
          f32.sub
          local.get 15
          f32.mul
          local.get 12
          f32.mul
          local.get 14
          f32.mul
          local.tee 12
          local.get 12
          f32.eq
          if (result i32)  ;; label = @4
            local.get 4
            i32.load offset=4
            local.set 0
            local.get 4
            i32.load offset=12
            local.set 2
            local.get 4
            i32.load offset=8
            local.set 8
            local.get 4
            i32.load offset=16
            local.set 4
            local.get 6
            i64.const 0
            i64.store offset=80 align=4
            local.get 6
            local.get 4
            local.get 8
            i32.sub
            i32.store offset=92
            local.get 6
            local.get 2
            local.get 0
            i32.sub
            i32.store offset=88
            local.get 6
            i32.const 96
            i32.add
            local.get 6
            i32.const 80
            i32.add
            call $fn_1568
            local.set 0
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;)
                end
                local.get 6
                i32.const 24
                i32.add
                local.get 0
                local.get 9
                i32.const 1359
                call $fn_3557
                br 1 (;@5;)
              end
              local.get 6
              i32.const 24
              i32.add
              local.get 0
              local.get 9
              call $fn_5849
            end
            local.get 0
            call $fn_567
            local.get 6
            i32.load offset=160
            local.set 0
            local.get 6
            i32.load offset=420
          else
            local.get 2
          end
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 6
          i32.const 164
          i32.add
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          call $free_if_nonzero_208
        end
        local.get 1
        call $fn_280
        drop
        local.get 3
        call $fn_249
        drop
      end
      local.get 10
      call $fn_211
      drop
      i32.const 1
      local.set 8
    end
    local.get 6
    i32.const 3328
    i32.add
    global.set 0
    local.get 8)
  ;; Function 3540
  (func $fn_3540 (type 4) (param i32 i32 i32)
    (local i32 i32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=40
      i32.load8_u offset=41
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=48
            local.tee 3
            i32.const 192
            i32.and
            i32.const 64
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            f32.load offset=40
            local.tee 5
            f32.const 0x0p+0 (;=0;)
            f32.eq
            br_if 2 (;@2;)
            local.get 3
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 0
            i32.load offset=36
            local.get 4
            i32.const 12
            i32.add
            call $fn_2634
            br_if 2 (;@2;)
            local.get 2
            i32.load
            br_if 2 (;@2;)
            local.get 2
            i32.load offset=48
            local.set 3
            br 1 (;@3;)
          end
          local.get 2
          i32.load
          br_if 1 (;@2;)
        end
        local.get 3
        i32.const 192
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=8
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 2
        call $fn_5747
        br_if 1 (;@1;)
      end
      local.get 4
      i32.const 4
      i32.add
      local.tee 3
      local.get 1
      i32.const 0
      i32.const 6
      call $via_path_make_rrect_1557
      local.get 0
      local.get 3
      local.get 2
      i32.const 0
      i32.const 0
      call $fn_832
      local.get 3
      call $fn_217
      drop
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3541
  (func $fn_3541 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    local.get 1
    call $fn_286
    local.get 5
    i32.load
    local.set 7
    local.get 5
    i32.const 0
    i32.store
    local.get 6
    local.get 7
    i32.store offset=8
    local.get 6
    i32.const 12
    i32.add
    local.get 2
    i32.const 2
    local.get 6
    i32.const 8
    i32.add
    call $fn_1561
    local.get 6
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 6
    i32.const 4
    i32.add
    local.tee 2
    local.get 6
    i32.load offset=12
    local.get 1
    local.get 3
    local.get 4
    call $fn_5825
    local.get 2
    call $fn_436
    block  ;; label = @1
      local.get 6
      i32.load offset=4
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
      local.get 6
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
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3542
  ;; Public source: skcpu::Draw::drawBitmap(SkBitmap const&, SkMatrix const&, SkRect const*, SkSamplingOptions const&, SkPaint const&, sk_sp<SkMipmap>) const | src/core/SkDraw.cpp | match: likely
  ;; Initial table slot: 1405
  (func $fn_3542 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 f32 i64)
    global.get 0
    i32.const 3568
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=40
        i32.load8_u offset=41
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=28
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.const 0
        i32.store8 offset=3528
        local.get 7
        i32.const 0
        i32.store8 offset=3476
        local.get 7
        local.get 5
        i32.store offset=3532
        local.get 5
        i32.load8_u offset=48
        i32.const 192
        i32.and
        if  ;; label = @3
          local.get 7
          local.get 7
          i32.const 3476
          i32.add
          local.get 5
          call $fn_286
          local.tee 5
          i32.store offset=3532
          local.get 7
          i32.const 1
          i32.store8 offset=3528
          local.get 5
          local.get 5
          i32.load offset=48
          i32.const -193
          i32.and
          i32.store offset=48
        end
        local.get 0
        i32.load offset=36
        local.set 8
        local.get 7
        i64.const 69784829952
        i64.store offset=3456
        local.get 7
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=3440
        local.get 7
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=3424
        local.get 7
        i32.const 3424
        i32.add
        local.tee 5
        local.get 8
        local.get 2
        call $fn_406
        local.get 0
        i32.load offset=40
        local.set 8
        local.get 1
        i32.load offset=24
        local.set 9
        local.get 7
        local.get 1
        i32.load offset=28
        f32.convert_i32_s
        f32.store offset=3548
        local.get 7
        local.get 9
        f32.convert_i32_s
        f32.store offset=3544
        local.get 7
        i64.const 0
        i64.store offset=3536
        local.get 7
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
        local.get 5
        local.get 7
        i32.const 16
        i32.add
        local.tee 10
        local.get 7
        i32.const 3536
        i32.add
        call $fn_259
        drop
        local.get 7
        local.get 7
        f32.load offset=28
        f32.ceil
        local.tee 13
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 13
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 13
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 13
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=3564
        local.get 7
        local.get 7
        f32.load offset=24
        f32.ceil
        local.tee 13
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 13
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 13
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 13
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=3560
        local.get 7
        local.get 7
        f32.load offset=20
        f32.floor
        local.tee 13
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 13
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 13
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 13
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=3556
        local.get 7
        local.get 7
        f32.load offset=16
        f32.floor
        local.tee 13
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 13
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 13
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 13
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.store offset=3552
        local.get 8
        i32.load8_u offset=40
        local.set 11
        local.get 7
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=72 align=8
        block  ;; label = @3
          local.get 7
          i32.const 72
          i32.add
          local.tee 9
          local.get 8
          i32.const 0
          i32.const 20
          local.get 11
          select
          i32.add
          local.get 7
          i32.const 3552
          i32.add
          call $fn_248
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=16
          local.tee 8
          i32.const 29
          i32.gt_u
          br_if 2 (;@1;)
          block  ;; label = @4
            i32.const 1
            local.get 8
            i32.shl
            i32.const 1064304637
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            local.get 1
            i64.load offset=24 align=4
            i64.store offset=72
            local.get 5
            local.get 9
            local.get 4
            local.get 7
            i32.load offset=3532
            i32.load offset=48
            i32.const 1
            i32.and
            call $fn_5476
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i64.const 0
            i64.store offset=16 align=4
            local.get 7
            i32.const 24
            i32.add
            local.tee 11
            local.tee 5
            i64.const 0
            i64.store offset=4 align=4
            local.get 5
            i32.const 0
            i32.store
            local.get 5
            i64.const 0
            i64.store offset=12 align=4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 10
                call $fn_1203
                if  ;; label = @7
                  local.get 0
                  i32.load offset=40
                  local.get 7
                  f32.load offset=3432
                  f64.promote_f32
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  f32.demote_f64
                  local.tee 13
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  local.get 13
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  f32.lt
                  select
                  local.tee 13
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  local.get 13
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  f32.gt
                  select
                  i32.trunc_sat_f32_s
                  local.tee 5
                  local.get 7
                  f32.load offset=3444
                  f64.promote_f32
                  f64.const 0x1p-1 (;=0.5;)
                  f64.add
                  f64.floor
                  f32.demote_f64
                  local.tee 13
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  local.get 13
                  f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                  f32.lt
                  select
                  local.tee 13
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  local.get 13
                  f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                  f32.gt
                  select
                  i32.trunc_sat_f32_s
                  local.tee 8
                  local.get 7
                  i32.load offset=36
                  local.get 7
                  i32.load offset=40
                  call $fn_5751
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 7
                  i32.const 3404
                  i32.add
                  local.get 9
                  i32.const 3332
                  i32.const 3332
                  call $fn_375
                  local.set 9
                  local.get 7
                  i32.load offset=3532
                  local.set 12
                  local.get 0
                  i32.load offset=40
                  i32.load offset=44
                  local.tee 10
                  if  ;; label = @8
                    local.get 10
                    i32.const 1
                    i32.atomic.rmw.add offset=4
                    drop
                  end
                  local.get 7
                  local.get 10
                  i32.store offset=68
                  local.get 0
                  i32.const 4
                  i32.add
                  local.get 12
                  local.get 7
                  i32.const 16
                  i32.add
                  local.get 5
                  local.get 8
                  local.get 9
                  local.get 7
                  i32.const 68
                  i32.add
                  call $fn_5762
                  local.set 12
                  block  ;; label = @8
                    local.get 7
                    i32.load offset=68
                    local.tee 10
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 10
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 10
                    local.get 10
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 12
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 7
                  local.get 8
                  i32.store offset=3556
                  local.get 7
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 7
                  i64.load32_s offset=40
                  local.get 8
                  i64.extend_i32_s
                  i64.add
                  local.tee 14
                  local.get 14
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 14
                  local.get 14
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=3564
                  local.get 7
                  local.get 5
                  i32.store offset=3552
                  local.get 7
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 7
                  i64.load32_s offset=36
                  local.get 5
                  i64.extend_i32_s
                  i64.add
                  local.tee 14
                  local.get 14
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 14
                  local.get 14
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=3560
                  local.get 7
                  i32.const 3552
                  i32.add
                  local.get 0
                  i32.load offset=40
                  local.get 12
                  call $fn_3559
                  local.get 9
                  call $fn_280
                  drop
                end
                local.get 11
                call $fn_211
                drop
                br 3 (;@3;)
              end
              local.get 9
              call $fn_280
              drop
            end
            local.get 11
            call $fn_211
            drop
          end
          local.get 7
          i32.const 916276
          i32.store offset=16
          local.get 7
          local.get 0
          i64.load offset=4 align=4
          i64.store offset=20 align=4
          local.get 7
          i32.const 28
          i32.add
          local.set 5
          local.get 0
          i32.load offset=12
          local.tee 8
          if  ;; label = @4
            local.get 8
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 5
          local.get 8
          i32.store
          local.get 5
          local.get 0
          i64.load offset=16 align=4
          i64.store offset=4 align=4
          local.get 5
          local.get 7
          local.get 0
          i64.load offset=24 align=4
          i64.store offset=40 align=4
          local.get 7
          local.get 0
          i64.load offset=40 align=4
          i64.store offset=56 align=4
          local.get 7
          local.get 0
          i64.load offset=32 align=4
          i64.store offset=48 align=4
          local.get 7
          local.get 7
          i32.const 3424
          i32.add
          i32.store offset=52
          local.get 7
          i32.load offset=3532
          local.set 9
          local.get 6
          i32.load
          local.tee 5
          if  ;; label = @4
            local.get 5
            i32.const 0
            call $fn_468
          end
          local.get 7
          local.get 5
          i32.store offset=12
          local.get 7
          i32.const 72
          i32.add
          local.get 9
          local.get 1
          local.get 4
          i32.const 0
          local.get 7
          i32.const 12
          i32.add
          call $fn_3541
          local.get 7
          i32.load offset=12
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 0
            call $via_image_make_copy_with_default_mipmaps_287
          end
          local.get 1
          i32.load offset=24
          local.set 4
          local.get 1
          i32.load offset=28
          local.set 1
          local.get 7
          i64.const 0
          i64.store offset=3552 align=4
          local.get 7
          local.get 1
          f32.convert_i32_s
          f32.store offset=3564
          local.get 7
          local.get 4
          f32.convert_i32_s
          f32.store offset=3560
          block  ;; label = @4
            local.get 3
            if  ;; label = @5
              local.get 0
              local.get 7
              i32.const 3552
              i32.add
              local.get 7
              i32.const 72
              i32.add
              local.get 2
              local.get 3
              call $fn_1383
              br 1 (;@4;)
            end
            local.get 7
            i32.const 16
            i32.add
            local.get 7
            i32.const 3552
            i32.add
            local.get 7
            i32.const 72
            i32.add
            i32.const 0
            i32.const 0
            call $fn_1383
          end
          local.get 7
          i32.const 72
          i32.add
          call $fn_249
          drop
          local.get 7
          i32.const 916276
          i32.store offset=16
          call $fn_211
          drop
        end
        local.get 7
        i32.load8_u offset=3528
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        i32.const 3476
        i32.add
        call $fn_249
        drop
      end
      local.get 7
      i32.const 3568
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 3543
  ;; Public source: skia_private::TArray<unsigned short, true>::resize_back(int) | src/core/SkGlyphRunPainter.cpp (shared by several files) | match: exact
  (func $fn_3543 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 2
        local.get 1
        i32.lt_s
        if  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            i32.const 0
            local.set 2
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.shr_u
            local.get 1
            i32.ge_s
            br_if 0 (;@4;)
            local.get 5
            i64.const 2147483647
            i64.store offset=24
            local.get 5
            i32.const 2
            i32.store offset=16
            local.get 5
            i32.const 8
            i32.add
            local.get 5
            i32.const 16
            i32.add
            local.get 1
            f64.const 0x1p+0 (;=1;)
            call $fn_220
            local.get 5
            i32.load offset=12
            local.set 3
            local.get 5
            i32.load offset=8
            local.set 2
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              i32.const 1
              i32.shl
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.get 0
              i32.load
              local.get 4
              memory.copy
            end
            local.get 0
            i32.load8_u offset=8
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.load
              call $free_if_nonzero_208
            end
            local.get 0
            local.get 2
            i32.store
            local.get 0
            local.get 3
            i32.const 1
            i32.or
            i32.store offset=8
            local.get 0
            i32.load offset=4
            local.set 2
          end
          global.get 0
          i32.const 32
          i32.sub
          local.tee 4
          global.set 0
          block  ;; label = @4
            local.get 1
            local.get 2
            i32.sub
            local.tee 1
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.shr_u
            local.get 0
            i32.load offset=4
            local.tee 3
            i32.sub
            i32.le_s
            if  ;; label = @5
              local.get 0
              i32.load
              drop
              br 1 (;@4;)
            end
            local.get 3
            i32.const 2147483647
            i32.xor
            local.get 1
            i32.lt_s
            if  ;; label = @5
              call $fn_230
              local.get 0
              i32.load offset=4
              local.set 3
            end
            local.get 4
            i64.const 2147483647
            i64.store offset=24
            local.get 4
            i32.const 2
            i32.store offset=16
            local.get 4
            i32.const 8
            i32.add
            local.get 4
            i32.const 16
            i32.add
            local.get 1
            local.get 3
            i32.add
            f64.const 0x1.8p+0 (;=1.5;)
            call $fn_220
            local.get 4
            i32.load offset=12
            local.set 6
            local.get 4
            i32.load offset=8
            local.set 2
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              i32.const 1
              i32.shl
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              local.get 0
              i32.load
              local.get 3
              memory.copy
            end
            local.get 0
            i32.load8_u offset=8
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.load
              call $free_if_nonzero_208
            end
            local.get 0
            local.get 2
            i32.store
            local.get 0
            local.get 6
            i32.const 1
            i32.or
            i32.store offset=8
            local.get 0
            i32.load offset=4
            local.set 3
          end
          local.get 0
          local.get 1
          local.get 3
          i32.add
          i32.store offset=4
          local.get 4
          i32.const 32
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.ge_s
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.const -1
        i32.xor
        i32.add
        local.get 2
        local.get 2
        i32.const 31
        i32.shr_s
        i32.const -1
        i32.xor
        i32.and
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.store offset=4
      end
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 3544
  (func $fn_3544 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 f32)
    local.get 0
    local.get 1
    v128.load align=4
    v128.store align=4
    local.get 1
    i32.load
    local.set 5
    local.get 1
    f32.load offset=8
    local.set 6
    local.get 0
    i32.const 16
    i32.add
    local.tee 4
    local.get 1
    f32.load offset=12
    f32.store offset=12
    local.get 4
    local.get 6
    f32.store offset=8
    local.get 4
    i32.const 0
    i32.store offset=4
    local.get 4
    local.get 5
    i32.store
    local.get 0
    local.get 2
    i32.store offset=32
    local.get 0
    block (result i32)  ;; label = @1
      local.get 3
      if  ;; label = @2
        i32.const 2
        local.get 3
        call $fn_2026
        br_if 1 (;@1;)
        drop
      end
      i32.const 3
    end
    i32.store offset=36)
  ;; Function 3545
  (func $fn_3545 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.store offset=20
    local.get 0
    i32.load
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=264
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.tee 1
      local.get 3
      i32.ne
      if  ;; label = @2
        local.get 3
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const 1
      i32.store offset=264
      local.get 0
      local.get 1
      i32.store
    end
    local.get 0
    i32.load offset=268
    local.set 0
    local.get 2
    i32.const 1
    i32.store offset=28
    local.get 2
    local.get 2
    i32.const 20
    i32.add
    i32.store offset=24
    local.get 2
    local.get 2
    i64.load offset=24 align=4
    i64.store
    local.get 2
    local.set 3
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.const 236
    i32.add
    local.set 6
    local.get 0
    i32.const 1
    i32.atomic.rmw.sub offset=236
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 6
      call $fn_253
    end
    local.get 0
    i32.const 0
    i32.store offset=276
    local.get 3
    i32.load offset=4
    local.tee 7
    if  ;; label = @1
      local.get 3
      i32.load
      local.tee 4
      local.get 7
      i32.const 2
      i32.shl
      i32.add
      local.set 9
      local.get 0
      i32.const 280
      i32.add
      local.set 10
      local.get 1
      local.set 2
      loop  ;; label = @2
        local.get 5
        local.get 0
        i32.const 0
        local.get 4
        i32.load
        call $fn_1051
        local.get 0
        i32.load offset=260
        local.get 5
        i64.load32_u
        local.get 5
        i64.load8_u offset=4
        i64.const 32
        i64.shl
        i64.or
        i64.const 20
        i64.shr_u
        i32.wrap_i64
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 8
        local.get 10
        local.get 0
        i32.load offset=272
        call $fn_5779
        if  ;; label = @3
          local.get 0
          local.get 8
          call $fn_1052
          local.get 0
          i32.load offset=276
          i32.add
          i32.store offset=276
        end
        local.get 2
        local.get 8
        i32.store
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=276
      local.set 4
    end
    local.get 3
    local.get 7
    i32.store offset=16
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 6
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 6
      i32.const 1
      call $fn_255
    end
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=232
      local.tee 2
      i32.const 4
      i32.add
      local.set 1
      local.get 2
      i32.const 1
      i32.atomic.rmw.sub offset=4
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 1
        call $fn_253
      end
      local.get 0
      local.get 0
      i32.load offset=308
      local.get 4
      i32.add
      i32.store offset=308
      local.get 0
      i32.load8_u offset=312
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=232
        local.tee 0
        local.get 0
        i32.load offset=40
        local.get 4
        i32.add
        i32.store offset=40
      end
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      i32.const 0
      i32.ge_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      call $fn_255
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 3
    i32.load offset=16
    i32.eqz
    if  ;; label = @1
      unreachable
    end
    local.get 3
    i32.load offset=12
    i32.load
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 3546
  (func $fn_3546 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 f32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 156
    i32.add
    local.get 2
    call $fn_286
    local.set 2
    local.get 1
    i32.load
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 5
    local.get 6
    i32.store offset=136
    local.get 5
    local.get 1
    i64.load offset=11 align=1
    i64.store offset=147 align=1
    local.get 5
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=140 align=4
    local.get 5
    i32.const 136
    i32.add
    local.tee 1
    local.get 1
    i32.load8_u offset=16
    i32.const 251
    i32.and
    i32.store8 offset=16
    local.get 1
    local.get 2
    call $fn_5492
    local.set 7
    local.get 0
    local.get 5
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    i32.const 908636
    call $fn_2104
    local.tee 0
    call $fn_3578
    local.set 1
    local.get 0
    i32.load offset=124
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=124
    local.get 1
    local.get 3
    i32.store offset=124
    local.get 0
    i32.load offset=128
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=128
    local.get 1
    local.get 3
    i32.store offset=128
    local.get 0
    i32.load offset=132
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=132
    local.get 1
    local.get 7
    f32.store offset=136
    local.get 1
    local.get 3
    i32.store offset=132
    local.get 0
    call $fn_1559
    drop
    block  ;; label = @1
      local.get 5
      i32.load offset=136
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
    local.get 2
    call $fn_249
    drop
    local.get 5
    i32.const 208
    i32.add
    global.set 0)
  ;; Function 3547
  (func $fn_3547 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load
    local.tee 7
    if  ;; label = @1
      local.get 7
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 6
    local.get 7
    i32.store offset=12
    local.get 6
    local.get 1
    i64.load offset=11 align=1
    i64.store offset=23 align=1
    local.get 6
    local.get 1
    i64.load offset=4 align=4
    i64.store offset=16 align=4
    local.get 6
    i32.const 12
    i32.add
    local.tee 1
    local.get 1
    i32.load8_u offset=16
    i32.const 251
    i32.and
    i32.store8 offset=16
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    call $fn_2104
    drop
    block  ;; label = @1
      local.get 6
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
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 3548
  ;; Public source: SkStrikeSpec::SkStrikeSpec(SkStrikeSpec&&) | src/core/SkStrikeSpec.cpp | match: exact
  (func $fn_3548 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    call $fn_3578
    local.set 0
    local.get 1
    i32.load offset=124
    local.set 2
    local.get 1
    i32.const 0
    i32.store offset=124
    local.get 0
    local.get 2
    i32.store offset=124
    local.get 1
    i32.load offset=128
    local.set 2
    local.get 1
    i32.const 0
    i32.store offset=128
    local.get 0
    local.get 2
    i32.store offset=128
    local.get 1
    i32.load offset=132
    local.set 2
    local.get 1
    i32.const 0
    i32.store offset=132
    local.get 0
    local.get 2
    i32.store offset=132
    local.get 0)
  ;; Function 3549
  (func $fn_3549 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 5360
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 72
    i32.add
    local.get 4
    local.get 5
    call $fn_1244
    local.tee 19
    i32.load offset=1116
    local.set 5
    local.get 6
    i32.const 8
    i32.add
    local.get 19
    i32.load offset=1112
    local.get 1
    call $fn_921
    local.tee 20
    i32.load8_u offset=60
    i32.eqz
    if  ;; label = @1
      local.get 20
      i32.const 44
      i32.add
      local.set 12
      local.get 6
      i32.const 1196
      i32.add
      local.set 22
      local.get 6
      i32.const 1248
      i32.add
      local.set 23
      local.get 6
      i32.const 1244
      i32.add
      local.set 18
      loop  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 13
        local.get 0
        i32.load offset=8
        local.tee 10
        i32.sub
        local.set 4
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 14
          local.get 0
          i32.load offset=4
          local.tee 7
          i32.sub
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.set 8
          local.get 1
          i32.load
          local.set 4
          local.get 1
          i32.load offset=4
          local.set 9
          local.get 0
          i32.load offset=20
          local.set 11
          local.get 6
          local.get 0
          i32.load8_u offset=24
          i32.store8 offset=1264
          local.get 6
          local.get 11
          i32.store offset=1260
          local.get 6
          local.get 9
          i32.store offset=1248
          local.get 6
          local.get 4
          i32.store offset=1244
          local.get 6
          local.get 8
          i32.store offset=1240
          local.get 6
          i64.const -2147483647
          i64.const 2147483647
          local.get 9
          i64.extend_i32_s
          local.get 13
          i64.extend_i32_s
          local.get 10
          i64.extend_i32_s
          i64.sub
          i64.add
          local.tee 26
          local.get 26
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 26
          local.get 26
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=1256
          local.get 6
          i64.const -2147483647
          i64.const 2147483647
          local.get 4
          i64.extend_i32_s
          local.get 14
          i64.extend_i32_s
          local.get 7
          i64.extend_i32_s
          i64.sub
          i64.add
          local.tee 26
          local.get 26
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 26
          local.get 26
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=1252
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=1192 align=8
          local.get 6
          i32.const 1192
          i32.add
          local.tee 4
          local.get 18
          local.get 12
          call $fn_248
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.const 1240
            i32.add
            local.get 4
            local.get 5
            i32.load
            i32.load offset=28
            call_indirect (type 4)
          end
          local.get 13
          local.get 0
          i32.load offset=8
          local.tee 10
          i32.sub
          local.set 4
          local.get 0
          i32.load offset=4
          local.set 7
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 8
          local.get 14
          i32.const 1
          i32.add
          local.tee 9
          i32.sub
          local.tee 11
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          local.set 15
          local.get 0
          i32.load
          local.set 16
          local.get 1
          i32.load offset=4
          local.set 4
          local.get 0
          i32.load offset=20
          local.set 17
          local.get 6
          local.get 0
          i32.load8_u offset=24
          i32.store8 offset=1264
          local.get 6
          local.get 17
          i32.store offset=1260
          local.get 6
          local.get 4
          i32.store offset=1248
          local.get 6
          local.get 16
          local.get 9
          local.get 7
          i32.sub
          i32.add
          i32.store offset=1240
          local.get 6
          i64.const -2147483647
          i64.const 2147483647
          local.get 4
          i64.extend_i32_s
          local.get 13
          i64.extend_i32_s
          local.get 10
          i64.extend_i32_s
          i64.sub
          i64.add
          local.tee 26
          local.get 26
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 26
          local.get 26
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=1256
          local.get 6
          local.get 15
          local.get 11
          i32.sub
          local.tee 4
          i32.store offset=1244
          local.get 6
          i64.const -2147483647
          i64.const 2147483647
          local.get 4
          i64.extend_i32_s
          local.get 8
          i64.extend_i32_s
          local.get 14
          i32.const -1
          i32.xor
          i64.extend_i32_s
          i64.add
          i64.add
          local.tee 26
          local.get 26
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 26
          local.get 26
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=1252
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=1192 align=8
          local.get 6
          i32.const 1192
          i32.add
          local.tee 4
          local.get 18
          local.get 12
          call $fn_248
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.const 1240
            i32.add
            local.get 4
            local.get 5
            i32.load
            i32.load offset=28
            call_indirect (type 4)
          end
          local.get 0
          i32.load offset=4
          local.set 7
        end
        local.get 13
        i32.const 1
        i32.add
        local.set 10
        local.get 0
        i32.load offset=16
        local.set 4
        block  ;; label = @3
          local.get 14
          local.get 7
          i32.sub
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          local.get 10
          i32.sub
          local.tee 15
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=12
          local.set 16
          local.get 0
          i32.load
          local.set 17
          local.get 0
          i32.load offset=8
          local.set 21
          local.get 1
          i32.load
          local.set 8
          local.get 0
          i32.load offset=20
          local.set 11
          local.get 6
          local.get 0
          i32.load8_u offset=24
          i32.store8 offset=1264
          local.get 6
          local.get 11
          i32.store offset=1260
          local.get 6
          local.get 8
          i32.store offset=1244
          local.get 6
          local.get 17
          local.get 11
          local.get 10
          local.get 21
          i32.sub
          i32.mul
          i32.add
          i32.store offset=1240
          local.get 6
          i64.const -2147483647
          i64.const 2147483647
          local.get 8
          i64.extend_i32_s
          local.get 14
          i64.extend_i32_s
          local.get 7
          i64.extend_i32_s
          i64.sub
          i64.add
          local.tee 26
          local.get 26
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 26
          local.get 26
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=1252
          local.get 6
          local.get 16
          local.get 15
          i32.sub
          local.tee 7
          i32.store offset=1248
          local.get 6
          i64.const -2147483647
          i64.const 2147483647
          local.get 7
          i64.extend_i32_s
          local.get 4
          i64.extend_i32_s
          local.get 13
          i32.const -1
          i32.xor
          i64.extend_i32_s
          i64.add
          i64.add
          local.tee 26
          local.get 26
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 26
          local.get 26
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=1256
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=1192 align=8
          local.get 6
          i32.const 1192
          i32.add
          local.tee 4
          local.get 18
          local.get 12
          call $fn_248
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.const 1240
            i32.add
            local.get 4
            local.get 5
            i32.load
            i32.load offset=28
            call_indirect (type 4)
          end
          local.get 0
          i32.load offset=16
          local.set 4
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 7
          local.get 9
          i32.sub
          local.tee 11
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          local.get 10
          i32.sub
          local.tee 15
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          local.set 16
          local.get 1
          i32.load offset=12
          local.set 17
          local.get 0
          i32.load
          local.set 21
          local.get 0
          i32.load offset=8
          local.set 24
          local.get 0
          i32.load offset=4
          local.set 25
          local.get 0
          i32.load offset=20
          local.set 8
          local.get 6
          local.get 0
          i32.load8_u offset=24
          i32.store8 offset=1264
          local.get 6
          local.get 8
          i32.store offset=1260
          local.get 6
          local.get 21
          local.get 8
          local.get 10
          local.get 24
          i32.sub
          i32.mul
          i32.add
          local.get 9
          local.get 25
          i32.sub
          i32.add
          i32.store offset=1240
          local.get 6
          local.get 17
          local.get 15
          i32.sub
          local.tee 8
          i32.store offset=1248
          local.get 6
          i64.const -2147483647
          i64.const 2147483647
          local.get 8
          i64.extend_i32_s
          local.get 4
          i64.extend_i32_s
          local.get 13
          i32.const -1
          i32.xor
          i64.extend_i32_s
          i64.add
          i64.add
          local.tee 26
          local.get 26
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 26
          local.get 26
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=1256
          local.get 6
          local.get 16
          local.get 11
          i32.sub
          local.tee 4
          i32.store offset=1244
          local.get 6
          i64.const -2147483647
          i64.const 2147483647
          local.get 4
          i64.extend_i32_s
          local.get 7
          i64.extend_i32_s
          local.get 14
          i32.const -1
          i32.xor
          i64.extend_i32_s
          i64.add
          i64.add
          local.tee 26
          local.get 26
          i64.const 2147483647
          i64.ge_s
          select
          local.tee 26
          local.get 26
          i64.const -2147483647
          i64.le_s
          select
          i64.store32 offset=1252
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=1192 align=8
          local.get 6
          i32.const 1192
          i32.add
          local.tee 4
          local.get 18
          local.get 12
          call $fn_248
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.const 1240
            i32.add
            local.get 4
            local.get 5
            i32.load
            i32.load offset=28
            call_indirect (type 4)
          end
          local.get 0
          i32.load offset=16
          local.set 4
          local.get 0
          i32.load offset=12
          local.set 7
        end
        local.get 0
        i32.load offset=4
        local.set 8
        local.get 1
        i32.load
        local.set 11
        local.get 0
        i32.load offset=8
        local.set 15
        local.get 1
        i32.load offset=4
        local.set 16
        local.get 1
        i32.load offset=8
        local.set 17
        local.get 6
        local.get 1
        i32.load offset=12
        local.get 10
        local.get 4
        i32.sub
        i32.add
        i32.store offset=5356
        local.get 6
        local.get 17
        local.get 9
        local.get 7
        i32.sub
        i32.add
        local.tee 4
        i32.store offset=5352
        local.get 6
        local.get 13
        local.get 16
        i32.add
        local.get 15
        i32.sub
        i32.store offset=5348
        local.get 6
        local.get 11
        local.get 14
        i32.add
        local.get 8
        i32.sub
        local.tee 7
        i32.store offset=5344
        local.get 3
        if  ;; label = @3
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=1240 align=8
          local.get 6
          i32.const 1240
          i32.add
          local.get 6
          i32.const 5344
          i32.add
          local.get 12
          call $fn_248
          if  ;; label = @4
            local.get 5
            local.get 6
            i32.load offset=1240
            local.tee 4
            local.get 6
            i32.load offset=1244
            local.tee 7
            local.get 6
            i32.load offset=1248
            local.get 4
            i32.sub
            local.get 6
            i32.load offset=1252
            local.get 7
            i32.sub
            local.get 5
            i32.load
            i32.load offset=20
            call_indirect (type 9)
          end
          local.get 6
          i32.load offset=5344
          local.set 7
          local.get 6
          i32.load offset=5352
          local.set 4
        end
        local.get 6
        i64.const 17592186044416
        i64.store offset=1240
        i32.const 0
        local.set 10
        local.get 4
        local.get 7
        i32.sub
        local.tee 8
        i32.const 3
        i32.mul
        i32.const 3
        i32.add
        local.tee 9
        i32.const 4097
        i32.ge_u
        if  ;; label = @3
          local.get 6
          local.get 9
          i32.const 2
          call $fn_313
          local.tee 10
          i32.store offset=1240
          local.get 6
          local.get 9
          i32.store offset=1244
          local.get 6
          i32.load offset=5344
          local.set 7
          local.get 6
          i32.load offset=5352
          local.set 4
        end
        local.get 1
        i32.load offset=4
        local.set 9
        local.get 6
        local.get 6
        i32.load offset=5348
        i32.store offset=1236
        local.get 6
        local.get 4
        i32.store offset=1232
        local.get 6
        local.get 9
        i32.store offset=1228
        local.get 6
        local.get 7
        i32.store offset=1224
        local.get 10
        local.get 23
        local.get 10
        select
        local.tee 7
        local.get 8
        i32.const 1
        i32.shl
        i32.add
        i32.const 2
        i32.add
        local.set 10
        block  ;; label = @3
          local.get 6
          i32.const 1224
          i32.add
          local.tee 4
          local.get 4
          local.get 12
          call $fn_248
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.set 9
          local.get 6
          i32.load offset=1236
          local.get 6
          i32.load offset=1228
          local.set 4
          local.get 7
          local.get 6
          i32.load offset=1232
          local.get 6
          i32.load offset=1224
          i32.sub
          local.tee 11
          i32.store16
          local.get 7
          local.get 11
          i32.const 1
          i32.shl
          i32.add
          i32.const 0
          i32.store16
          local.get 4
          i32.sub
          local.tee 8
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 8
          local.get 4
          local.get 9
          i32.sub
          local.tee 4
          i32.const 0
          local.get 4
          i32.const 0
          i32.gt_s
          select
          local.tee 4
          i32.add
          local.set 9
          loop  ;; label = @4
            local.get 10
            local.get 0
            i32.load
            local.get 14
            i32.add
            local.get 0
            i32.load offset=4
            i32.sub
            local.get 0
            i32.load offset=20
            local.get 4
            i32.mul
            i32.add
            i32.load8_u
            i32.store8
            local.get 5
            local.get 6
            i32.load offset=1224
            local.get 1
            i32.load offset=4
            local.get 4
            i32.add
            local.get 10
            local.get 7
            local.get 5
            i32.load
            i32.load offset=12
            call_indirect (type 9)
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 9
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 6
        local.get 1
        i32.load offset=12
        i32.store offset=1236
        local.get 6
        local.get 6
        i32.load offset=5352
        i32.store offset=1232
        local.get 6
        local.get 6
        i32.load offset=5356
        i32.store offset=1228
        local.get 6
        local.get 6
        i32.load offset=5344
        i32.store offset=1224
        block  ;; label = @3
          local.get 6
          i32.const 1224
          i32.add
          local.tee 4
          local.get 4
          local.get 12
          call $fn_248
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=12
          local.set 9
          local.get 6
          i32.load offset=1236
          local.set 4
          local.get 6
          i32.load offset=1228
          local.set 8
          local.get 7
          local.get 6
          i32.load offset=1232
          local.get 6
          i32.load offset=1224
          i32.sub
          local.tee 11
          i32.store16
          local.get 7
          local.get 11
          i32.const 1
          i32.shl
          i32.add
          i32.const 0
          i32.store16
          local.get 9
          local.get 4
          i32.sub
          local.tee 4
          local.get 9
          local.get 8
          i32.sub
          local.tee 9
          i32.ge_s
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 10
            local.get 0
            i32.load
            local.get 14
            i32.add
            local.get 0
            i32.load offset=4
            i32.sub
            local.get 0
            i32.load offset=20
            local.get 4
            i32.const -1
            i32.xor
            local.tee 8
            local.get 0
            i32.load offset=16
            i32.add
            local.get 0
            i32.load offset=8
            i32.sub
            i32.mul
            i32.add
            i32.load8_u
            i32.store8
            local.get 5
            local.get 6
            i32.load offset=1224
            local.get 1
            i32.load offset=12
            local.get 8
            i32.add
            local.get 10
            local.get 7
            local.get 5
            i32.load
            i32.load offset=12
            call_indirect (type 9)
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.load
        local.set 4
        local.get 6
        local.get 6
        i32.load offset=5356
        i32.store offset=1236
        local.get 6
        local.get 6
        i32.load offset=5344
        i32.store offset=1232
        local.get 6
        local.get 6
        i32.load offset=5348
        i32.store offset=1228
        local.get 6
        local.get 4
        i32.store offset=1224
        local.get 6
        i32.const 1224
        i32.add
        local.tee 7
        local.get 7
        local.get 12
        call $fn_248
        if  ;; label = @3
          local.get 6
          local.get 0
          i32.load
          local.get 0
          i32.load offset=4
          local.tee 4
          local.get 6
          i32.load offset=1224
          i32.add
          local.get 1
          i32.load
          i32.sub
          i32.add
          local.get 4
          i32.sub
          local.get 0
          i32.load offset=20
          local.get 13
          i32.mul
          i32.add
          i32.store offset=1192
          local.get 22
          local.get 6
          v128.load offset=1224 align=4
          v128.store align=4
          local.get 6
          i32.const 1
          i32.store8 offset=1216
          local.get 6
          i32.const 0
          i32.store offset=1212
          local.get 5
          local.get 6
          i32.const 1192
          i32.add
          local.get 7
          local.get 5
          i32.load
          i32.load offset=28
          call_indirect (type 4)
        end
        local.get 1
        i32.load offset=8
        local.set 4
        local.get 6
        local.get 6
        i32.load offset=5356
        i32.store offset=1236
        local.get 6
        local.get 4
        i32.store offset=1232
        local.get 6
        local.get 6
        i64.load offset=5348 align=4
        i64.const 32
        i64.rotl
        i64.store offset=1224 align=4
        local.get 6
        i32.const 1224
        i32.add
        local.tee 4
        local.get 4
        local.get 12
        call $fn_248
        if  ;; label = @3
          local.get 6
          local.get 6
          i32.load offset=1224
          local.get 0
          i32.load
          local.get 0
          i32.load offset=12
          local.get 1
          i32.load offset=8
          i32.sub
          i32.add
          i32.add
          local.get 0
          i32.load offset=4
          i32.sub
          local.get 0
          i32.load offset=20
          local.get 13
          i32.mul
          i32.add
          i32.store offset=1192
          local.get 22
          local.get 6
          v128.load offset=1224 align=4
          v128.store align=4
          local.get 6
          i32.const 1
          i32.store8 offset=1216
          local.get 6
          i32.const 0
          i32.store offset=1212
          local.get 5
          local.get 6
          i32.const 1192
          i32.add
          local.get 4
          local.get 5
          i32.load
          i32.load offset=28
          call_indirect (type 4)
        end
        local.get 6
        i32.load offset=1240
        local.set 4
        local.get 6
        i32.const 0
        i32.store offset=1240
        local.get 4
        if  ;; label = @3
          local.get 4
          call $free_if_nonzero_208
        end
        local.get 20
        call $fn_920
        local.get 20
        i32.load8_u offset=60
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 19
    i32.const 24
    i32.add
    call $fn_654
    drop
    local.get 19
    call $via_picture_recorder_finish_368
    local.get 6
    i32.const 5360
    i32.add
    global.set 0)
  ;; Function 3550
  ;; Public source: SkDeque::Iter::next() | src/core/SkDeque.cpp | match: exact
  (func $fn_3550 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 3
    if  ;; label = @1
      local.get 3
      local.get 0
      i32.load offset=8
      i32.add
      local.tee 2
      local.get 0
      i32.load
      local.tee 1
      i32.load offset=12
      i32.eq
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              i32.const 0
              local.set 2
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=8
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
          end
        end
        local.get 0
        local.get 1
        i32.store
      end
      local.get 0
      local.get 2
      i32.store offset=4
    end
    local.get 3)
  ;; Function 3551
  ;; Public source: SkDeque::Iter::Iter(SkDeque const&, SkDeque::Iter::IterStart) | src/core/SkDeque.cpp | match: exact
  (func $fn_3551 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 1
    i32.load offset=16
    local.tee 3
    i32.store offset=8
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 8
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.load
          local.tee 1
          i32.store
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store offset=4
            local.get 0
            return
          end
          local.get 1
          i32.load offset=8
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.load offset=12
      local.tee 1
      i32.store
      i32.const 0
      local.set 2
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.load offset=4
          local.tee 1
          i32.store
          local.get 1
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 4
      local.get 3
      i32.sub
      local.set 2
    end
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0)
  ;; Function 3552
  ;; Public source: do_scanline(int, int, int, unsigned int, SkBlitter*) | src/core/SkScan_Antihair.cpp | match: exact
  (func $fn_3552 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 8
      i32.shr_s
      local.tee 5
      local.get 2
      i32.const 1
      i32.sub
      i32.const 8
      i32.shr_s
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 5
        local.get 1
        i32.const 1
        local.get 3
        local.get 2
        local.get 0
        i32.sub
        i32.mul
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 4
        i32.load
        i32.load offset=16
        call_indirect (type 9)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 255
      i32.and
      local.tee 0
      if  ;; label = @2
        local.get 4
        local.get 5
        local.get 1
        i32.const 1
        local.get 3
        i32.const 256
        local.get 0
        i32.sub
        i32.mul
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 4
        i32.load
        i32.load offset=16
        call_indirect (type 9)
        local.get 5
        i32.const 1
        i32.add
        local.set 5
      end
      local.get 2
      i32.const 8
      i32.shr_s
      local.tee 8
      local.get 5
      i32.sub
      local.tee 0
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 6
          i32.const 100
          local.get 0
          local.get 0
          i32.const 100
          i32.ge_u
          select
          local.tee 7
          i32.store16 offset=112
          local.get 6
          i32.const 112
          i32.add
          local.tee 9
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          i32.const 0
          i32.store16
          local.get 6
          local.get 3
          i32.store8
          local.get 4
          local.get 5
          local.get 1
          local.get 6
          local.get 9
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 9)
          local.get 5
          local.get 7
          i32.add
          local.set 5
          local.get 0
          local.get 7
          i32.sub
          local.tee 0
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 255
      i32.and
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 8
      local.get 1
      i32.const 1
      local.get 0
      local.get 3
      i32.mul
      i32.const 8
      i32.shr_u
      i32.const 255
      i32.and
      local.get 4
      i32.load
      i32.load offset=16
      call_indirect (type 9)
    end
    local.get 6
    i32.const 320
    i32.add
    global.set 0)
  ;; Function 3553
  ;; Public source: inner_scanline(int, int, int, unsigned int, SkBlitter*) | src/core/SkScan_Antihair.cpp | match: exact
  (func $fn_3553 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 320
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.const 8
      i32.shr_s
      local.tee 5
      local.get 2
      i32.const 1
      i32.sub
      i32.const 8
      i32.shr_s
      i32.eq
      if  ;; label = @2
        local.get 4
        local.get 5
        local.get 1
        i32.const 1
        local.get 2
        local.get 0
        i32.sub
        local.tee 0
        local.get 0
        i32.const 8
        i32.shr_s
        i32.sub
        local.tee 0
        local.get 3
        i32.add
        local.get 0
        local.get 3
        i32.mul
        i32.const 128
        i32.add
        local.tee 0
        i32.const 8
        i32.shr_u
        local.get 0
        i32.add
        i32.const 8
        i32.shr_u
        i32.sub
        i32.const 255
        i32.and
        local.get 4
        i32.load
        i32.load offset=16
        call_indirect (type 9)
        br 1 (;@1;)
      end
      local.get 0
      i32.const 255
      i32.and
      local.tee 7
      if  ;; label = @2
        local.get 4
        local.get 5
        local.get 1
        i32.const 1
        local.get 0
        local.get 3
        i32.add
        local.get 3
        local.get 7
        i32.mul
        i32.const 128
        i32.add
        local.tee 0
        i32.const 8
        i32.shr_u
        local.get 0
        i32.add
        i32.const 8
        i32.shr_u
        i32.sub
        i32.const 255
        i32.and
        local.get 4
        i32.load
        i32.load offset=16
        call_indirect (type 9)
        local.get 5
        i32.const 1
        i32.add
        local.set 5
      end
      local.get 2
      i32.const 8
      i32.shr_s
      local.tee 8
      local.get 5
      i32.sub
      local.tee 0
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 6
          i32.const 100
          local.get 0
          local.get 0
          i32.const 100
          i32.ge_u
          select
          local.tee 7
          i32.store16 offset=112
          local.get 6
          i32.const 112
          i32.add
          local.tee 9
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          i32.const 0
          i32.store16
          local.get 6
          local.get 3
          i32.store8
          local.get 4
          local.get 5
          local.get 1
          local.get 6
          local.get 9
          local.get 4
          i32.load
          i32.load offset=12
          call_indirect (type 9)
          local.get 5
          local.get 7
          i32.add
          local.set 5
          local.get 0
          local.get 7
          i32.sub
          local.tee 0
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 255
      i32.and
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 8
      local.get 1
      i32.const 1
      local.get 0
      i32.const 255
      i32.xor
      local.tee 0
      local.get 3
      i32.add
      local.get 0
      local.get 3
      i32.mul
      i32.const 128
      i32.add
      local.tee 0
      i32.const 8
      i32.shr_u
      local.get 0
      i32.add
      i32.const 8
      i32.shr_u
      i32.sub
      i32.const 255
      i32.and
      local.get 4
      i32.load
      i32.load offset=16
      call_indirect (type 9)
    end
    local.get 6
    i32.const 320
    i32.add
    global.set 0)
  ;; Function 3554
  ;; Public source: SkScan::AntiHairLineRgn(SkSpan<SkPoint const, 4294967295ul>, SkRegion const*, SkBlitter*) | src/core/SkScan_Antihair.cpp | match: exact
  ;; Initial table slot: 1359
  (func $fn_3554 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.load offset=16
        i32.const -1
        i32.eq
        br_if 1 (;@1;)
        local.get 3
        v128.const i32x4 0xc6fffe00 0xc6fffe00 0x46fffe00 0x46fffe00
        v128.store offset=112
        local.get 3
        local.get 1
        v128.load align=4
        f32x4.convert_i32x4_s
        v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
        f32x4.add
        v128.store offset=96
        local.get 4
        i32.const 1
        i32.sub
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.const 44
        i32.add
        local.set 9
        local.get 0
        i32.load
        local.set 10
        i32.const 0
        local.set 0
        loop  ;; label = @3
          block  ;; label = @4
            local.get 10
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            local.get 3
            i32.const 112
            i32.add
            local.get 3
            i32.const 80
            i32.add
            local.tee 5
            call $fn_2116
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 3
            i32.const 96
            i32.add
            local.get 5
            call $fn_2116
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            v128.load64_zero offset=88
            v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
            f32x4.mul
            i32x4.trunc_sat_f32x4_s
            local.tee 12
            local.get 3
            v128.load offset=80
            v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
            f32x4.mul
            i32x4.trunc_sat_f32x4_s
            local.tee 13
            i32x4.min_s
            i32.const 6
            i32x4.shr_s
            v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
            i32x4.add
            local.tee 14
            local.get 13
            local.get 12
            i32x4.max_s
            v128.const i32x4 0x0000003f 0x0000003f 0x0000003f 0x0000003f
            i32x4.add
            i32.const 6
            i32x4.shr_s
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            i32x4.add
            local.tee 15
            i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
            v128.store offset=64
            local.get 1
            i32.load offset=16
            i32.const -1
            i32.eq
            br_if 0 (;@4;)
            local.get 15
            local.get 14
            i32x4.sub
            local.tee 14
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            i32x4.lt_s
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 15
            i64x2.extend_low_i32x4_s
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            local.get 14
            i32x4.extract_lane 1
            local.get 14
            i32x4.extract_lane 0
            i32.or
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=8
            local.get 3
            local.get 1
            local.get 3
            i32.const -64
            i32.sub
            call $fn_248
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load offset=64
                local.tee 5
                local.get 3
                i32.load offset=72
                local.tee 6
                i32.ge_s
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=68
                local.tee 7
                local.get 3
                i32.load offset=76
                local.tee 8
                i32.ge_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=16
                br_if 0 (;@6;)
                local.get 1
                i32.load
                local.get 5
                i32.gt_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=4
                local.get 7
                i32.gt_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=8
                local.get 6
                i32.lt_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=12
                local.get 8
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 3
              local.get 1
              local.get 3
              i32.const -64
              i32.sub
              call $fn_921
              local.set 5
              local.get 3
              i32.load8_u offset=60
              br_if 1 (;@4;)
              local.get 12
              i32x4.extract_lane 1
              local.set 6
              local.get 12
              i32x4.extract_lane 0
              local.set 7
              local.get 13
              i32x4.extract_lane 1
              local.set 8
              local.get 13
              i32x4.extract_lane 0
              local.set 11
              loop  ;; label = @6
                local.get 11
                local.get 8
                local.get 7
                local.get 6
                local.get 9
                local.get 2
                call $fn_2640
                local.get 5
                call $fn_920
                local.get 3
                i32.load8_u offset=60
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 13
            i32x4.extract_lane 0
            local.get 13
            i32x4.extract_lane 1
            local.get 12
            i32x4.extract_lane 0
            local.get 12
            i32x4.extract_lane 1
            i32.const 0
            local.get 2
            call $fn_2640
          end
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 3
      v128.const i32x4 0xc6fffe00 0xc6fffe00 0x46fffe00 0x46fffe00
      v128.store offset=112
      local.get 4
      i32.const 1
      i32.sub
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 4
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 4
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.get 3
        i32.const 112
        i32.add
        local.get 3
        i32.const 80
        i32.add
        call $fn_2116
        if  ;; label = @3
          local.get 3
          f32.load offset=80
          f32.const 0x1p+6 (;=64;)
          f32.mul
          i32.trunc_sat_f32_s
          local.get 3
          f32.load offset=84
          f32.const 0x1p+6 (;=64;)
          f32.mul
          i32.trunc_sat_f32_s
          local.get 3
          f32.load offset=88
          f32.const 0x1p+6 (;=64;)
          f32.mul
          i32.trunc_sat_f32_s
          local.get 3
          f32.load offset=92
          f32.const 0x1p+6 (;=64;)
          f32.mul
          i32.trunc_sat_f32_s
          i32.const 0
          local.get 2
          call $fn_2640
        end
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 3555
  ;; Public source: SkScan::AntiHairLine(SkSpan<SkPoint const, 4294967295ul>, SkRasterClip const&, SkBlitter*) | src/core/SkScan_Hairline.cpp | match: close
  (func $fn_3555 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 1168
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i64.load align=4
    local.set 14
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=40
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 14
        i64.store
        local.get 3
        local.get 14
        i64.store offset=1152
        local.get 3
        local.get 1
        local.get 2
        call $fn_3554
        br 1 (;@1;)
      end
      local.get 3
      local.get 14
      i64.store offset=1160
      local.get 3
      local.get 14
      i64.store offset=16
      local.get 3
      i32.const 32
      i32.add
      local.get 3
      i32.const 16
      i32.add
      call $fn_458
      local.get 3
      i32.load8_u offset=48
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        f32.load offset=40
        local.set 12
        local.get 3
        f32.load offset=36
        local.set 11
        local.get 3
        f32.load offset=32
        local.set 13
        local.get 3
        f32.load offset=44
        local.set 10
      end
      i32.const -2147483646
      local.get 11
      f32.floor
      local.tee 11
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 11
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 11
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 11
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 0
      local.get 0
      i32.const -2147483646
      i32.le_s
      select
      local.set 4
      i32.const -2147483646
      local.get 13
      f32.floor
      local.tee 11
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 11
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 11
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 11
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 0
      local.get 0
      i32.const -2147483646
      i32.le_s
      select
      local.set 5
      i32.const 2147483646
      local.get 10
      f32.ceil
      local.tee 10
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 10
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 10
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 10
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 0
      local.get 0
      i32.const 2147483646
      i32.ge_s
      select
      local.tee 8
      i32.const 1
      i32.add
      local.set 6
      i32.const 2147483646
      local.get 12
      f32.ceil
      local.tee 10
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 10
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 10
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 10
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 0
      local.get 0
      i32.const 2147483646
      i32.ge_s
      select
      local.tee 9
      i32.const 1
      i32.add
      local.set 7
      local.get 3
      i32.const 32
      i32.add
      call $fn_1245
      local.set 0
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load8_u offset=40
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 5
            local.get 7
            i32.gt_s
            br_if 1 (;@3;)
            local.get 4
            local.get 6
            i32.gt_s
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=16
            br_if 1 (;@3;)
            local.get 1
            i32.load
            local.get 5
            i32.ge_s
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=4
            local.get 4
            i32.ge_s
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=8
            local.get 9
            i32.le_s
            br_if 1 (;@3;)
            local.get 1
            i32.load offset=12
            local.get 8
            i32.le_s
            br_if 1 (;@3;)
            i32.const 0
            br 2 (;@2;)
          end
          local.get 1
          i32.const 20
          i32.add
          local.get 5
          i32.const 1
          i32.sub
          local.get 4
          i32.const 1
          i32.sub
          local.get 7
          local.get 6
          call $fn_932
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        local.get 2
        call $fn_1243
        local.get 0
        i32.load offset=1116
        local.set 2
        local.get 0
        i32.load offset=1112
      end
      local.set 1
      local.get 3
      local.get 14
      i64.store offset=8
      local.get 3
      local.get 14
      i64.store offset=24
      local.get 3
      i32.const 8
      i32.add
      local.get 1
      local.get 2
      call $fn_3554
      local.get 0
      i32.const 24
      i32.add
      call $fn_654
      drop
      local.get 0
      call $via_picture_recorder_finish_368
    end
    local.get 3
    i32.const 1168
    i32.add
    global.set 0)
  ;; Function 3556
  ;; Public source: haircubic(SkPoint const*, DrawingParameters, int) | src/core/SkScan_Hairline.cpp | match: exact
  (func $fn_3556 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          f32.load offset=28
          local.set 12
          local.get 0
          f32.load offset=24
          local.set 16
          local.get 0
          f32.load offset=4
          local.set 13
          local.get 0
          f32.load
          local.set 15
          local.get 0
          f32.load offset=12
          local.set 17
          local.get 0
          f32.load offset=8
          local.set 18
          br 1 (;@2;)
        end
        local.get 0
        f32.load offset=24 align=1
        local.tee 16
        local.get 0
        f32.load offset=16 align=1
        local.tee 12
        local.get 0
        f32.load offset=8 align=1
        local.tee 18
        local.get 0
        f32.load align=1
        local.tee 15
        local.get 15
        local.get 18
        f32.lt
        select
        local.tee 13
        local.get 12
        local.get 13
        f32.gt
        select
        local.tee 13
        local.get 13
        local.get 16
        f32.lt
        select
        local.tee 19
        local.get 1
        i32.load offset=8
        local.tee 3
        f32.load
        f32.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 16
        local.get 12
        local.get 18
        local.get 15
        local.get 15
        local.get 18
        f32.gt
        select
        local.tee 13
        local.get 12
        local.get 13
        f32.lt
        select
        local.tee 12
        local.get 12
        local.get 16
        f32.gt
        select
        local.tee 21
        local.get 3
        f32.load offset=8
        f32.lt
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        f32.load offset=28 align=1
        local.tee 12
        local.get 0
        f32.load offset=20 align=1
        local.tee 14
        local.get 0
        f32.load offset=12 align=1
        local.tee 17
        local.get 0
        f32.load offset=4 align=1
        local.tee 13
        local.get 13
        local.get 17
        f32.lt
        select
        local.tee 20
        local.get 14
        local.get 20
        f32.gt
        select
        local.tee 20
        local.get 12
        local.get 20
        f32.gt
        select
        local.tee 20
        local.get 3
        f32.load offset=4
        f32.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 12
        local.get 14
        local.get 17
        local.get 13
        local.get 13
        local.get 17
        f32.gt
        select
        local.tee 22
        local.get 14
        local.get 22
        f32.lt
        select
        local.tee 14
        local.get 12
        local.get 14
        f32.lt
        select
        local.tee 14
        local.get 3
        f32.load offset=12
        f32.lt
        i32.eqz
        br_if 1 (;@1;)
        local.get 19
        local.get 2
        f32.load offset=8
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 21
        local.get 2
        f32.load
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 20
        local.get 2
        f32.load offset=12
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 14
        local.get 2
        f32.load offset=4
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.store
      end
      block  ;; label = @2
        local.get 18
        local.get 15
        f32.sub
        local.get 16
        local.get 15
        f32.sub
        local.tee 14
        f32.mul
        local.get 17
        local.get 13
        f32.sub
        local.get 12
        local.get 13
        f32.sub
        local.tee 19
        f32.mul
        f32.add
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 14
        local.get 0
        f32.load offset=16
        local.tee 14
        local.get 15
        f32.sub
        f32.mul
        local.get 19
        local.get 0
        f32.load offset=20
        local.tee 19
        local.get 13
        f32.sub
        f32.mul
        f32.add
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 18
        local.get 16
        f32.sub
        local.get 15
        local.get 16
        f32.sub
        local.tee 15
        f32.mul
        local.get 17
        local.get 12
        f32.sub
        local.get 13
        local.get 12
        f32.sub
        local.tee 13
        f32.mul
        f32.add
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 15
        local.get 14
        local.get 16
        f32.sub
        f32.mul
        local.get 13
        local.get 19
        local.get 12
        f32.sub
        f32.mul
        f32.add
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=16
        call $fn_5767
        br 1 (;@1;)
      end
      local.get 6
      i32.const 24
      i32.add
      local.set 3
      local.get 6
      i32.const 12
      i32.add
      local.set 4
      global.get 0
      i32.const 32
      i32.sub
      local.tee 5
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 5
                i32.const 8
                i32.add
                call $fn_2823
                local.tee 2
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 4
                  local.get 5
                  i32.const 20
                  i32.add
                  local.get 4
                  select
                  local.set 7
                  local.get 2
                  i32.const 1
                  i32.and
                  local.set 9
                  local.get 2
                  i32.const 1
                  i32.ne
                  br_if 1 (;@6;)
                  i32.const 0
                  local.set 4
                  i32.const 0
                  local.set 2
                  br 2 (;@5;)
                end
                local.get 3
                br_if 2 (;@4;)
                i32.const 0
                local.set 2
                br 4 (;@2;)
              end
              local.get 2
              i32.const 2147483646
              i32.and
              local.set 10
              i32.const 0
              local.set 4
              i32.const 0
              local.set 2
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.const 8
                  i32.add
                  local.get 4
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 11
                  f32.load
                  local.tee 12
                  f32.const 0x0p+0 (;=0;)
                  f32.gt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  f32.const 0x1p+0 (;=1;)
                  f32.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 12
                  f32.store
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                end
                block  ;; label = @7
                  local.get 11
                  f32.load offset=4
                  local.tee 12
                  f32.const 0x0p+0 (;=0;)
                  f32.gt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  f32.const 0x1p+0 (;=1;)
                  f32.lt
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 12
                  f32.store
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                end
                local.get 4
                i32.const 2
                i32.add
                local.set 4
                local.get 8
                i32.const 2
                i32.add
                local.tee 8
                local.get 10
                i32.ne
                br_if 0 (;@6;)
              end
            end
            block  ;; label = @5
              local.get 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.const 8
              i32.add
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              f32.load
              local.tee 12
              f32.const 0x0p+0 (;=0;)
              f32.gt
              i32.eqz
              br_if 0 (;@5;)
              local.get 12
              f32.const 0x1p+0 (;=1;)
              f32.lt
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              local.get 12
              f32.store
              local.get 2
              i32.const 1
              i32.add
              local.set 2
            end
            local.get 3
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 0
          v128.load align=4
          v128.store align=4
          local.get 3
          local.get 0
          v128.load offset=16 align=4
          v128.store offset=16 align=4
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        local.get 3
        local.get 7
        local.get 2
        call $fn_2241
      end
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=16
      local.set 3
      local.get 1
      i32.load offset=12
      local.set 5
      local.get 1
      i32.load
      local.set 1
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 6
        i32.const 24
        i32.add
        local.get 0
        i32.const 24
        i32.mul
        i32.add
        local.get 1
        local.get 5
        local.get 3
        call $fn_5767
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 3557
  (func $fn_3557 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 i64 i64 f32)
    global.get 0
    i32.const 1728
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=12
    if  ;; label = @1
      local.get 4
      i32.const 432
      i32.add
      call $fn_1245
      local.set 9
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=416
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=400
      local.get 4
      v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
      v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
      local.get 0
      v128.load64_zero offset=24 align=4
      f32x4.floor
      f32x4.pmin
      f32x4.pmax
      i32x4.trunc_sat_f32x4_s
      v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
      i32x4.max_s
      v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
      v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
      local.get 0
      v128.load64_zero offset=32 align=4
      f32x4.ceil
      f32x4.pmin
      f32x4.pmax
      i32x4.trunc_sat_f32x4_s
      v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
      i32x4.min_s
      i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
      v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
      i32x4.add
      v128.store offset=224
      local.get 1
      i32.load8_u offset=40
      local.set 5
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=1576 align=8
      block  ;; label = @2
        local.get 4
        i32.const 1576
        i32.add
        local.get 1
        i32.const 0
        i32.const 20
        local.get 5
        select
        i32.add
        local.get 4
        i32.const 224
        i32.add
        call $fn_248
        i32.eqz
        br_if 0 (;@2;)
        block (result i32)  ;; label = @3
          local.get 4
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load8_u offset=40
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.load offset=224
                  local.tee 5
                  local.get 4
                  i32.load offset=232
                  local.tee 7
                  i32.ge_s
                  br_if 3 (;@4;)
                  drop
                  local.get 1
                  local.get 4
                  i32.load offset=228
                  local.tee 8
                  local.get 4
                  i32.load offset=236
                  local.tee 6
                  i32.ge_s
                  br_if 3 (;@4;)
                  drop
                  local.get 1
                  local.get 1
                  i32.load offset=16
                  br_if 3 (;@4;)
                  drop
                  local.get 1
                  local.get 5
                  local.get 1
                  i32.load
                  i32.lt_s
                  br_if 3 (;@4;)
                  drop
                  local.get 1
                  local.get 8
                  local.get 1
                  i32.load offset=4
                  i32.lt_s
                  br_if 3 (;@4;)
                  drop
                  local.get 1
                  local.get 7
                  local.get 1
                  i32.load offset=8
                  i32.gt_s
                  br_if 3 (;@4;)
                  drop
                  local.get 1
                  i32.load offset=12
                  local.get 6
                  i32.ge_s
                  br_if 1 (;@6;)
                  local.get 1
                  br 3 (;@4;)
                end
                local.get 1
                i32.const 20
                i32.add
                local.get 4
                i32.load offset=224
                local.get 4
                i32.load offset=228
                local.get 4
                i32.load offset=232
                local.get 4
                i32.load offset=236
                call $fn_932
                i32.eqz
                br_if 1 (;@5;)
              end
              i32.const 0
              local.set 7
              i32.const 0
              local.set 5
              i32.const 0
              br 2 (;@3;)
            end
            local.get 1
            local.get 1
            i32.load8_u offset=40
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            drop
            local.get 9
            local.get 1
            local.get 2
            call $fn_1243
            local.get 9
            i32.load offset=1116
            local.set 2
            local.get 9
            i32.load offset=1112
          end
          local.tee 5
          v128.load align=4
          f32x4.convert_i32x4_s
          local.tee 13
          v128.const i32x4 0xbf800000 0xbf800000 0x3f800000 0x3f800000
          f32x4.add
          v128.store offset=400
          local.get 4
          local.get 13
          v128.const i32x4 0x3f800000 0x3f800000 0xbf800000 0xbf800000
          f32x4.add
          local.tee 13
          v128.store offset=416
          local.get 13
          f32x4.extract_lane 0
          local.get 13
          f32x4.extract_lane 2
          f32.gt
          local.get 13
          f32x4.extract_lane 1
          local.get 13
          f32x4.extract_lane 3
          f32.gt
          i32.or
          if  ;; label = @4
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=416
          end
          local.get 4
          i32.const 416
          i32.add
          i32.const 0
          local.get 1
          i32.load8_u offset=42
          select
          local.set 7
          local.get 4
          i32.const 400
          i32.add
        end
        local.set 1
        local.get 4
        i32.const 0
        i32.store offset=364
        local.get 4
        local.get 4
        i32.const 228
        i32.add
        local.tee 12
        i32.store offset=224
        local.get 0
        i64.load align=4
        local.set 17
        local.get 0
        i64.load offset=8 align=4
        local.set 16
        local.get 4
        local.get 0
        i64.load offset=16 align=4
        i64.store offset=200 align=4
        local.get 4
        local.get 16
        i64.store offset=192 align=4
        local.get 4
        local.get 17
        i64.store offset=184 align=4
        local.get 4
        i32.const 0
        i32.store offset=180
        local.get 4
        i64.const 0
        i64.store offset=172 align=4
        block  ;; label = @3
          local.get 16
          i64.const 4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 16
          i32.wrap_i64
          local.tee 0
          local.get 16
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 8
          i32.add
          i32.const 1
          i32.sub
          i32.load8_u
          br_if 0 (;@3;)
          local.get 4
          local.get 0
          i32.store offset=192
          local.get 4
          local.get 8
          i32.const 1
          i32.sub
          i32.store offset=196
        end
        local.get 4
        i32.const 152
        i32.add
        local.get 4
        i32.const 172
        i32.add
        call $fn_782
        local.get 4
        i32.load8_u offset=168
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.const 1580
          i32.add
          local.set 8
          loop  ;; label = @4
            local.get 4
            i32.load offset=152
            local.set 0
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              i32.load8_u offset=164
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;) 3 (;@10;) 4 (;@9;) 5 (;@8;) 8 (;@5;)
                            end
                            local.get 0
                            i64.load align=4
                            local.tee 16
                            local.set 17
                            br 7 (;@5;)
                          end
                          local.get 0
                          v128.load align=4
                          local.set 13
                          local.get 4
                          i32.const 2
                          i32.store offset=148
                          local.get 4
                          local.get 13
                          v128.store offset=368
                          local.get 4
                          local.get 4
                          i32.const 368
                          i32.add
                          i32.store offset=144
                          local.get 4
                          local.get 4
                          i64.load offset=144 align=4
                          i64.store
                          local.get 4
                          local.get 5
                          local.get 2
                          local.get 3
                          call_indirect (type 4)
                          local.get 4
                          i64.load offset=376
                          local.set 16
                          br 6 (;@5;)
                        end
                        local.get 0
                        i64.load offset=16 align=4
                        local.set 16
                        local.get 0
                        v128.load align=4
                        local.set 13
                        local.get 4
                        local.get 1
                        i32.store offset=132
                        local.get 4
                        local.get 16
                        i64.store offset=384
                        local.get 4
                        local.get 3
                        i32.store offset=140
                        local.get 4
                        local.get 3
                        i32.store offset=24
                        local.get 4
                        local.get 2
                        i32.store offset=136
                        local.get 4
                        local.get 4
                        i64.load offset=132 align=4
                        i64.store offset=16
                        local.get 4
                        local.get 7
                        i32.store offset=128
                        local.get 4
                        local.get 5
                        i32.store offset=124
                        local.get 4
                        local.get 13
                        v128.store offset=368
                        local.get 4
                        local.get 4
                        i64.load offset=124 align=4
                        i64.store offset=8
                        local.get 4
                        i32.const 368
                        i32.add
                        local.get 4
                        i32.const 8
                        i32.add
                        i32.const 5
                        i32.const 33
                        v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                        local.get 4
                        v128.load offset=368
                        local.get 4
                        v128.load offset=384
                        f32x4.add
                        v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                        f32x4.mul
                        local.get 4
                        v128.load64_zero offset=376
                        f32x4.sub
                        f32x4.abs
                        f32x4.ceil
                        f32x4.pmin
                        local.tee 13
                        f32x4.extract_lane 1
                        i32.trunc_sat_f32_s
                        i32.const -2147483520
                        local.get 13
                        v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                        f32x4.gt
                        local.tee 14
                        i64x2.extend_low_i32x4_s
                        i32x4.extract_lane 2
                        i32.const 1
                        i32.and
                        select
                        local.tee 0
                        i32.const 1
                        i32.shr_u
                        local.get 13
                        f32x4.extract_lane 0
                        i32.trunc_sat_f32_s
                        i32.const -2147483520
                        local.get 14
                        i32x4.extract_lane 0
                        i32.const 1
                        i32.and
                        select
                        local.tee 6
                        i32.add
                        local.get 6
                        i32.const 1
                        i32.shr_u
                        local.get 0
                        i32.add
                        local.get 0
                        local.get 6
                        i32.lt_u
                        select
                        i32.clz
                        i32.sub
                        i32.const 1
                        i32.shr_u
                        local.tee 0
                        local.get 0
                        i32.const 5
                        i32.ge_u
                        select
                        call $fn_1800
                        local.get 4
                        i64.load offset=384
                        local.set 16
                        br 5 (;@5;)
                      end
                      local.get 0
                      v128.load align=4
                      local.set 13
                      local.get 4
                      local.get 0
                      i64.load offset=16 align=4
                      i64.store offset=384
                      local.get 4
                      local.get 13
                      v128.store offset=368
                      local.get 4
                      f32.load offset=160
                      local.set 18
                      local.get 4
                      local.get 3
                      i32.store offset=1568
                      local.get 4
                      local.get 2
                      i32.store offset=1564
                      local.get 4
                      local.get 1
                      i32.store offset=1560
                      local.get 4
                      local.get 7
                      i32.store offset=1556
                      local.get 4
                      local.get 5
                      i32.store offset=1552
                      i32.const 0
                      local.set 6
                      local.get 4
                      i32.const 0
                      i32.store offset=1716
                      local.get 4
                      local.get 8
                      i32.store offset=1576
                      local.get 4
                      i32.const 3
                      i32.store offset=1724
                      local.get 4
                      local.get 4
                      i32.const 368
                      i32.add
                      i32.store offset=1720
                      local.get 4
                      local.get 4
                      i64.load offset=1720 align=4
                      i64.store offset=56
                      local.get 4
                      i32.const 1576
                      i32.add
                      local.get 4
                      i32.const 56
                      i32.add
                      local.get 18
                      f32.const 0x1p-2 (;=0.25;)
                      call $fn_931
                      local.set 0
                      local.get 4
                      i32.load offset=1716
                      i32.const 0
                      i32.gt_s
                      br_if 2 (;@7;)
                      br 3 (;@6;)
                    end
                    local.get 0
                    v128.load offset=16 align=4
                    local.set 13
                    local.get 0
                    v128.load align=4
                    local.set 14
                    local.get 4
                    local.get 1
                    i32.store offset=112
                    local.get 4
                    local.get 13
                    v128.store offset=384
                    local.get 4
                    local.get 3
                    i32.store offset=120
                    local.get 4
                    local.get 3
                    i32.store offset=80
                    local.get 4
                    local.get 2
                    i32.store offset=116
                    local.get 4
                    local.get 4
                    i64.load offset=112 align=4
                    i64.store offset=72
                    local.get 4
                    local.get 7
                    i32.store offset=108
                    local.get 4
                    local.get 5
                    i32.store offset=104
                    local.get 4
                    local.get 14
                    v128.store offset=368
                    local.get 4
                    local.get 4
                    i64.load offset=104 align=4
                    i64.store offset=64
                    local.get 4
                    i32.const 368
                    i32.add
                    local.get 4
                    i32.const -64
                    i32.sub
                    call $fn_3556
                    local.get 4
                    i64.load offset=392
                    local.set 16
                    br 3 (;@5;)
                  end
                  local.get 4
                  i32.const 2
                  i32.store offset=100
                  local.get 4
                  local.get 17
                  i64.store offset=376
                  local.get 4
                  local.get 16
                  i64.store offset=368
                  local.get 4
                  local.get 4
                  i32.const 368
                  i32.add
                  i32.store offset=96
                  local.get 4
                  local.get 4
                  i64.load offset=96 align=4
                  i64.store offset=88
                  local.get 4
                  i32.const 88
                  i32.add
                  local.get 5
                  local.get 2
                  local.get 3
                  call_indirect (type 4)
                  br 2 (;@5;)
                end
                loop  ;; label = @7
                  local.get 0
                  v128.load64_zero offset=8 align=4
                  local.set 13
                  local.get 0
                  v128.load64_zero offset=16 align=4
                  local.set 14
                  local.get 0
                  v128.load64_zero align=4
                  local.set 15
                  local.get 4
                  local.get 4
                  i32.const 1568
                  i32.add
                  i32.load
                  i32.store offset=48
                  local.get 4
                  local.get 4
                  v128.load offset=1552 align=8
                  v128.store offset=32 align=8
                  local.get 0
                  local.get 4
                  i32.const 32
                  i32.add
                  i32.const 5
                  i32.const 33
                  v128.const i32x4 0x4effffff 0x4effffff 0x4effffff 0x4effffff
                  local.get 15
                  local.get 14
                  f32x4.add
                  v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
                  f32x4.mul
                  local.get 13
                  f32x4.sub
                  f32x4.abs
                  f32x4.ceil
                  f32x4.pmin
                  local.tee 13
                  f32x4.extract_lane 1
                  i32.trunc_sat_f32_s
                  i32.const -2147483520
                  local.get 13
                  v128.const i32x4 0xceffffff 0xceffffff 0xceffffff 0xceffffff
                  f32x4.gt
                  local.tee 14
                  i64x2.extend_low_i32x4_s
                  i32x4.extract_lane 2
                  i32.const 1
                  i32.and
                  select
                  local.tee 10
                  i32.const 1
                  i32.shr_u
                  local.get 13
                  f32x4.extract_lane 0
                  i32.trunc_sat_f32_s
                  i32.const -2147483520
                  local.get 14
                  i32x4.extract_lane 0
                  i32.const 1
                  i32.and
                  select
                  local.tee 11
                  i32.add
                  local.get 11
                  i32.const 1
                  i32.shr_u
                  local.get 10
                  i32.add
                  local.get 10
                  local.get 11
                  i32.lt_u
                  select
                  i32.clz
                  i32.sub
                  i32.const 1
                  i32.shr_u
                  local.tee 10
                  local.get 10
                  i32.const 5
                  i32.ge_u
                  select
                  call $fn_1800
                  local.get 0
                  i32.const 16
                  i32.add
                  local.set 0
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 4
                  i32.load offset=1716
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 8
              local.get 4
              i32.load offset=1576
              local.tee 0
              i32.ne
              if  ;; label = @6
                local.get 0
                call $free_if_nonzero_208
              end
              local.get 4
              i64.load offset=384
              local.set 16
            end
            local.get 4
            i32.const 152
            i32.add
            local.get 4
            i32.const 172
            i32.add
            call $fn_782
            local.get 4
            i32.load8_u offset=168
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.load offset=224
        local.tee 0
        local.get 12
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        call $free_if_nonzero_208
      end
      local.get 9
      i32.const 24
      i32.add
      call $fn_654
      drop
      local.get 9
      call $via_picture_recorder_finish_368
    end
    local.get 4
    i32.const 1728
    i32.add
    global.set 0)
  ;; Function 3558
  ;; Public source: SkScan::HairLineRgn(SkSpan<SkPoint const, 4294967295ul>, SkRegion const*, SkBlitter*) | src/core/SkScan_Hairline.cpp | match: close
  ;; Initial table slot: 1358
  (func $fn_3558 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 i64 i64)
    global.get 0
    i32.const 224
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 17
      if  ;; label = @2
        local.get 3
        i64.const 0
        i64.store offset=96 align=4
        local.get 3
        i64.const 0
        i64.store offset=84 align=4
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=108 align=4
        local.get 3
        i64.const 0
        i64.store offset=128 align=4
        local.get 3
        i32.const 913628
        i32.store offset=92
        local.get 3
        i32.const 913688
        i32.store offset=124
        local.get 3
        i32.const 913844
        i32.store offset=80
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=64
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=48 align=8
        local.get 3
        v128.const i32x4 0xc6fffe00 0xc6fffe00 0x46fffe00 0x46fffe00
        v128.store offset=32
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 1
        if  ;; label = @3
          local.get 3
          local.get 1
          v128.load align=4
          f32x4.convert_i32x4_s
          v128.store offset=16
        end
        local.get 17
        i32.const 1
        i32.sub
        local.tee 18
        if  ;; label = @3
          local.get 3
          i32.const 184
          i32.add
          local.set 14
          local.get 3
          i32.const 152
          i32.add
          local.set 13
          local.get 0
          i32.load
          local.set 19
          loop  ;; label = @4
            local.get 15
            local.get 17
            i32.eq
            br_if 3 (;@1;)
            block  ;; label = @5
              local.get 19
              local.get 15
              i32.const 3
              i32.shl
              i32.add
              local.get 3
              i32.const 32
              i32.add
              local.get 3
              call $fn_2116
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              if  ;; label = @6
                local.get 3
                local.get 3
                i32.const 16
                i32.add
                local.get 3
                call $fn_2116
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 3
              v128.load64_zero offset=8
              v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
              f32x4.mul
              i32x4.trunc_sat_f32x4_s
              local.set 20
              local.get 3
              v128.load
              v128.const i32x4 0x42800000 0x42800000 0x42800000 0x42800000
              f32x4.mul
              i32x4.trunc_sat_f32x4_s
              local.set 21
              block (result i32)  ;; label = @6
                local.get 2
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                drop
                local.get 1
                v128.load align=4
                local.set 23
                local.get 3
                local.get 21
                v128.store32_lane offset=52 1
                local.get 3
                local.get 21
                v128.store32_lane offset=48 0
                local.get 3
                local.get 23
                i32.const 6
                i32x4.shl
                v128.store offset=64
                local.get 21
                i32x4.extract_lane 1
                local.set 0
                block  ;; label = @7
                  local.get 21
                  i32x4.extract_lane 0
                  local.tee 4
                  local.get 20
                  i32x4.extract_lane 0
                  local.tee 5
                  i32.le_s
                  if  ;; label = @8
                    local.get 5
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 5
                  i32.store offset=48
                end
                block  ;; label = @7
                  local.get 20
                  i32x4.extract_lane 1
                  local.tee 5
                  local.get 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 5
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 5
                  i32.store offset=52
                end
                local.get 3
                local.get 0
                i32.const -64
                i32.sub
                i32.store offset=60
                local.get 3
                local.get 4
                i32.const -64
                i32.sub
                i32.store offset=56
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=176 align=8
                local.get 3
                i32.const 176
                i32.add
                local.get 3
                i32.const 48
                i32.add
                local.get 3
                i32.const -64
                i32.sub
                call $fn_248
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 1
                  i32.load offset=16
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=56
                  local.tee 0
                  i64.extend_i32_s
                  local.get 3
                  i32.load offset=48
                  local.tee 4
                  i64.extend_i32_s
                  i64.sub
                  local.tee 28
                  i64.const 0
                  i64.le_s
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=60
                  local.tee 5
                  i64.extend_i32_s
                  local.get 3
                  i32.load offset=52
                  local.tee 7
                  i64.extend_i32_s
                  i64.sub
                  local.tee 29
                  i64.const 0
                  i64.le_s
                  br_if 0 (;@7;)
                  local.get 28
                  local.get 29
                  i64.or
                  i64.const 2147483647
                  i64.gt_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 3
                  i32.load offset=76
                  local.tee 9
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 3
                  i32.load offset=72
                  local.tee 5
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 3
                  i32.load offset=68
                  local.tee 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 3
                  i32.load offset=64
                  local.tee 7
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 5
                  i64.extend_i32_s
                  local.get 7
                  i64.extend_i32_s
                  i64.sub
                  local.tee 28
                  i64.const 0
                  i64.le_s
                  br_if 0 (;@7;)
                  local.get 9
                  i64.extend_i32_s
                  local.get 0
                  i64.extend_i32_s
                  i64.sub
                  local.tee 29
                  i64.const 0
                  i64.le_s
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 28
                  local.get 29
                  i64.or
                  i64.const 2147483648
                  i64.lt_u
                  br_if 1 (;@6;)
                  drop
                end
                local.get 3
                i32.const 80
                i32.add
                local.get 2
                local.get 1
                i32.const 0
                call $fn_3608
              end
              local.set 5
              local.get 20
              local.get 21
              i32x4.sub
              local.tee 23
              i32x4.abs
              local.tee 24
              i32x4.extract_lane 0
              local.get 24
              i32x4.extract_lane 1
              i32.gt_u
              if  ;; label = @6
                local.get 21
                i32x4.extract_lane 0
                local.tee 4
                local.get 20
                i32x4.extract_lane 0
                local.tee 7
                local.get 4
                local.get 7
                i32.lt_s
                select
                local.tee 6
                i32.const 32
                i32.add
                i32.const 6
                i32.shr_s
                local.tee 0
                local.get 4
                local.get 7
                local.get 4
                local.get 7
                i32.gt_s
                local.tee 4
                select
                i32.const 32
                i32.add
                i32.const 6
                i32.shr_s
                local.tee 9
                i32.eq
                br_if 1 (;@5;)
                local.get 3
                i32.const 176
                i32.add
                local.get 5
                local.get 5
                i32.load
                i32.load offset=44
                call_indirect (type 2)
                local.get 20
                local.get 21
                local.get 4
                select
                i32x4.extract_lane 1
                i32.const 10
                i32.shl
                i64.const -2147483647
                i64.const 2147483647
                local.get 23
                i32x4.extract_lane 1
                i64.extend_i32_s
                i64.const 16
                i64.shl
                local.get 23
                i32x4.extract_lane 0
                i64.extend_i32_s
                i64.div_s
                local.tee 28
                local.get 28
                i64.const 2147483647
                i64.ge_s
                select
                local.tee 28
                local.get 28
                i64.const -2147483647
                i64.le_s
                select
                i32.wrap_i64
                local.tee 7
                i32.const 32
                local.get 6
                i32.sub
                i32.const 63
                i32.and
                i32.mul
                i32.const 6
                i32.shr_s
                i32.add
                local.set 4
                block  ;; label = @7
                  local.get 3
                  i32.load8_u offset=216
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    local.get 3
                    i64.load offset=176
                    i64.store offset=144
                    local.get 14
                    i32.load
                    local.tee 5
                    if  ;; label = @9
                      local.get 5
                      i32.const 1
                      i32.atomic.rmw.add
                      drop
                    end
                    local.get 13
                    local.get 5
                    i32.store
                    local.get 13
                    local.get 14
                    i64.load offset=4 align=4
                    i64.store offset=4 align=4
                    local.get 13
                    local.get 3
                    local.get 3
                    i64.load offset=196 align=4
                    i64.store offset=164 align=4
                    local.get 3
                    i64.load offset=208
                    local.set 28
                    local.get 13
                    i32.load offset=4
                    local.tee 5
                    i32.const 30
                    i32.ge_u
                    if  ;; label = @9
                      unreachable
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.const 2
                              i32.shl
                              i32.const 129996
                              i32.add
                              i32.load
                              i32.const 1
                              i32.sub
                              br_table 3 (;@10;) 2 (;@11;) 4 (;@9;) 1 (;@12;) 4 (;@9;) 4 (;@9;) 4 (;@9;) 0 (;@13;) 4 (;@9;)
                            end
                            local.get 3
                            i32.load offset=148
                            local.set 10
                            local.get 3
                            i32.load offset=144
                            local.set 6
                            local.get 9
                            local.get 0
                            i32.const 1
                            i32.add
                            local.tee 5
                            local.get 5
                            local.get 9
                            i32.lt_s
                            select
                            local.get 0
                            i32.sub
                            local.tee 11
                            i32.const 2
                            i32.ge_u
                            if  ;; label = @13
                              local.get 0
                              i32x4.splat
                              v128.const i32x4 0x00000000 0x00000001 0x00000000 0x00000000
                              i32x4.add
                              local.set 21
                              local.get 0
                              local.get 11
                              i32.const -2
                              i32.and
                              local.tee 8
                              i32.add
                              local.set 0
                              local.get 4
                              i32x4.splat
                              local.get 7
                              i32x4.splat
                              v128.const i32x4 0x00000000 0xffffffff 0x00000000 0x00000000
                              v128.and
                              i32x4.add
                              local.set 20
                              local.get 4
                              local.get 7
                              local.get 8
                              i32.mul
                              i32.add
                              local.set 4
                              local.get 7
                              i32.const 1
                              i32.shl
                              i32x4.splat
                              local.set 23
                              local.get 10
                              i32x4.splat
                              local.set 24
                              i32.const 0
                              local.set 5
                              loop  ;; label = @14
                                local.get 6
                                local.get 20
                                i32.const 16
                                i32x4.shr_s
                                local.get 24
                                i32x4.mul
                                local.tee 22
                                i32x4.extract_lane 0
                                i32.add
                                local.get 21
                                i32.const 3
                                i32x4.shl
                                local.tee 25
                                i32x4.extract_lane 0
                                i32.add
                                local.get 28
                                i64.store
                                local.get 6
                                local.get 22
                                i32x4.extract_lane 1
                                i32.add
                                local.get 25
                                i32x4.extract_lane 1
                                i32.add
                                local.get 28
                                i64.store
                                local.get 21
                                v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                                i32x4.add
                                local.set 21
                                local.get 20
                                local.get 23
                                i32x4.add
                                local.set 20
                                local.get 5
                                i32.const 2
                                i32.add
                                local.tee 5
                                local.get 8
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              local.get 8
                              local.get 11
                              i32.eq
                              br_if 4 (;@9;)
                            end
                            loop  ;; label = @13
                              local.get 6
                              local.get 4
                              i32.const 16
                              i32.shr_s
                              local.get 10
                              i32.mul
                              i32.add
                              local.get 0
                              i32.const 3
                              i32.shl
                              i32.add
                              local.get 28
                              i64.store
                              local.get 4
                              local.get 7
                              i32.add
                              local.set 4
                              local.get 0
                              i32.const 1
                              i32.add
                              local.tee 0
                              local.get 9
                              i32.lt_s
                              br_if 0 (;@13;)
                            end
                            br 3 (;@9;)
                          end
                          local.get 28
                          i32.wrap_i64
                          local.set 6
                          local.get 3
                          i32.load offset=148
                          local.set 11
                          local.get 3
                          i32.load offset=144
                          local.set 8
                          local.get 9
                          local.get 0
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 5
                          local.get 9
                          i32.lt_s
                          select
                          local.get 0
                          i32.sub
                          local.tee 12
                          i32.const 4
                          i32.ge_u
                          if  ;; label = @12
                            local.get 0
                            i32x4.splat
                            v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                            i32x4.add
                            local.set 21
                            local.get 0
                            local.get 12
                            i32.const -4
                            i32.and
                            local.tee 10
                            i32.add
                            local.set 0
                            local.get 4
                            i32x4.splat
                            local.get 7
                            i32x4.splat
                            v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                            i32x4.mul
                            i32x4.add
                            local.set 20
                            local.get 4
                            local.get 7
                            local.get 10
                            i32.mul
                            i32.add
                            local.set 4
                            local.get 7
                            i32.const 2
                            i32.shl
                            i32x4.splat
                            local.set 22
                            local.get 11
                            i32x4.splat
                            local.set 25
                            i32.const 0
                            local.set 5
                            loop  ;; label = @13
                              local.get 8
                              local.get 20
                              i32.const 16
                              i32x4.shr_s
                              local.get 25
                              i32x4.mul
                              local.tee 23
                              i32x4.extract_lane 0
                              i32.add
                              local.get 21
                              i32.const 2
                              i32x4.shl
                              local.tee 24
                              i32x4.extract_lane 0
                              i32.add
                              local.get 6
                              i32.store
                              local.get 8
                              local.get 23
                              i32x4.extract_lane 1
                              i32.add
                              local.get 24
                              i32x4.extract_lane 1
                              i32.add
                              local.get 6
                              i32.store
                              local.get 8
                              local.get 23
                              i32x4.extract_lane 2
                              i32.add
                              local.get 24
                              i32x4.extract_lane 2
                              i32.add
                              local.get 6
                              i32.store
                              local.get 8
                              local.get 23
                              i32x4.extract_lane 3
                              i32.add
                              local.get 24
                              i32x4.extract_lane 3
                              i32.add
                              local.get 6
                              i32.store
                              local.get 21
                              v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                              i32x4.add
                              local.set 21
                              local.get 20
                              local.get 22
                              i32x4.add
                              local.set 20
                              local.get 5
                              i32.const 4
                              i32.add
                              local.tee 5
                              local.get 10
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 10
                            local.get 12
                            i32.eq
                            br_if 3 (;@9;)
                          end
                          loop  ;; label = @12
                            local.get 8
                            local.get 4
                            i32.const 16
                            i32.shr_s
                            local.get 11
                            i32.mul
                            i32.add
                            local.get 0
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 6
                            i32.store
                            local.get 4
                            local.get 7
                            i32.add
                            local.set 4
                            local.get 0
                            i32.const 1
                            i32.add
                            local.tee 0
                            local.get 9
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                          br 2 (;@9;)
                        end
                        local.get 28
                        i32.wrap_i64
                        local.set 6
                        local.get 3
                        i32.load offset=148
                        local.set 11
                        local.get 3
                        i32.load offset=144
                        local.set 8
                        local.get 9
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 5
                        local.get 9
                        i32.lt_s
                        select
                        local.get 0
                        i32.sub
                        local.tee 12
                        i32.const 8
                        i32.ge_u
                        if  ;; label = @11
                          local.get 0
                          i32x4.splat
                          local.tee 20
                          v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                          i32x4.add
                          local.set 21
                          local.get 20
                          v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                          i32x4.add
                          local.set 20
                          local.get 0
                          local.get 12
                          i32.const -8
                          i32.and
                          local.tee 10
                          i32.add
                          local.set 0
                          local.get 4
                          i32x4.splat
                          local.tee 24
                          local.get 7
                          i32x4.splat
                          local.tee 22
                          v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                          i32x4.mul
                          i32x4.add
                          local.set 23
                          local.get 24
                          local.get 22
                          v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                          i32x4.mul
                          i32x4.add
                          local.set 24
                          local.get 4
                          local.get 7
                          local.get 10
                          i32.mul
                          i32.add
                          local.set 4
                          local.get 7
                          i32.const 3
                          i32.shl
                          i32x4.splat
                          local.set 26
                          local.get 11
                          i32x4.splat
                          local.set 27
                          i32.const 0
                          local.set 5
                          loop  ;; label = @12
                            local.get 8
                            local.get 24
                            i32.const 16
                            i32x4.shr_s
                            local.get 27
                            i32x4.mul
                            local.tee 22
                            i32x4.extract_lane 0
                            i32.add
                            local.get 20
                            i32.const 1
                            i32x4.shl
                            local.tee 25
                            i32x4.extract_lane 0
                            i32.add
                            local.get 6
                            i32.store16
                            local.get 8
                            local.get 22
                            i32x4.extract_lane 1
                            i32.add
                            local.get 25
                            i32x4.extract_lane 1
                            i32.add
                            local.get 6
                            i32.store16
                            local.get 8
                            local.get 22
                            i32x4.extract_lane 2
                            i32.add
                            local.get 25
                            i32x4.extract_lane 2
                            i32.add
                            local.get 6
                            i32.store16
                            local.get 8
                            local.get 22
                            i32x4.extract_lane 3
                            i32.add
                            local.get 25
                            i32x4.extract_lane 3
                            i32.add
                            local.get 6
                            i32.store16
                            local.get 8
                            local.get 23
                            i32.const 16
                            i32x4.shr_s
                            local.get 27
                            i32x4.mul
                            local.tee 22
                            i32x4.extract_lane 0
                            i32.add
                            local.get 21
                            i32.const 1
                            i32x4.shl
                            local.tee 25
                            i32x4.extract_lane 0
                            i32.add
                            local.get 6
                            i32.store16
                            local.get 8
                            local.get 22
                            i32x4.extract_lane 1
                            i32.add
                            local.get 25
                            i32x4.extract_lane 1
                            i32.add
                            local.get 6
                            i32.store16
                            local.get 8
                            local.get 22
                            i32x4.extract_lane 2
                            i32.add
                            local.get 25
                            i32x4.extract_lane 2
                            i32.add
                            local.get 6
                            i32.store16
                            local.get 8
                            local.get 22
                            i32x4.extract_lane 3
                            i32.add
                            local.get 25
                            i32x4.extract_lane 3
                            i32.add
                            local.get 6
                            i32.store16
                            local.get 20
                            v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                            i32x4.add
                            local.set 20
                            local.get 24
                            local.get 26
                            i32x4.add
                            local.set 24
                            local.get 21
                            v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                            i32x4.add
                            local.set 21
                            local.get 23
                            local.get 26
                            i32x4.add
                            local.set 23
                            local.get 5
                            i32.const 8
                            i32.add
                            local.tee 5
                            local.get 10
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 10
                          local.get 12
                          i32.eq
                          br_if 2 (;@9;)
                        end
                        loop  ;; label = @11
                          local.get 8
                          local.get 4
                          i32.const 16
                          i32.shr_s
                          local.get 11
                          i32.mul
                          i32.add
                          local.get 0
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 6
                          i32.store16
                          local.get 4
                          local.get 7
                          i32.add
                          local.set 4
                          local.get 0
                          i32.const 1
                          i32.add
                          local.tee 0
                          local.get 9
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      local.get 28
                      i32.wrap_i64
                      local.set 5
                      loop  ;; label = @10
                        local.get 3
                        i32.load offset=144
                        local.get 3
                        i32.load offset=148
                        local.get 4
                        i32.const 16
                        i32.shr_s
                        i32.mul
                        i32.add
                        local.get 0
                        i32.add
                        local.get 5
                        i32.store8
                        local.get 4
                        local.get 7
                        i32.add
                        local.set 4
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 9
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                    end
                    call $fn_211
                    drop
                    br 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 5
                    local.get 0
                    local.get 4
                    i32.const 16
                    i32.shr_s
                    i32.const 1
                    local.get 5
                    i32.load
                    i32.load offset=8
                    call_indirect (type 6)
                    local.get 4
                    local.get 7
                    i32.add
                    local.set 4
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 0
                    local.get 9
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.load8_u offset=216
                i32.const 1
                i32.ne
                br_if 1 (;@5;)
                local.get 14
                call $fn_211
                drop
                br 1 (;@5;)
              end
              local.get 21
              i32x4.extract_lane 1
              local.tee 4
              local.get 20
              i32x4.extract_lane 1
              local.tee 7
              local.get 4
              local.get 7
              i32.lt_s
              select
              local.tee 6
              i32.const 32
              i32.add
              i32.const 6
              i32.shr_s
              local.tee 0
              local.get 4
              local.get 7
              local.get 4
              local.get 7
              i32.gt_s
              local.tee 4
              select
              i32.const 32
              i32.add
              i32.const 6
              i32.shr_s
              local.tee 9
              i32.eq
              br_if 0 (;@5;)
              local.get 3
              i32.const 176
              i32.add
              local.get 5
              local.get 5
              i32.load
              i32.load offset=44
              call_indirect (type 2)
              local.get 20
              local.get 21
              local.get 4
              select
              i32x4.extract_lane 0
              i32.const 10
              i32.shl
              i64.const -2147483647
              i64.const 2147483647
              local.get 23
              i32x4.extract_lane 0
              i64.extend_i32_s
              i64.const 16
              i64.shl
              local.get 23
              i32x4.extract_lane 1
              i64.extend_i32_s
              i64.div_s
              local.tee 28
              local.get 28
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 28
              local.get 28
              i64.const -2147483647
              i64.le_s
              select
              i32.wrap_i64
              local.tee 7
              i32.const 32
              local.get 6
              i32.sub
              i32.const 63
              i32.and
              i32.mul
              i32.const 6
              i32.shr_s
              i32.add
              local.set 4
              block  ;; label = @6
                local.get 3
                i32.load8_u offset=216
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 3
                  local.get 3
                  i64.load offset=176
                  i64.store offset=144
                  local.get 14
                  i32.load
                  local.tee 5
                  if  ;; label = @8
                    local.get 5
                    i32.const 1
                    i32.atomic.rmw.add
                    drop
                  end
                  local.get 13
                  local.get 5
                  i32.store
                  local.get 13
                  local.get 14
                  i64.load offset=4 align=4
                  i64.store offset=4 align=4
                  local.get 13
                  local.get 3
                  local.get 3
                  i64.load offset=196 align=4
                  i64.store offset=164 align=4
                  local.get 3
                  i64.load offset=208
                  local.set 28
                  local.get 13
                  i32.load offset=4
                  local.tee 5
                  i32.const 30
                  i32.ge_u
                  if  ;; label = @8
                    unreachable
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 5
                            i32.const 2
                            i32.shl
                            i32.const 129996
                            i32.add
                            i32.load
                            i32.const 1
                            i32.sub
                            br_table 3 (;@9;) 2 (;@10;) 4 (;@8;) 1 (;@11;) 4 (;@8;) 4 (;@8;) 4 (;@8;) 0 (;@12;) 4 (;@8;)
                          end
                          local.get 3
                          i32.load offset=148
                          local.set 10
                          local.get 3
                          i32.load offset=144
                          local.set 6
                          local.get 9
                          local.get 0
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 5
                          local.get 9
                          i32.lt_s
                          select
                          local.get 0
                          i32.sub
                          local.tee 11
                          i32.const 2
                          i32.ge_u
                          if  ;; label = @12
                            local.get 0
                            i32x4.splat
                            v128.const i32x4 0x00000000 0x00000001 0x00000000 0x00000000
                            i32x4.add
                            local.set 21
                            local.get 0
                            local.get 11
                            i32.const -2
                            i32.and
                            local.tee 8
                            i32.add
                            local.set 0
                            local.get 4
                            i32x4.splat
                            local.get 7
                            i32x4.splat
                            v128.const i32x4 0x00000000 0xffffffff 0x00000000 0x00000000
                            v128.and
                            i32x4.add
                            local.set 20
                            local.get 4
                            local.get 7
                            local.get 8
                            i32.mul
                            i32.add
                            local.set 4
                            local.get 7
                            i32.const 1
                            i32.shl
                            i32x4.splat
                            local.set 23
                            local.get 10
                            i32x4.splat
                            local.set 24
                            i32.const 0
                            local.set 5
                            loop  ;; label = @13
                              local.get 6
                              local.get 21
                              local.get 24
                              i32x4.mul
                              local.tee 22
                              i32x4.extract_lane 0
                              i32.add
                              local.get 20
                              i32.const 13
                              i32x4.shr_s
                              v128.const i32x4 0xfffffff8 0xfffffff8 0xfffffff8 0xfffffff8
                              v128.and
                              local.tee 25
                              i32x4.extract_lane 0
                              i32.add
                              local.get 28
                              i64.store
                              local.get 6
                              local.get 22
                              i32x4.extract_lane 1
                              i32.add
                              local.get 25
                              i32x4.extract_lane 1
                              i32.add
                              local.get 28
                              i64.store
                              local.get 21
                              v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
                              i32x4.add
                              local.set 21
                              local.get 20
                              local.get 23
                              i32x4.add
                              local.set 20
                              local.get 5
                              i32.const 2
                              i32.add
                              local.tee 5
                              local.get 8
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 8
                            local.get 11
                            i32.eq
                            br_if 4 (;@8;)
                          end
                          loop  ;; label = @12
                            local.get 6
                            local.get 0
                            local.get 10
                            i32.mul
                            i32.add
                            local.get 4
                            i32.const 13
                            i32.shr_s
                            i32.const -8
                            i32.and
                            i32.add
                            local.get 28
                            i64.store
                            local.get 4
                            local.get 7
                            i32.add
                            local.set 4
                            local.get 0
                            i32.const 1
                            i32.add
                            local.tee 0
                            local.get 9
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                          br 3 (;@8;)
                        end
                        local.get 28
                        i32.wrap_i64
                        local.set 6
                        local.get 3
                        i32.load offset=148
                        local.set 11
                        local.get 3
                        i32.load offset=144
                        local.set 8
                        local.get 9
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 5
                        local.get 9
                        i32.lt_s
                        select
                        local.get 0
                        i32.sub
                        local.tee 12
                        i32.const 4
                        i32.ge_u
                        if  ;; label = @11
                          local.get 0
                          i32x4.splat
                          v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                          i32x4.add
                          local.set 21
                          local.get 0
                          local.get 12
                          i32.const -4
                          i32.and
                          local.tee 10
                          i32.add
                          local.set 0
                          local.get 4
                          i32x4.splat
                          local.get 7
                          i32x4.splat
                          v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                          i32x4.mul
                          i32x4.add
                          local.set 20
                          local.get 4
                          local.get 7
                          local.get 10
                          i32.mul
                          i32.add
                          local.set 4
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32x4.splat
                          local.set 22
                          local.get 11
                          i32x4.splat
                          local.set 25
                          i32.const 0
                          local.set 5
                          loop  ;; label = @12
                            local.get 8
                            local.get 21
                            local.get 25
                            i32x4.mul
                            local.tee 23
                            i32x4.extract_lane 0
                            i32.add
                            local.get 20
                            i32.const 14
                            i32x4.shr_s
                            v128.const i32x4 0xfffffffc 0xfffffffc 0xfffffffc 0xfffffffc
                            v128.and
                            local.tee 24
                            i32x4.extract_lane 0
                            i32.add
                            local.get 6
                            i32.store
                            local.get 8
                            local.get 23
                            i32x4.extract_lane 1
                            i32.add
                            local.get 24
                            i32x4.extract_lane 1
                            i32.add
                            local.get 6
                            i32.store
                            local.get 8
                            local.get 23
                            i32x4.extract_lane 2
                            i32.add
                            local.get 24
                            i32x4.extract_lane 2
                            i32.add
                            local.get 6
                            i32.store
                            local.get 8
                            local.get 23
                            i32x4.extract_lane 3
                            i32.add
                            local.get 24
                            i32x4.extract_lane 3
                            i32.add
                            local.get 6
                            i32.store
                            local.get 21
                            v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                            i32x4.add
                            local.set 21
                            local.get 20
                            local.get 22
                            i32x4.add
                            local.set 20
                            local.get 5
                            i32.const 4
                            i32.add
                            local.tee 5
                            local.get 10
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 10
                          local.get 12
                          i32.eq
                          br_if 3 (;@8;)
                        end
                        loop  ;; label = @11
                          local.get 8
                          local.get 0
                          local.get 11
                          i32.mul
                          i32.add
                          local.get 4
                          i32.const 14
                          i32.shr_s
                          i32.const -4
                          i32.and
                          i32.add
                          local.get 6
                          i32.store
                          local.get 4
                          local.get 7
                          i32.add
                          local.set 4
                          local.get 0
                          i32.const 1
                          i32.add
                          local.tee 0
                          local.get 9
                          i32.lt_s
                          br_if 0 (;@11;)
                        end
                        br 2 (;@8;)
                      end
                      local.get 28
                      i32.wrap_i64
                      local.set 6
                      local.get 3
                      i32.load offset=148
                      local.set 11
                      local.get 3
                      i32.load offset=144
                      local.set 8
                      local.get 9
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 5
                      local.get 9
                      i32.lt_s
                      select
                      local.get 0
                      i32.sub
                      local.tee 12
                      i32.const 8
                      i32.ge_u
                      if  ;; label = @10
                        local.get 0
                        i32x4.splat
                        local.tee 20
                        v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                        i32x4.add
                        local.set 21
                        local.get 20
                        v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                        i32x4.add
                        local.set 20
                        local.get 0
                        local.get 12
                        i32.const -8
                        i32.and
                        local.tee 10
                        i32.add
                        local.set 0
                        local.get 4
                        i32x4.splat
                        local.tee 24
                        local.get 7
                        i32x4.splat
                        local.tee 22
                        v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                        i32x4.mul
                        i32x4.add
                        local.set 23
                        local.get 24
                        local.get 22
                        v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                        i32x4.mul
                        i32x4.add
                        local.set 24
                        local.get 4
                        local.get 7
                        local.get 10
                        i32.mul
                        i32.add
                        local.set 4
                        local.get 7
                        i32.const 3
                        i32.shl
                        i32x4.splat
                        local.set 26
                        local.get 11
                        i32x4.splat
                        local.set 27
                        i32.const 0
                        local.set 5
                        loop  ;; label = @11
                          local.get 8
                          local.get 20
                          local.get 27
                          i32x4.mul
                          local.tee 22
                          i32x4.extract_lane 0
                          i32.add
                          local.get 24
                          i32.const 15
                          i32x4.shr_s
                          v128.const i32x4 0xfffffffe 0xfffffffe 0xfffffffe 0xfffffffe
                          v128.and
                          local.tee 25
                          i32x4.extract_lane 0
                          i32.add
                          local.get 6
                          i32.store16
                          local.get 8
                          local.get 22
                          i32x4.extract_lane 1
                          i32.add
                          local.get 25
                          i32x4.extract_lane 1
                          i32.add
                          local.get 6
                          i32.store16
                          local.get 8
                          local.get 22
                          i32x4.extract_lane 2
                          i32.add
                          local.get 25
                          i32x4.extract_lane 2
                          i32.add
                          local.get 6
                          i32.store16
                          local.get 8
                          local.get 22
                          i32x4.extract_lane 3
                          i32.add
                          local.get 25
                          i32x4.extract_lane 3
                          i32.add
                          local.get 6
                          i32.store16
                          local.get 8
                          local.get 21
                          local.get 27
                          i32x4.mul
                          local.tee 22
                          i32x4.extract_lane 0
                          i32.add
                          local.get 23
                          i32.const 15
                          i32x4.shr_s
                          v128.const i32x4 0xfffffffe 0xfffffffe 0xfffffffe 0xfffffffe
                          v128.and
                          local.tee 25
                          i32x4.extract_lane 0
                          i32.add
                          local.get 6
                          i32.store16
                          local.get 8
                          local.get 22
                          i32x4.extract_lane 1
                          i32.add
                          local.get 25
                          i32x4.extract_lane 1
                          i32.add
                          local.get 6
                          i32.store16
                          local.get 8
                          local.get 22
                          i32x4.extract_lane 2
                          i32.add
                          local.get 25
                          i32x4.extract_lane 2
                          i32.add
                          local.get 6
                          i32.store16
                          local.get 8
                          local.get 22
                          i32x4.extract_lane 3
                          i32.add
                          local.get 25
                          i32x4.extract_lane 3
                          i32.add
                          local.get 6
                          i32.store16
                          local.get 20
                          v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                          i32x4.add
                          local.set 20
                          local.get 24
                          local.get 26
                          i32x4.add
                          local.set 24
                          local.get 21
                          v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                          i32x4.add
                          local.set 21
                          local.get 23
                          local.get 26
                          i32x4.add
                          local.set 23
                          local.get 5
                          i32.const 8
                          i32.add
                          local.tee 5
                          local.get 10
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 10
                        local.get 12
                        i32.eq
                        br_if 2 (;@8;)
                      end
                      loop  ;; label = @10
                        local.get 8
                        local.get 0
                        local.get 11
                        i32.mul
                        i32.add
                        local.get 4
                        i32.const 15
                        i32.shr_s
                        i32.const -2
                        i32.and
                        i32.add
                        local.get 6
                        i32.store16
                        local.get 4
                        local.get 7
                        i32.add
                        local.set 4
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 0
                        local.get 9
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 28
                    i32.wrap_i64
                    local.set 5
                    loop  ;; label = @9
                      local.get 3
                      i32.load offset=144
                      local.get 3
                      i32.load offset=148
                      local.get 0
                      i32.mul
                      i32.add
                      local.get 4
                      i32.const 16
                      i32.shr_s
                      i32.add
                      local.get 5
                      i32.store8
                      local.get 4
                      local.get 7
                      i32.add
                      local.set 4
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 0
                      local.get 9
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  call $fn_211
                  drop
                  br 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 5
                  local.get 4
                  i32.const 16
                  i32.shr_s
                  local.get 0
                  i32.const 1
                  local.get 5
                  i32.load
                  i32.load offset=8
                  call_indirect (type 6)
                  local.get 4
                  local.get 7
                  i32.add
                  local.set 4
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 9
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              i32.load8_u offset=216
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 14
              call $fn_211
              drop
            end
            local.get 15
            i32.const 1
            i32.add
            local.tee 15
            local.get 18
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 124
        i32.add
        call $fn_410
        drop
        local.get 3
        i32.const 92
        i32.add
        call $fn_410
        drop
        local.get 3
        i32.const 80
        i32.add
        call $fn_410
        drop
      end
      local.get 3
      i32.const 224
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 3559
  ;; Public source: SkScan::FillIRect(SkIRect const&, SkRasterClip const&, SkBlitter*) | src/core/SkScan.cpp | match: close
  (func $fn_3559 (type 4) (param i32 i32 i32)
    (local i32 i64 i64)
    global.get 0
    i32.const 1120
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=41
      br_if 0 (;@1;)
      local.get 0
      i64.load32_s offset=8
      local.get 0
      i64.load32_s
      i64.sub
      local.tee 4
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 0
      i64.load32_s offset=12
      local.get 0
      i64.load32_s offset=4
      i64.sub
      local.tee 5
      i64.const 0
      i64.le_s
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      i64.or
      i64.const 2147483647
      i64.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=40
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_1802
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      local.get 1
      local.get 2
      call $fn_1244
      local.tee 0
      i32.load offset=1112
      local.get 0
      i32.load offset=1116
      call $fn_1802
      local.get 0
      i32.const 24
      i32.add
      call $fn_654
      drop
      local.get 0
      call $via_picture_recorder_finish_368
    end
    local.get 3
    i32.const 1120
    i32.add
    global.set 0)
  ;; Function 3560
  ;; Public source: SkStrokeRec::getInflationRadius() const | src/core/SkStrokeRec.cpp | match: exact
  (func $fn_3560 (type 24) (param i32) (result f32)
    (local f32)
    block (result f32)  ;; label = @1
      f32.const 0x0p+0 (;=0;)
      local.get 0
      f32.load offset=4
      local.tee 1
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      drop
      f32.const 0x1p+0 (;=1;)
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      drop
      local.get 1
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      f32.const 0x1.6a09e6p+0 (;=1.41421;)
      f32.const 0x1p+0 (;=1;)
      local.get 0
      f32.load offset=8
      local.tee 1
      f32.const 0x1p+0 (;=1;)
      local.get 1
      f32.const 0x1p+0 (;=1;)
      f32.gt
      select
      local.get 0
      i32.load offset=12
      local.tee 0
      i32.const 16711680
      i32.and
      select
      local.tee 1
      local.get 1
      f32.const 0x1.6a09e6p+0 (;=1.41421;)
      f32.lt
      select
      local.get 1
      local.get 0
      i32.const 65535
      i32.and
      i32.const 2
      i32.eq
      select
      f32.mul
    end)
  ;; Function 3561
  ;; Public source: SkPathStroker::strokeCloseEnough(SkSpan<SkPoint const, 3ul>, SkSpan<SkPoint const, 2ul>, SkQuadConstruct*) const | src/core/SkStroke.cpp | match: exact
  (func $fn_3561 (type 8) (param i32 i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 14
    global.set 0
    local.get 14
    i32.const 16
    i32.add
    local.get 1
    f32.const 0x1p-1 (;=0.5;)
    call $fn_1907
    block  ;; label = @1
      local.get 2
      f32.load
      local.tee 4
      local.get 14
      f32.load offset=16
      f32.sub
      local.tee 6
      local.get 6
      f32.mul
      local.get 2
      f32.load offset=4
      local.tee 6
      local.get 14
      f32.load offset=20
      f32.sub
      local.tee 7
      local.get 7
      f32.mul
      f32.add
      local.get 0
      f32.load offset=12
      local.tee 7
      local.get 7
      f32.mul
      f32.le
      if  ;; label = @2
        local.get 14
        local.get 3
        f32.load offset=8
        local.tee 5
        local.get 3
        f32.load
        f32.sub
        local.tee 4
        f32.store offset=24
        local.get 14
        local.get 3
        f32.load offset=12
        local.tee 8
        local.get 3
        f32.load offset=4
        f32.sub
        local.tee 6
        f32.store offset=28
        block  ;; label = @3
          local.get 4
          local.get 4
          f32.mul
          local.get 6
          local.get 6
          f32.mul
          f32.add
          local.tee 7
          local.get 5
          local.get 3
          f32.load offset=16
          f32.sub
          local.tee 5
          local.get 5
          f32.mul
          local.get 8
          local.get 3
          f32.load offset=20
          f32.sub
          local.tee 8
          local.get 8
          f32.mul
          f32.add
          local.tee 9
          f32.gt
          i32.eqz
          if  ;; label = @4
            local.get 8
            local.set 6
            local.get 5
            local.set 4
            local.get 9
            local.set 7
            br 1 (;@3;)
          end
          local.get 14
          local.get 8
          f32.store offset=28
          local.get 14
          local.get 5
          f32.store offset=24
        end
        local.get 14
        i32.const 24
        i32.add
        local.get 7
        call $fn_636
        i32.eqz
        if  ;; label = @3
          i32.const 2
          local.set 15
          br 2 (;@1;)
        end
        i32.const 0
        i32.const 2
        local.get 4
        local.get 14
        f32.load offset=24
        f32.mul
        local.get 6
        local.get 14
        f32.load offset=28
        f32.mul
        f32.add
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        local.set 15
        br 1 (;@1;)
      end
      local.get 7
      local.get 4
      f32.add
      local.get 1
      f32.load offset=16
      local.tee 5
      local.get 1
      f32.load offset=8
      local.tee 8
      local.get 1
      f32.load
      local.tee 9
      local.get 8
      local.get 9
      f32.lt
      select
      local.tee 10
      local.get 5
      local.get 10
      f32.lt
      select
      f32.lt
      br_if 0 (;@1;)
      local.get 4
      local.get 7
      f32.sub
      local.get 5
      local.get 8
      local.get 9
      local.get 8
      local.get 9
      f32.gt
      select
      local.tee 10
      local.get 5
      local.get 10
      f32.gt
      select
      f32.gt
      br_if 0 (;@1;)
      local.get 7
      local.get 6
      f32.add
      local.get 1
      f32.load offset=20
      local.tee 10
      local.get 1
      f32.load offset=12
      local.tee 11
      local.get 1
      f32.load offset=4
      local.tee 12
      local.get 11
      local.get 12
      f32.lt
      select
      local.tee 13
      local.get 10
      local.get 13
      f32.lt
      select
      f32.lt
      br_if 0 (;@1;)
      local.get 6
      local.get 7
      f32.sub
      local.get 10
      local.get 11
      local.get 12
      local.get 11
      local.get 12
      f32.gt
      select
      local.tee 7
      local.get 7
      local.get 10
      f32.lt
      select
      f32.gt
      br_if 0 (;@1;)
      local.get 2
      f32.load offset=8
      local.get 4
      f32.sub
      local.tee 7
      local.get 10
      local.get 6
      f32.sub
      f32.mul
      local.get 5
      local.get 4
      f32.sub
      local.get 2
      f32.load offset=12
      local.get 6
      f32.sub
      local.tee 5
      f32.mul
      f32.sub
      local.get 7
      local.get 12
      local.get 6
      f32.sub
      f32.mul
      local.get 9
      local.get 4
      f32.sub
      local.get 5
      f32.mul
      f32.sub
      local.tee 9
      local.get 7
      local.get 11
      local.get 6
      f32.sub
      f32.mul
      local.get 8
      local.get 4
      f32.sub
      local.get 5
      f32.mul
      f32.sub
      local.tee 4
      local.get 4
      f32.add
      f32.sub
      f32.add
      local.get 4
      local.get 9
      f32.sub
      local.tee 4
      local.get 4
      f32.add
      local.get 9
      local.get 14
      i32.const 8
      i32.add
      call $fn_711
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 14
      local.get 1
      local.get 14
      f32.load offset=8
      call $fn_1907
      local.get 2
      v128.load64_zero align=4
      local.get 14
      v128.load64_zero
      f32x4.sub
      local.tee 16
      local.get 16
      f32x4.mul
      local.tee 16
      f32x4.extract_lane 0
      local.get 16
      f32x4.extract_lane 1
      f32.add
      local.get 0
      f32.load offset=12
      f32.const 0x1p+0 (;=1;)
      local.get 14
      f32.load offset=8
      f32.const -0x1p-1 (;=-0.5;)
      f32.add
      f32.abs
      local.tee 4
      local.get 4
      f32.add
      f32.sub
      f32.mul
      local.tee 4
      local.get 4
      f32.mul
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 14
      local.get 3
      f32.load offset=8
      local.tee 5
      local.get 3
      f32.load
      f32.sub
      local.tee 4
      f32.store offset=24
      local.get 14
      local.get 3
      f32.load offset=12
      local.tee 8
      local.get 3
      f32.load offset=4
      f32.sub
      local.tee 6
      f32.store offset=28
      block  ;; label = @2
        local.get 4
        local.get 4
        f32.mul
        local.get 6
        local.get 6
        f32.mul
        f32.add
        local.tee 7
        local.get 5
        local.get 3
        f32.load offset=16
        f32.sub
        local.tee 5
        local.get 5
        f32.mul
        local.get 8
        local.get 3
        f32.load offset=20
        f32.sub
        local.tee 8
        local.get 8
        f32.mul
        f32.add
        local.tee 9
        f32.gt
        i32.eqz
        if  ;; label = @3
          local.get 8
          local.set 6
          local.get 5
          local.set 4
          local.get 9
          local.set 7
          br 1 (;@2;)
        end
        local.get 14
        local.get 8
        f32.store offset=28
        local.get 14
        local.get 5
        f32.store offset=24
      end
      local.get 14
      i32.const 24
      i32.add
      local.get 7
      call $fn_636
      i32.eqz
      if  ;; label = @2
        i32.const 2
        local.set 15
        br 1 (;@1;)
      end
      i32.const 0
      i32.const 2
      local.get 4
      local.get 14
      f32.load offset=24
      f32.mul
      local.get 6
      local.get 14
      f32.load offset=28
      f32.mul
      f32.add
      f32.const 0x0p+0 (;=0;)
      f32.gt
      select
      local.set 15
    end
    local.get 14
    i32.const 32
    i32.add
    global.set 0
    local.get 15)
  ;; Function 3562
  (func $fn_3562 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=80
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 0
          i32.const 504
          i32.add
          local.tee 1
          local.get 0
          i32.const 96
          i32.add
          local.tee 4
          local.get 0
          i32.const 44
          i32.add
          local.get 0
          i32.const 60
          i32.add
          local.get 0
          i32.const 36
          i32.add
          local.get 0
          f32.load
          local.get 0
          f32.load offset=4
          local.get 0
          i32.load8_u offset=84
          local.get 2
          local.get 0
          i32.load offset=92
          call_indirect (type 85)
          local.get 1
          call $fn_725
          local.get 0
          i32.load8_u offset=85
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.const 24
            i32.add
            local.get 4
            call $fn_1541
            local.get 3
            i32.load8_u offset=40
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              f32.load offset=32
              local.set 7
              local.get 3
              f32.load offset=28
              local.set 8
              local.get 3
              f32.load offset=24
              local.set 9
              local.get 3
              f32.load offset=36
              local.set 6
            end
            local.get 3
            i32.const 24
            i32.add
            local.get 1
            call $fn_1541
            local.get 3
            i32.load8_u offset=40
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            f32.load offset=24
            local.tee 10
            local.get 3
            f32.load offset=32
            local.tee 11
            f32.lt
            i32.eqz
            br_if 2 (;@2;)
            local.get 3
            f32.load offset=28
            local.tee 12
            local.get 3
            f32.load offset=36
            local.tee 13
            f32.lt
            i32.eqz
            br_if 2 (;@2;)
            local.get 7
            local.get 11
            f32.ge
            i32.eqz
            br_if 2 (;@2;)
            local.get 7
            local.get 9
            f32.gt
            i32.eqz
            br_if 2 (;@2;)
            local.get 6
            local.get 8
            f32.gt
            i32.eqz
            br_if 2 (;@2;)
            local.get 9
            local.get 10
            f32.le
            i32.eqz
            br_if 2 (;@2;)
            local.get 8
            local.get 12
            f32.le
            i32.eqz
            br_if 2 (;@2;)
            local.get 6
            local.get 13
            f32.ge
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            local.get 4
            call $fn_3502
            br 2 (;@2;)
          end
          local.get 3
          i32.const 24
          i32.add
          local.get 4
          call $fn_2075
          local.get 3
          i32.load8_u offset=32
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          local.get 3
          i64.load offset=24
          local.tee 14
          i64.store offset=16
          local.get 3
          local.get 14
          i64.store
          local.get 1
          local.get 3
          call $fn_463
          local.get 3
          i32.const 8
          i32.add
          local.tee 2
          local.get 4
          i32.const 0
          call $fn_391
          local.get 1
          local.get 2
          call $fn_3473
          local.get 2
          call $fn_217
          drop
          local.get 1
          call $fn_725
          br 1 (;@2;)
        end
        local.get 3
        i32.const 24
        i32.add
        local.tee 4
        local.get 0
        i32.const 96
        i32.add
        local.tee 5
        call $fn_2075
        local.get 3
        i32.load8_u offset=32
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.const 504
        i32.add
        local.tee 1
        local.get 0
        i32.const 60
        i32.add
        local.get 0
        i32.const 28
        i32.add
        local.get 4
        local.get 2
        local.get 0
        i32.load offset=88
        call_indirect (type 9)
        local.get 3
        i32.const 8
        i32.add
        local.tee 2
        local.get 5
        i32.const 0
        call $fn_391
        local.get 1
        local.get 2
        call $fn_3473
        local.get 2
        call $fn_217
        drop
        local.get 0
        i32.load offset=88
        local.set 4
        local.get 3
        local.get 0
        f32.load offset=20
        f32.neg
        f32.store offset=8
        local.get 3
        local.get 0
        f32.load offset=24
        f32.neg
        f32.store offset=12
        local.get 1
        local.get 0
        i32.const 52
        i32.add
        local.get 2
        local.get 0
        i32.const 68
        i32.add
        local.get 0
        i32.load8_u offset=84
        local.get 4
        call_indirect (type 9)
        local.get 1
        call $fn_725
      end
      local.get 0
      i32.load offset=1216
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 24
      i32.add
      local.tee 1
      local.get 0
      i32.const 912
      i32.add
      i32.const 0
      call $fn_391
      local.get 0
      i32.const 504
      i32.add
      local.get 1
      i32.const 908636
      i32.const 0
      call $fn_927
      local.get 1
      call $fn_217
      drop
    end
    local.get 0
    i32.const 96
    i32.add
    call $fn_1048
    local.get 0
    i32.const -1
    i32.store offset=80
    local.get 0
    local.get 0
    i32.load offset=764
    i32.store offset=76
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 3563
  (func $fn_3563 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      br_if 0 (;@1;)
      local.get 4
      i32.const 12
      i32.add
      local.get 2
      local.get 0
      local.get 2
      i32.load
      i32.load offset=20
      call_indirect (type 4)
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.const 0
      i32.store offset=12
      local.get 1
      i32.const 17
      i32.const 4
      call $fn_261
      local.set 3
      local.get 1
      i32.load offset=4
      local.set 6
      local.get 1
      local.get 3
      i32.const 12
      i32.add
      i32.store offset=4
      local.get 1
      i32.const 1332
      local.get 3
      local.get 6
      i32.sub
      call $fn_262
      local.get 3
      i32.const 0
      i32.store offset=8
      local.get 3
      i64.const 0
      i64.store align=4
      local.get 0
      local.get 3
      i32.store offset=16
      local.get 2
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.store offset=4
        local.get 2
        i32.load offset=8
        i32.eqz
        if  ;; label = @3
          loop  ;; label = @4
            i32.const 937328
            i32.const 1
            i32.atomic.rmw.add
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 1
          i32.store offset=8
        end
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.const 1
        i32.store8 offset=8
        local.get 0
        i32.load offset=4
        i32.const 0
        i32.ne
        local.set 5
      end
      local.get 4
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
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 3564
  ;; Public source: SkEdgeClipper::appendVLine(float, float, float, bool)::$_0::operator()() const | src/core/SkEdgeClipper.cpp | match: likely
  (func $fn_3564 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 474
    i32.store offset=4
    local.get 0
    i32.const 32549
    i32.store offset=8
    local.get 0
    i32.const 43671
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 3565
  (func $fn_3565 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    if (result i32)  ;; label = @1
      i32.const 0
    else
      global.get 0
      i32.const 16
      i32.sub
      local.tee 3
      global.set 0
      local.get 3
      i32.const 0
      i32.store8 offset=12
      local.get 3
      i32.const 0
      i32.store8
      local.get 2
      local.get 0
      local.get 1
      local.get 3
      call $fn_5740
      local.get 3
      i32.load8_u offset=12
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        call $fn_217
        drop
      end
      local.get 3
      i32.const 16
      i32.add
      global.set 0
      local.get 0
      i32.load offset=12
      i32.load8_u offset=12
    end
    i32.const 1
    i32.and)
  ;; Function 3566
  ;; Public source: SkPicture::approximateBytesUsed() const | src/core/SkPicture.cpp | match: exact
  ;; Direct call path from pencil_picture_recorder_finish
  (func $via_picture_recorder_finish_3566 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=32
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 48
      return
    end
    local.get 0
    i32.load offset=28
    local.get 1
    i32.load offset=36
    i32.add
    i32.const 88
    i32.add
    local.set 1
    local.get 0
    i32.load offset=40
    local.tee 0
    if (result i32)  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=24
      call_indirect (type 1)
      local.get 1
      i32.add
    else
      local.get 1
    end)
  ;; Function 3567
  (func $fn_3567 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load
    local.set 2
    local.get 3
    i32.const 110
    i32.store offset=16
    local.get 3
    i64.const 8386662862485547891
    i64.store offset=8
    local.get 3
    local.get 2
    v128.load offset=12 align=4
    v128.store offset=20 align=4
    local.get 2
    call $via_picture_serialize_5784
    local.set 4
    local.get 1
    local.get 3
    i32.const 8
    i32.add
    i32.const 8
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 1
    local.get 3
    i32.load offset=16
    local.get 1
    i32.load
    i32.load offset=36
    call_indirect (type 2)
    local.get 1
    local.get 3
    i32.const 20
    i32.add
    local.get 1
    i32.load
    i32.load offset=88
    call_indirect (type 2)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 44
        i32.add
        local.get 0
        i32.load
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 4)
        local.get 3
        i32.load offset=44
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.tee 2
        i32.const 1
        i32.le_s
        if  ;; label = @3
          local.get 3
          i32.const 40
          i32.add
          call $fn_717
          local.get 3
          i32.load offset=40
          local.set 0
          block  ;; label = @4
            local.get 3
            i32.load offset=44
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load offset=4
            local.tee 5
            if  ;; label = @5
              local.get 2
              i32.load offset=12
              local.get 2
              i32.load offset=8
              local.get 5
              call_indirect (type 2)
            end
            local.get 2
            call $free
          end
          local.get 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=16
          local.set 2
        end
        local.get 1
        i32.const 0
        local.get 2
        i32.sub
        local.get 1
        i32.load
        i32.load offset=28
        call_indirect (type 2)
        local.get 1
        local.get 0
        i32.load offset=12
        local.get 2
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 4)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        local.tee 1
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          local.get 1
          call_indirect (type 2)
        end
        local.get 0
        call $free
        br 1 (;@1;)
      end
      local.get 1
      i32.const 1
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 2)
      local.get 4
      local.get 1
      call $fn_5810
    end
    local.get 4
    call $via_picture_serialize_1804
    call $free
    local.get 3
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 3568
  ;; Direct call path from pencil_picture_serialize
  ;; Direct callers in the API: pencil_picture_serialize
  (func $via_picture_serialize_3568 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 8
    global.set 0
    local.get 8
    i64.const 0
    i64.store offset=48
    local.get 8
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=8
    local.get 2
    if (result i32)  ;; label = @1
      local.get 8
      local.get 2
      v128.load offset=8 align=4
      v128.store offset=40 align=8
      local.get 8
      local.get 2
      i64.load align=4
      local.tee 18
      i64.store offset=32
      local.get 18
      i32.wrap_i64
    else
      i32.const 0
    end
    local.set 2
    local.get 8
    i32.const 110
    i32.store offset=8
    local.get 8
    i64.const 8386662862485547891
    i64.store
    local.get 8
    local.get 0
    v128.load offset=12 align=4
    v128.store offset=12 align=4
    local.get 1
    local.get 8
    i32.const 28
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        i32.const 60
        i32.add
        local.get 0
        local.get 8
        i32.load offset=36
        local.get 2
        call_indirect (type 4)
        local.get 8
        i32.load offset=60
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=16
            local.tee 5
            i32.const 1
            i32.gt_s
            br_if 0 (;@4;)
            local.get 8
            i32.const 56
            i32.add
            call $fn_717
            local.get 8
            i32.load offset=56
            local.set 2
            block  ;; label = @5
              local.get 8
              i32.load offset=60
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=4
              local.tee 6
              if  ;; label = @6
                local.get 5
                i32.load offset=12
                local.get 5
                i32.load offset=8
                local.get 6
                call_indirect (type 2)
              end
              local.get 5
              call $free
            end
            local.get 2
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            i32.load offset=16
            local.tee 5
            br_if 0 (;@4;)
            local.get 8
            i32.const 0
            i32.store8 offset=60
            local.get 1
            local.get 8
            i32.const 60
            i32.add
            i32.const 1
            local.get 1
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            drop
            br 1 (;@3;)
          end
          local.get 8
          i32.const 2
          i32.store8 offset=60
          local.get 1
          local.get 8
          i32.const 60
          i32.add
          local.tee 0
          i32.const 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 8
          i32.const 0
          local.get 5
          i32.sub
          i32.store offset=60
          local.get 1
          local.get 0
          i32.const 4
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 1
          local.get 2
          i32.load offset=12
          local.get 5
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 3
          i32.and
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const 0
          i32.store offset=60
          local.get 1
          local.get 0
          i32.const 4
          local.get 3
          i32.sub
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
        end
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=4
        local.tee 0
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          local.get 2
          i32.load offset=8
          local.get 0
          call_indirect (type 2)
        end
        local.get 2
        call $free
        br 1 (;@1;)
      end
      local.get 0
      call $via_picture_serialize_5784
      local.set 2
      local.get 8
      i32.const 1
      i32.store8 offset=60
      local.get 1
      local.get 8
      i32.const 60
      i32.add
      i32.const 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      global.get 0
      i32.const 160
      i32.sub
      local.tee 6
      global.set 0
      local.get 2
      i32.load offset=24
      i32.load offset=16
      local.set 0
      local.get 6
      i32.const 1919246692
      i32.store offset=40
      local.get 1
      local.get 6
      i32.const 40
      i32.add
      local.tee 5
      i32.const 4
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 6
      local.get 0
      i32.store offset=40
      local.get 1
      local.get 5
      i32.const 4
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 1
      local.get 2
      i32.load offset=24
      local.tee 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 6
      i32.const 942236
      i32.store offset=132
      local.get 6
      i32.const 1
      i32.store offset=136
      local.get 6
      i32.const 0
      i32.store offset=152
      local.get 6
      i64.const 0
      i64.store offset=144 align=4
      local.get 6
      i32.const 8
      i32.store offset=140
      local.get 6
      i32.const 942180
      i32.store offset=132
      local.get 6
      i32.const 942236
      i32.store offset=108
      local.get 6
      i32.const 1
      i32.store offset=112
      local.get 6
      i32.const 116
      i32.add
      local.tee 16
      i32.const 0
      i32.store offset=12
      local.get 16
      i64.const 0
      i64.store offset=4 align=4
      local.get 16
      i32.const 8
      i32.store
      local.get 6
      i32.const 942208
      i32.store offset=108
      local.get 6
      local.get 8
      i32.const 32
      i32.add
      local.tee 0
      v128.load align=4
      v128.store offset=16 align=8
      local.get 6
      i64.const 0
      i64.store offset=32
      local.get 5
      local.get 6
      i32.const 16
      i32.add
      call $fn_2655
      local.set 11
      local.get 6
      i32.const 1
      i32.atomic.rmw.add offset=112
      drop
      local.get 6
      local.get 6
      i32.const 108
      i32.add
      i32.store offset=12
      local.get 6
      i32.load offset=12
      local.set 7
      local.get 6
      i32.const 0
      i32.store offset=12
      local.get 11
      i32.load offset=28
      local.set 5
      local.get 11
      local.get 7
      i32.store offset=28
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 3
      local.get 6
      i32.const 132
      i32.add
      local.get 3
      select
      local.set 12
      block  ;; label = @2
        local.get 6
        i32.load offset=12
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
      local.get 12
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 6
      local.get 12
      i32.store offset=8
      local.get 6
      i32.load offset=8
      local.set 5
      local.get 6
      i32.const 0
      i32.store offset=8
      local.get 11
      i32.load offset=32
      local.set 3
      local.get 11
      local.get 5
      i32.store offset=32
      block  ;; label = @2
        local.get 3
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
      block  ;; label = @2
        local.get 6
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
      local.get 11
      local.get 4
      call $via_picture_serialize_5811
      local.get 6
      i32.const 0
      i32.store offset=20
      local.get 6
      i32.const 915380
      i32.store offset=16
      local.get 2
      i32.load offset=72
      local.tee 3
      if  ;; label = @2
        local.get 2
        i32.load offset=68
        local.tee 5
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 5
          i32.load
          local.get 6
          i32.const 16
          i32.add
          i32.const 0
          local.get 12
          i32.const 1
          call $via_picture_serialize_3568
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 80
        i32.sub
        local.tee 3
        global.set 0
        local.get 3
        block (result i32)  ;; label = @3
          local.get 6
          i32.const 108
          i32.add
          local.tee 5
          i32.load offset=20
          local.tee 4
          i32.const 17
          i32.ge_u
          if  ;; label = @4
            local.get 4
            i32.const 4
            call $fn_277
            br 1 (;@3;)
          end
          local.get 3
          i32.const 12
          i32.add
          i32.const 0
          local.get 4
          select
        end
        local.tee 10
        i32.store offset=8
        local.get 5
        local.get 10
        call $via_picture_serialize_5897
        i32.const 4
        local.set 7
        local.get 4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          i32.const 0
          local.set 5
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 10
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                i32.load
                call $via_picture_serialize_5157
                local.tee 9
                if  ;; label = @7
                  local.get 9
                  i32.load8_u
                  br_if 1 (;@6;)
                end
                local.get 7
                i32.const 1
                i32.add
                br 1 (;@5;)
              end
              local.get 7
              local.get 9
              call $fn_218
              local.tee 9
              i32.add
              i32.const 1
              i32.const 3
              i32.const 5
              local.get 9
              i32.const 65536
              i32.lt_u
              select
              local.get 9
              i32.const 254
              i32.lt_u
              select
              i32.add
            end
            local.set 7
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1717658484
        i32.store offset=76
        local.get 1
        local.get 3
        i32.const 76
        i32.add
        local.tee 5
        i32.const 4
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 3
        local.get 7
        i32.store offset=76
        local.get 1
        local.get 5
        i32.const 4
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 3
        local.get 4
        i32.store offset=76
        local.get 1
        local.get 5
        i32.const 4
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        i32.const 0
        local.set 5
        local.get 4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 10
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                i32.load
                call $via_picture_serialize_5157
                local.tee 7
                if  ;; label = @7
                  local.get 7
                  i32.load8_u
                  br_if 1 (;@6;)
                end
                local.get 1
                i32.const 0
                call $via_picture_serialize_522
                drop
                br 1 (;@5;)
              end
              local.get 1
              local.get 7
              call $fn_218
              local.tee 9
              call $via_picture_serialize_522
              drop
              local.get 1
              local.get 7
              local.get 9
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              drop
            end
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.load offset=8
        local.tee 4
        local.get 3
        i32.const 12
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 4
          call $free_if_nonzero_208
        end
        local.get 3
        i32.const 80
        i32.add
        global.set 0
        local.get 0
        local.set 3
        global.get 0
        i32.const 80
        i32.sub
        local.tee 10
        global.set 0
        local.get 12
        i32.load offset=20
        local.set 13
        local.get 10
        i32.const 1953523299
        i32.store offset=12
        local.get 1
        local.get 10
        i32.const 12
        i32.add
        local.tee 0
        i32.const 4
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 10
        local.get 13
        i32.store offset=12
        local.get 1
        local.get 0
        i32.const 4
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 10
        block (result i32)  ;; label = @3
          local.get 13
          i32.const 17
          i32.ge_u
          if  ;; label = @4
            local.get 13
            i32.const 4
            call $fn_277
            br 1 (;@3;)
          end
          local.get 10
          i32.const 16
          i32.add
          i32.const 0
          local.get 13
          select
        end
        local.tee 17
        i32.store offset=12
        local.get 12
        local.get 17
        call $via_picture_serialize_5897
        local.get 13
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 17
            local.get 15
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 9
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load offset=16
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                i32.const 8
                i32.add
                local.get 9
                local.get 3
                i32.load offset=20
                local.get 0
                call_indirect (type 4)
                local.get 10
                i32.load offset=8
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 0
                i32.load offset=12
                local.get 0
                i32.load offset=16
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 5)
                drop
                local.get 10
                i32.load offset=8
                local.tee 0
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=4
                local.tee 4
                if  ;; label = @7
                  local.get 0
                  i32.load offset=12
                  local.get 0
                  i32.load offset=8
                  local.get 4
                  call_indirect (type 2)
                end
                local.get 0
                call $free
                br 1 (;@5;)
              end
              global.get 0
              i32.const 128
              i32.sub
              local.tee 7
              global.set 0
              local.get 7
              i32.const 0
              i32.store8 offset=119
              local.get 7
              i32.const 32
              i32.add
              local.tee 5
              i32.const 1853300
              i32.store
              local.get 5
              i32.const 1853300
              i32.store offset=4
              local.get 5
              i32.const 1853300
              i32.store offset=8
              local.get 5
              i32.const 0
              i32.store offset=80
              local.get 5
              local.get 5
              i32.const 32
              i32.add
              i32.store offset=28
              local.get 5
              i64.const 0
              i64.store offset=20 align=4
              local.get 5
              i64.const 328080
              i64.store offset=12 align=4
              local.get 5
              i64.const 0
              i64.store offset=64 align=4
              local.get 5
              i64.const 0
              i64.store offset=70 align=2
              local.get 9
              local.get 5
              local.get 7
              i32.const 119
              i32.add
              local.get 9
              i32.load
              i32.load offset=80
              call_indirect (type 4)
              local.get 9
              local.get 7
              i32.const 28
              i32.add
              local.get 9
              i32.load
              i32.load offset=52
              call_indirect (type 3)
              local.set 4
              local.get 5
              i32.load offset=16
              local.set 0
              local.get 5
              local.get 4
              i32.store offset=16
              local.get 0
              if (result i32)  ;; label = @6
                local.get 0
                local.get 0
                i32.load
                i32.load offset=4
                call_indirect (type 0)
                local.get 5
                i32.load offset=16
              else
                local.get 4
              end
              if  ;; label = @6
                local.get 5
                local.get 7
                i32.load offset=28
                i32.store offset=20
              end
              local.get 7
              i64.const 0
              i64.store offset=120 align=4
              local.get 9
              i32.load
              i32.load offset=64
              local.set 0
              local.get 7
              i64.const 0
              i64.store offset=16
              block  ;; label = @6
                local.get 9
                local.get 7
                i32.const 16
                i32.add
                local.get 0
                call_indirect (type 3)
                local.tee 14
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 5
                local.get 14
                i32.store offset=24
                local.get 5
                i32.load offset=28
                local.tee 0
                local.get 5
                i32.const 32
                i32.add
                local.tee 4
                i32.ne
                if  ;; label = @7
                  local.get 0
                  call $free_if_nonzero_208
                end
                local.get 4
                local.set 0
                local.get 14
                i32.const 5
                i32.ge_u
                if  ;; label = @7
                  local.get 14
                  i32.const 8
                  call $fn_277
                  local.set 0
                end
                local.get 5
                local.get 0
                i32.store offset=28
                local.get 7
                local.get 14
                i32.store offset=124
                local.get 7
                local.get 0
                i32.store offset=120
                local.get 9
                i32.load
                i32.load offset=64
                local.set 0
                local.get 7
                local.get 7
                i64.load offset=120 align=4
                i64.store offset=8
                local.get 9
                local.get 7
                i32.const 8
                i32.add
                local.get 0
                call_indirect (type 3)
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 5
                i32.const 0
                i32.store offset=24
                local.get 4
                local.get 5
                i32.load offset=28
                local.tee 0
                i32.ne
                if  ;; label = @7
                  local.get 0
                  call $free_if_nonzero_208
                end
                local.get 5
                i32.const 0
                i32.store offset=28
              end
              global.get 0
              i32.const 16
              i32.sub
              local.tee 4
              global.set 0
              block  ;; label = @6
                local.get 1
                local.get 5
                i32.load offset=12
                local.tee 0
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 0
                i32.const 16
                i32.shl
                i32.or
                local.get 0
                i32.const 24
                i32.shr_u
                i32.or
                call $via_picture_serialize_522
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.load
                i32.load
                if  ;; label = @7
                  local.get 1
                  i32.const 1
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 5
                  i32.load
                  i32.load
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 5
                  i32.load
                  local.tee 0
                  i32.const 8
                  i32.add
                  local.get 0
                  i32.load
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 5)
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 5
                i32.load offset=4
                i32.load
                if  ;; label = @7
                  local.get 1
                  i32.const 4
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 5
                  i32.load offset=4
                  i32.load
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 5
                  i32.load offset=4
                  local.tee 0
                  i32.const 8
                  i32.add
                  local.get 0
                  i32.load
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 5)
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 5
                i32.load offset=8
                i32.load
                if  ;; label = @7
                  local.get 1
                  i32.const 6
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 5
                  i32.load offset=8
                  i32.load
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 5
                  i32.load offset=8
                  local.tee 0
                  i32.const 8
                  i32.add
                  local.get 0
                  i32.load
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 5)
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 5
                i32.load16_u offset=12
                local.set 0
                local.get 1
                i32.const 16
                call $via_picture_serialize_522
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 0
                f32.convert_i32_u
                call $via_picture_serialize_2052
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.load8_u offset=14
                i32.const 2
                i32.shl
                i32.const 135840
                i32.add
                f32.load
                local.set 19
                local.get 1
                i32.const 17
                call $via_picture_serialize_522
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 19
                call $via_picture_serialize_2052
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=12
                local.set 0
                local.get 1
                i32.const 18
                call $via_picture_serialize_522
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                f32.const 0x0p+0 (;=0;)
                f32.const -0x1.4p+4 (;=-20;)
                local.get 0
                i32.const 16777216
                i32.lt_u
                select
                call $via_picture_serialize_2052
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=12
                local.set 0
                local.get 1
                i32.const 19
                call $via_picture_serialize_522
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                f32.const 0x1p+0 (;=1;)
                f32.const 0x0p+0 (;=0;)
                local.get 0
                i32.const -16777216
                i32.and
                i32.const 16777216
                i32.eq
                select
                call $via_picture_serialize_2052
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=20
                local.tee 0
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 1
                  i32.const 253
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 0
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 5
                i32.load offset=64
                local.tee 0
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 1
                  i32.const 248
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 0
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 5
                  i32.load offset=24
                  local.tee 0
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 250
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 0
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 5
                  i32.load offset=24
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 0
                  loop  ;; label = @8
                    local.get 4
                    local.get 0
                    i32.const 3
                    i32.shl
                    local.tee 9
                    local.get 5
                    i32.load offset=28
                    i32.add
                    i32.load
                    i32.store offset=8
                    local.get 1
                    local.get 4
                    i32.const 8
                    i32.add
                    i32.const 4
                    local.get 1
                    i32.load
                    i32.load offset=8
                    call_indirect (type 5)
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 1
                    local.get 5
                    i32.load offset=28
                    local.get 9
                    i32.add
                    f32.load offset=4
                    call $via_picture_serialize_2052
                    if  ;; label = @9
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 0
                      local.get 5
                      i32.load offset=24
                      i32.ge_s
                      br_if 2 (;@7;)
                      br 1 (;@8;)
                    end
                  end
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 5
                  i32.load offset=68
                  local.tee 0
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 249
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 0
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 5
                  i32.load offset=68
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 0
                  loop  ;; label = @8
                    local.get 1
                    local.get 0
                    i32.const 3
                    i32.shl
                    local.tee 9
                    local.get 5
                    i32.load offset=72
                    i32.add
                    i32.load16_u
                    call $via_picture_serialize_522
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 4
                    local.get 5
                    i32.load offset=72
                    local.get 9
                    i32.add
                    i32.load offset=4
                    i32.store offset=12
                    local.get 1
                    local.get 4
                    i32.const 12
                    i32.add
                    i32.const 4
                    local.get 1
                    i32.load
                    i32.load offset=8
                    call_indirect (type 5)
                    if  ;; label = @9
                      local.get 0
                      i32.const 1
                      i32.add
                      local.tee 0
                      local.get 5
                      i32.load offset=68
                      i32.ge_s
                      br_if 2 (;@7;)
                      br 1 (;@8;)
                    end
                  end
                  br 1 (;@6;)
                end
                local.get 5
                i32.load8_u offset=76
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  i32.const 246
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 5
                i32.load8_u offset=77
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  i32.const 247
                  call $via_picture_serialize_522
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 5
                i32.load offset=80
                local.set 0
                local.get 1
                i32.const 252
                call $via_picture_serialize_522
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 0
                call $via_picture_serialize_522
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const 255
                call $via_picture_serialize_522
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 5
                  i32.load offset=16
                  local.tee 0
                  if  ;; label = @8
                    local.get 1
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=56
                    call_indirect (type 1)
                    local.tee 0
                    local.get 0
                    i32.load
                    i32.load offset=44
                    call_indirect (type 1)
                    local.tee 9
                    call $via_picture_serialize_522
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 1
                    local.get 0
                    local.get 9
                    call $via_picture_serialize_5416
                    drop
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                    br 2 (;@6;)
                  end
                  local.get 1
                  i32.const 0
                  call $via_picture_serialize_522
                  drop
                  br 1 (;@6;)
                end
                local.get 0
                local.get 0
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 4
              i32.const 16
              i32.add
              global.set 0
              local.get 5
              i32.load offset=72
              local.set 0
              local.get 5
              i32.const 0
              i32.store offset=72
              local.get 0
              if  ;; label = @6
                local.get 0
                call $free_if_nonzero_208
              end
              local.get 5
              i32.load offset=28
              local.tee 0
              local.get 5
              i32.const 32
              i32.add
              i32.ne
              if  ;; label = @6
                local.get 0
                call $free_if_nonzero_208
              end
              local.get 5
              i32.load offset=16
              local.set 0
              local.get 5
              i32.const 0
              i32.store offset=16
              local.get 0
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load
                i32.load offset=4
                call_indirect (type 0)
              end
              local.get 5
              i32.const 8
              i32.add
              call $fn_209
              drop
              local.get 5
              i32.const 4
              i32.add
              call $fn_209
              drop
              local.get 5
              call $fn_209
              drop
              local.get 7
              i32.const 128
              i32.add
              global.set 0
            end
            local.get 15
            i32.const 1
            i32.add
            local.tee 15
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        i32.load offset=12
        local.tee 0
        local.get 10
        i32.const 16
        i32.add
        i32.ne
        if  ;; label = @3
          local.get 0
          call $free_if_nonzero_208
        end
        local.get 10
        i32.const 80
        i32.add
        global.set 0
        local.get 11
        i32.load offset=48
        local.set 4
        local.get 6
        i32.const 1634886009
        i32.store offset=156
        local.get 1
        local.get 6
        i32.const 156
        i32.add
        local.tee 0
        i32.const 4
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 6
        local.get 4
        i32.store offset=156
        local.get 1
        local.get 0
        i32.const 4
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 1
        local.get 11
        i32.load offset=40
        local.get 11
        i32.load offset=48
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        block  ;; label = @3
          local.get 2
          i32.load offset=72
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const 1885566066
          i32.store offset=156
          local.get 1
          local.get 0
          i32.const 4
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 6
          local.get 4
          i32.store offset=156
          local.get 1
          local.get 0
          i32.const 4
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 2
          i32.load offset=72
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=68
          local.tee 5
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 5
            i32.load
            local.get 1
            local.get 3
            local.get 12
            i32.const 0
            call $via_picture_serialize_3568
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        i32.const 1701799456
        i32.store offset=156
        local.get 1
        local.get 6
        i32.const 156
        i32.add
        i32.const 4
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
      end
      local.get 11
      call $fn_2117
      drop
      local.get 6
      i32.const 942236
      i32.store offset=108
      local.get 16
      call $fn_264
      drop
      local.get 6
      i32.const 132
      i32.add
      call $via_picture_serialize_5156
      drop
      local.get 6
      i32.const 160
      i32.add
      global.set 0
      local.get 2
      call $via_picture_serialize_1804
      call $free
    end
    local.get 8
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3569
  ;; Public source: SkEdgeClipper::appendVLine(float, float, float, bool) | src/core/SkEdgeClipper.cpp | match: exact
  (func $fn_3569 (type 96) (param i32 f32 f32 f32 i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load offset=4
    local.tee 5
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 5
    i32.const 1
    i32.store8
    local.get 0
    i32.load
    local.tee 5
    i32.const 16
    i32.add
    local.tee 6
    local.get 0
    i32.sub
    i32.const 16
    i32.sub
    i32.const 440
    i32.ge_s
    if  ;; label = @1
      call $fn_3564
      unreachable
    end
    local.get 5
    local.get 1
    f32.store offset=8
    local.get 5
    local.get 1
    f32.store
    local.get 5
    local.get 2
    local.get 3
    local.get 4
    select
    f32.store offset=12
    local.get 5
    local.get 3
    local.get 2
    local.get 4
    select
    f32.store offset=4
    local.get 0
    local.get 6
    i32.store)
  ;; Function 3570
  ;; Public source: SkRecords::FillBounds::pushSaveBlock(SkPaint const*, bool) | src/core/SkRecordDraw.cpp | match: exact
  ;; Direct call path from pencil_picture_recorder_finish
  (func $via_picture_recorder_finish_3570 (type 4) (param i32 i32 i32)
    (local i32 i32 f32 v128 v128 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=16
          local.tee 2
          if  ;; label = @4
            local.get 2
            call $via_picture_recorder_finish_3322
            br_if 1 (;@3;)
          end
          local.get 1
          i32.load offset=12
          local.tee 2
          if  ;; label = @4
            local.get 3
            i32.const 16
            i32.add
            local.get 2
            i32.const 135616
            i32.const 0
            i32.const 0
            call $fn_1026
            local.get 3
            f32.load offset=28
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
            local.get 3
            f32.load offset=16
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
            local.get 3
            f32.load offset=20
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
            local.get 3
            f32.load offset=24
            f32.const 0x0p+0 (;=0;)
            f32.ne
            br_if 1 (;@3;)
          end
          local.get 3
          i32.const 16
          i32.add
          local.set 2
          block  ;; label = @4
            local.get 1
            i32.load offset=20
            local.tee 4
            if  ;; label = @5
              local.get 2
              local.get 4
              local.get 4
              i32.load
              i32.load offset=28
              call_indirect (type 2)
              br 1 (;@4;)
            end
            local.get 2
            i32.const 1
            i32.store8 offset=4
            local.get 2
            i32.const 3
            i32.store
          end
          local.get 3
          i32.load8_u offset=20
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=16
          local.tee 2
          i32.const 13
          i32.gt_u
          br_if 1 (;@2;)
          i32.const 1
          local.get 2
          i32.shl
          i32.const 9443
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 0
        v128.load align=4
        v128.store align=8
        br 1 (;@1;)
      end
      local.get 3
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
    end
    local.get 3
    local.get 3
    v128.load align=8
    v128.store offset=16 align=8
    local.get 0
    i32.load offset=64
    local.set 4
    local.get 0
    f32.load offset=60
    local.set 5
    local.get 0
    v128.load offset=44 align=4
    local.set 6
    local.get 0
    v128.load offset=28 align=4
    local.set 7
    local.get 0
    i32.const 68
    i32.add
    call $fn_238
    block  ;; label = @1
      local.get 0
      i32.load offset=80
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      local.get 2
      i32.const 6
      i32.shl
      i32.add
      local.tee 2
      i32.const -64
      i32.add
      i32.const 0
      i32.store
      local.get 3
      v128.load offset=16 align=8
      local.set 8
      local.get 2
      i32.const 4
      i32.sub
      local.get 4
      i32.store
      local.get 2
      i32.const 8
      i32.sub
      local.get 5
      f32.store
      local.get 2
      i32.const 24
      i32.sub
      local.get 6
      v128.store align=4
      local.get 2
      i32.const 40
      i32.sub
      local.get 7
      v128.store align=4
      local.get 2
      i32.const 44
      i32.sub
      local.get 1
      i32.store
      local.get 2
      i32.const 60
      i32.sub
      local.get 8
      v128.store align=4
      local.get 0
      i32.const 84
      i32.add
      call $fn_238
      local.get 0
      i32.load offset=96
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=88
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      local.get 0
      i32.load offset=24
      i32.store
      local.get 0
      i32.load offset=80
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=72
        local.get 1
        i32.const 6
        i32.shl
        i32.add
        i32.const -64
        i32.add
        local.tee 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
      end
      local.get 3
      i32.const 32
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 3571
  ;; Public source: sk_malloc_canfail(unsigned long, unsigned long) | src/core/SkMalloc.cpp | match: exact
  (func $fn_3571 (type 3) (param i32 i32) (result i32)
    (local i64)
    i32.const -1
    local.get 0
    i64.extend_i32_u
    local.get 1
    i64.extend_i32_u
    i64.mul
    local.tee 2
    i32.wrap_i64
    local.get 2
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    select
    i32.const 0
    call $fn_313)
  ;; Function 3572
  (func $fn_3572 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 1
    i32.load
    i64.load offset=80
    i64.store offset=16
    local.get 7
    i32.const 16
    i32.add
    i32.const 8
    i32.const 0
    call $fn_250
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=2740
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 3
          local.get 3
          i32.const 1
          i32.le_u
          select
          local.tee 5
          local.get 2
          i32.const 1
          i32.sub
          i32.and
          local.set 3
          loop  ;; label = @4
            local.get 0
            i32.load offset=2744
            local.get 3
            i32.const 4
            i32.shl
            i32.add
            local.tee 4
            i32.load
            local.tee 6
            i32.eqz
            br_if 1 (;@3;)
            local.get 5
            local.get 6
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 4
              i32.const 4
              i32.add
              call $via_path_equals_2638
              br_if 3 (;@2;)
              local.get 0
              i32.load offset=2740
              local.set 2
            end
            local.get 3
            local.get 2
            i32.const 0
            local.get 3
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 3
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 2
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=2736
        local.set 4
        local.get 1
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 0
        i32.const 2736
        i32.add
        local.set 3
        local.get 7
        i32.const 8
        i32.add
        local.tee 5
        local.get 2
        i32.store
        local.get 5
        local.get 1
        i32.load16_u offset=4
        i32.store16 offset=4
        local.get 5
        i32.load
        local.set 1
        local.get 5
        i32.const 0
        i32.store
        local.get 7
        i32.const 16
        i32.add
        local.tee 9
        local.get 1
        i32.store
        local.get 9
        local.get 5
        i32.load16_u offset=4
        i32.store16 offset=4
        local.get 9
        local.get 4
        i32.const 1
        i32.add
        local.tee 8
        i32.store offset=8
        local.get 0
        i32.load offset=2740
        local.tee 2
        i32.const 3
        i32.mul
        local.get 0
        i32.load offset=2736
        i32.const 2
        i32.shl
        i32.le_s
        if  ;; label = @3
          i32.const 0
          local.set 1
          local.get 3
          i32.const 0
          i32.store
          local.get 3
          i32.load offset=4
          local.set 10
          local.get 3
          i32.const 4
          local.get 2
          i32.const 1
          i32.shl
          local.get 2
          i32.const 0
          i32.le_s
          select
          local.tee 4
          i32.store offset=4
          local.get 3
          i32.load offset=8
          local.set 6
          i32.const -1
          local.get 4
          i32.const 4
          i32.shl
          local.tee 11
          i32.const 4
          i32.or
          local.get 4
          i32.const 268435455
          i32.gt_u
          select
          call $allocate_or_abort_207
          local.tee 0
          local.get 4
          i32.store
          local.get 0
          i32.const 4
          i32.add
          local.set 2
          block  ;; label = @4
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.set 0
            local.get 4
            i32.const 7
            i32.and
            local.tee 12
            if  ;; label = @5
              loop  ;; label = @6
                local.get 0
                i32.const 0
                i32.store
                local.get 0
                i32.const 16
                i32.add
                local.set 0
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.const 1
            i32.sub
            i32.const 268435455
            i32.and
            i32.const 7
            i32.lt_u
            br_if 0 (;@4;)
            local.get 2
            local.get 11
            i32.add
            local.set 1
            loop  ;; label = @5
              local.get 0
              i32.const 0
              i32.store offset=112
              local.get 0
              i32.const 0
              i32.store offset=96
              local.get 0
              i32.const 0
              i32.store offset=80
              local.get 0
              i32.const 0
              i32.store offset=64
              local.get 0
              i32.const 0
              i32.store offset=48
              local.get 0
              i32.const 0
              i32.store offset=32
              local.get 0
              i32.const 0
              i32.store offset=16
              local.get 0
              i32.const 0
              i32.store
              local.get 0
              i32.const 128
              i32.add
              local.tee 0
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 2
          i32.store offset=8
          i32.const 0
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 10
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 6
                  local.get 0
                  i32.const 4
                  i32.shl
                  i32.add
                  local.tee 1
                  i32.load
                  if  ;; label = @8
                    local.get 3
                    local.get 1
                    i32.const 4
                    i32.add
                    call $fn_5790
                  end
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                  br 2 (;@5;)
                end
                unreachable
              end
              local.get 6
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 6
            i32.const 4
            i32.sub
            local.tee 2
            i32.load
            local.tee 0
            if  ;; label = @5
              local.get 6
              local.get 0
              i32.const 4
              i32.shl
              i32.add
              local.set 1
              loop  ;; label = @6
                local.get 1
                i32.const 16
                i32.sub
                local.tee 0
                i32.load
                if  ;; label = @7
                  local.get 1
                  i32.const 12
                  i32.sub
                  call $fn_217
                  drop
                  local.get 0
                  i32.const 0
                  i32.store
                end
                local.get 0
                local.tee 1
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            call $free
          end
        end
        local.get 3
        local.get 9
        call $fn_5790
        local.get 9
        call $fn_217
        drop
        local.get 5
        call $fn_217
        drop
        br 1 (;@1;)
      end
      local.get 4
      i32.load offset=12
      local.set 8
    end
    local.get 7
    i32.const 32
    i32.add
    global.set 0
    local.get 8)
  ;; Function 3573
  ;; Public source: SkLineClipper::ClipLine(SkPoint const*, SkRect const&, SkPoint*, bool) | src/core/SkLineClipper.cpp | match: exact
  (func $fn_3573 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f64 f64 f64 f64)
    global.get 0
    i32.const 48
    i32.sub
    local.set 4
    block  ;; label = @1
      local.get 1
      f32.load offset=4
      local.tee 11
      local.get 0
      local.get 0
      f32.load offset=4
      local.tee 9
      local.get 0
      f32.load offset=12
      local.tee 10
      f32.lt
      local.tee 6
      i32.const 3
      i32.shl
      i32.add
      f32.load offset=4
      f32.ge
      br_if 0 (;@1;)
      local.get 0
      local.get 6
      i32.eqz
      i32.const 3
      i32.shl
      i32.add
      f32.load offset=4
      local.tee 13
      local.get 1
      f32.load offset=12
      local.tee 12
      f32.ge
      br_if 0 (;@1;)
      local.get 4
      local.get 0
      v128.load align=4
      v128.store offset=32
      local.get 0
      f32.load
      local.set 8
      local.get 11
      local.get 13
      f32.gt
      if  ;; label = @2
        i32.const 0
        i32.const 8
        local.get 6
        select
        local.set 5
        block  ;; label = @3
          local.get 10
          local.get 9
          f32.sub
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          if  ;; label = @4
            local.get 8
            f64.promote_f32
            local.get 0
            f32.load offset=8
            f64.promote_f32
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            local.set 15
            br 1 (;@3;)
          end
          local.get 11
          f64.promote_f32
          local.get 9
          f64.promote_f32
          local.tee 15
          f64.sub
          local.get 0
          f32.load offset=8
          local.tee 13
          f64.promote_f32
          local.tee 18
          local.get 8
          f64.promote_f32
          local.tee 16
          f64.sub
          f64.mul
          local.get 10
          f64.promote_f32
          local.get 15
          f64.sub
          f64.div
          local.get 16
          f64.add
          local.tee 17
          local.get 18
          local.get 16
          local.get 8
          local.get 13
          f32.gt
          local.tee 7
          select
          local.tee 15
          f64.lt
          br_if 0 (;@3;)
          local.get 16
          local.get 18
          local.get 7
          select
          local.tee 16
          local.get 17
          local.tee 15
          f64.lt
          i32.eqz
          br_if 0 (;@3;)
          local.get 16
          local.set 15
        end
        local.get 4
        i32.const 32
        i32.add
        local.tee 7
        local.get 5
        i32.or
        local.get 15
        f32.demote_f64
        f32.store
        i32.const 4
        i32.const 12
        local.get 6
        select
        local.get 7
        i32.or
        local.get 11
        f32.store
      end
      block  ;; label = @2
        local.get 4
        i32.const 32
        i32.add
        i32.const 12
        i32.const 4
        local.get 6
        select
        i32.or
        local.tee 5
        f32.load
        local.get 12
        f32.gt
        i32.eqz
        if  ;; label = @3
          local.get 0
          f32.load offset=8
          local.set 9
          br 1 (;@2;)
        end
        i32.const 8
        i32.const 0
        local.get 6
        select
        local.set 6
        block  ;; label = @3
          local.get 10
          local.get 9
          f32.sub
          f32.abs
          f32.const 0x1p-12 (;=0.000244141;)
          f32.le
          if  ;; label = @4
            local.get 8
            f64.promote_f32
            local.get 0
            f32.load offset=8
            local.tee 9
            f64.promote_f32
            f64.add
            f64.const 0x1p-1 (;=0.5;)
            f64.mul
            local.set 15
            br 1 (;@3;)
          end
          local.get 12
          f64.promote_f32
          local.get 9
          f64.promote_f32
          local.tee 15
          f64.sub
          local.get 0
          f32.load offset=8
          local.tee 9
          f64.promote_f32
          local.tee 18
          local.get 8
          f64.promote_f32
          local.tee 16
          f64.sub
          f64.mul
          local.get 10
          f64.promote_f32
          local.get 15
          f64.sub
          f64.div
          local.get 16
          f64.add
          local.tee 17
          local.get 18
          local.get 16
          local.get 8
          local.get 9
          f32.gt
          local.tee 0
          select
          local.tee 15
          f64.lt
          br_if 0 (;@3;)
          local.get 17
          local.get 16
          local.get 18
          local.get 0
          select
          local.tee 15
          f64.gt
          br_if 0 (;@3;)
          local.get 17
          local.set 15
        end
        local.get 4
        i32.const 32
        i32.add
        local.get 6
        i32.or
        local.get 15
        f32.demote_f64
        f32.store
        local.get 5
        local.get 12
        f32.store
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.const 32
            i32.add
            i32.const 8
            i32.const 0
            local.get 8
            local.get 9
            f32.lt
            local.tee 0
            select
            i32.or
            local.tee 5
            f32.load
            local.tee 14
            local.get 1
            f32.load
            local.tee 10
            f32.le
            if  ;; label = @5
              local.get 10
              local.set 9
              br 1 (;@4;)
            end
            local.get 4
            i32.const 32
            i32.add
            i32.const 0
            i32.const 8
            local.get 0
            select
            i32.or
            local.tee 6
            f32.load
            local.tee 8
            local.get 1
            f32.load offset=8
            local.tee 9
            f32.ge
            i32.eqz
            br_if 1 (;@3;)
            i32.const 0
            local.set 5
            local.get 3
            br_if 3 (;@1;)
          end
          local.get 4
          local.get 9
          f32.store offset=32
          local.get 4
          local.get 9
          f32.store offset=40
          local.get 4
          i32.const 32
          i32.add
          local.set 1
          i32.const 1
          local.set 5
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          local.get 8
          local.get 10
          f32.lt
          if  ;; label = @4
            local.get 4
            local.get 10
            f32.store
            local.get 4
            local.get 4
            f32.load offset=36
            local.tee 12
            local.get 4
            f32.load offset=44
            local.tee 13
            local.get 0
            select
            f32.store offset=4
            local.get 4
            f32.load offset=40
            local.tee 8
            local.get 4
            f32.load offset=32
            local.tee 11
            f32.sub
            f32.abs
            f32.const 0x1p-12 (;=0.000244141;)
            f32.le
            if (result f64)  ;; label = @5
              local.get 12
              f64.promote_f32
              local.get 13
              f64.promote_f32
              f64.add
              f64.const 0x1p-1 (;=0.5;)
              f64.mul
            else
              local.get 10
              f64.promote_f32
              local.get 11
              f64.promote_f32
              local.tee 15
              f64.sub
              local.get 13
              f64.promote_f32
              local.get 12
              f64.promote_f32
              local.tee 17
              f64.sub
              f64.mul
              local.get 8
              f64.promote_f32
              local.get 15
              f64.sub
              f64.div
              local.get 17
              f64.add
            end
            local.set 15
            block  ;; label = @5
              local.get 13
              local.get 12
              local.get 12
              local.get 13
              f32.gt
              local.tee 1
              select
              local.tee 8
              local.get 15
              f32.demote_f64
              local.tee 11
              f32.gt
              br_if 0 (;@5;)
              local.get 11
              local.tee 8
              local.get 12
              local.get 13
              local.get 1
              select
              local.tee 11
              f32.gt
              i32.eqz
              br_if 0 (;@5;)
              local.get 11
              local.set 8
            end
            local.get 4
            local.get 8
            f32.store offset=12
            local.get 4
            local.get 10
            f32.store offset=8
            local.get 4
            i32.const 8
            i32.or
            br 1 (;@3;)
          end
          local.get 4
          local.get 6
          i64.load
          i64.store
          local.get 4
        end
        local.set 1
        block  ;; label = @3
          local.get 9
          local.get 14
          f32.lt
          if  ;; label = @4
            block (result f64)  ;; label = @5
              local.get 4
              f32.load offset=40
              local.tee 8
              local.get 4
              f32.load offset=32
              local.tee 10
              f32.sub
              f32.abs
              f32.const 0x1p-12 (;=0.000244141;)
              f32.le
              if  ;; label = @6
                local.get 4
                f32.load offset=36
                local.tee 11
                f64.promote_f32
                local.get 4
                f32.load offset=44
                local.tee 12
                f64.promote_f32
                f64.add
                f64.const 0x1p-1 (;=0.5;)
                f64.mul
                br 1 (;@5;)
              end
              local.get 9
              f64.promote_f32
              local.get 10
              f64.promote_f32
              local.tee 15
              f64.sub
              local.get 4
              f32.load offset=44
              local.tee 12
              f64.promote_f32
              local.get 4
              f32.load offset=36
              local.tee 11
              f64.promote_f32
              local.tee 17
              f64.sub
              f64.mul
              local.get 8
              f64.promote_f32
              local.get 15
              f64.sub
              f64.div
              local.get 17
              f64.add
            end
            local.set 15
            block  ;; label = @5
              local.get 12
              local.get 11
              local.get 11
              local.get 12
              f32.gt
              local.tee 3
              select
              local.tee 8
              local.get 15
              f32.demote_f64
              local.tee 10
              f32.gt
              br_if 0 (;@5;)
              local.get 10
              local.tee 8
              local.get 11
              local.get 12
              local.get 3
              select
              local.tee 10
              f32.gt
              i32.eqz
              br_if 0 (;@5;)
              local.get 10
              local.set 8
            end
            local.get 1
            local.get 9
            f32.store offset=16
            local.get 1
            local.get 8
            f32.store offset=12
            local.get 1
            local.get 9
            f32.store offset=8
            local.get 1
            local.get 12
            local.get 11
            local.get 0
            select
            f32.store offset=20
            local.get 1
            i32.const 16
            i32.add
            local.set 3
            br 1 (;@3;)
          end
          local.get 1
          i32.const 8
          i32.add
          local.tee 3
          local.get 5
          i64.load
          i64.store align=4
        end
        local.get 3
        local.get 4
        i32.sub
        i32.const 3
        i32.shr_s
        local.set 5
        local.get 4
        local.set 1
        local.get 0
        br_if 0 (;@2;)
        i32.const 0
        local.set 0
        local.get 5
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 3
        local.get 4
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          local.set 3
          local.get 5
          i32.const 1
          i32.add
          local.tee 6
          i32.const 2147483646
          i32.and
          local.set 0
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 3
            local.get 5
            local.get 1
            i32.sub
            i32.const 3
            i32.shl
            i32.add
            local.get 4
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            v128.load
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
            v128.store align=4
            local.get 1
            i32.const 2
            i32.add
            local.tee 1
            local.get 0
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 6
          i32.eq
          br_if 2 (;@1;)
        end
        loop  ;; label = @3
          local.get 2
          local.get 5
          local.get 0
          i32.sub
          i32.const 3
          i32.shl
          i32.add
          local.get 4
          local.get 0
          i32.const 3
          i32.shl
          i32.add
          i64.load
          i64.store align=4
          local.get 0
          local.get 5
          i32.eq
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          i32.eqz
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 5
      i32.const 3
      i32.shl
      i32.const 8
      i32.add
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      local.get 0
      memory.copy
      local.get 5
      return
    end
    local.get 5)
  ;; Function 3574
  ;; Public source: SkPictureData::getPath(SkReadBuffer*) const | src/core/SkPicturePlayback.cpp | match: exact
  (func $fn_3574 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      call $fn_269
      local.tee 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=16
        i32.le_s
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store8 offset=97
        local.get 1
        local.get 1
        i32.load offset=4
        i32.store
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=97
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load offset=16
        i32.gt_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=12
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        i32.const 8
        i32.sub
        return
      end
      local.get 0
      i32.const 28
      i32.add
      return
    end
    unreachable)

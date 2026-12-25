  ;; Function 10400
  ;; Public source: png_read_filter_row_up | third_party/externals/libpng/pngrutil.c | match: exact
  ;; Initial table slot: 1753
  (func $fn_10400 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          local.get 5
          i32.add
          i32.lt_u
          local.get 2
          local.get 5
          i32.add
          local.get 1
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 1
          local.get 5
          i32.const -16
          i32.and
          local.tee 6
          i32.add
          local.set 0
          local.get 2
          local.get 6
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 1
            local.get 4
            i32.add
            local.tee 8
            local.get 2
            local.get 4
            i32.add
            v128.load align=1
            local.get 8
            v128.load align=1
            i8x16.add
            v128.store align=1
            local.get 4
            i32.const 16
            i32.add
            local.tee 4
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 6
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 2
        local.set 3
        local.get 1
        local.set 0
      end
      block  ;; label = @2
        local.get 5
        i32.const 3
        i32.and
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          local.set 4
          br 1 (;@2;)
        end
        local.get 6
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.load8_u
          local.get 0
          i32.load8_u
          i32.add
          i32.store8
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      local.get 5
      i32.sub
      i32.const -4
      i32.gt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.load8_u
        local.get 0
        i32.load8_u
        i32.add
        i32.store8
        local.get 0
        local.get 3
        i32.load8_u offset=1
        local.get 0
        i32.load8_u offset=1
        i32.add
        i32.store8 offset=1
        local.get 0
        local.get 3
        i32.load8_u offset=2
        local.get 0
        i32.load8_u offset=2
        i32.add
        i32.store8 offset=2
        local.get 0
        local.get 3
        i32.load8_u offset=3
        local.get 0
        i32.load8_u offset=3
        i32.add
        i32.store8 offset=3
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10401
  ;; Public source: png_read_filter_row_avg | third_party/externals/libpng/pngrutil.c | match: exact
  ;; Initial table slot: 1752
  (func $fn_10401 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load8_u offset=11
    local.tee 3
    i32.const 7
    i32.add
    i32.const 3
    i32.shr_u
    local.set 4
    local.get 0
    i32.load offset=4
    local.set 8
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 121
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          local.get 2
          local.get 4
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          local.get 4
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        v128.load align=1
        i32.const 1
        i8x16.shr_u
        local.get 1
        v128.load align=1
        i8x16.add
        v128.store align=1
        local.get 4
        i32.const 48
        i32.and
        local.tee 3
        i32.const 16
        i32.ne
        if  ;; label = @3
          local.get 1
          i32.const 16
          i32.add
          local.get 2
          v128.load offset=16 align=1
          i32.const 1
          i8x16.shr_u
          local.get 1
          v128.load offset=16 align=1
          i8x16.add
          v128.store align=1
        end
        local.get 2
        local.get 3
        i32.add
        local.set 2
        local.get 1
        local.get 3
        i32.add
        local.set 1
        local.get 3
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 4
        i32.const 3
        i32.and
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.set 0
          br 1 (;@2;)
        end
        local.get 3
        local.set 0
        loop  ;; label = @3
          local.get 1
          local.get 1
          i32.load8_u
          local.get 2
          i32.load8_u
          i32.const 1
          i32.shr_u
          i32.add
          i32.store8
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 4
      i32.sub
      i32.const -3
      i32.ge_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        local.get 1
        i32.load8_u
        local.get 2
        i32.load8_u
        i32.const 1
        i32.shr_u
        i32.add
        i32.store8
        local.get 1
        local.get 1
        i32.load8_u offset=1
        local.get 2
        i32.load8_u offset=1
        i32.const 1
        i32.shr_u
        i32.add
        i32.store8 offset=1
        local.get 1
        local.get 1
        i32.load8_u offset=2
        local.get 2
        i32.load8_u offset=2
        i32.const 1
        i32.shr_u
        i32.add
        i32.store8 offset=2
        local.get 1
        local.get 1
        i32.load8_u offset=3
        local.get 2
        i32.load8_u offset=3
        i32.const 1
        i32.shr_u
        i32.add
        i32.store8 offset=3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 0
        i32.const 4
        i32.add
        local.tee 0
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 4
      local.get 8
      i32.eq
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      i32.const 0
      local.get 4
      i32.sub
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          local.get 4
          i32.sub
          local.tee 6
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          local.get 6
          i32.add
          i32.lt_u
          local.get 2
          local.get 1
          local.get 6
          i32.add
          local.tee 0
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          local.get 8
          local.get 4
          i32.const 1
          i32.shl
          i32.sub
          i32.add
          i32.lt_u
          local.get 1
          local.get 7
          i32.add
          local.get 0
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 2
          local.get 6
          i32.const -16
          i32.and
          local.tee 3
          i32.add
          local.set 5
          local.get 1
          local.get 3
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 1
            local.get 9
            i32.add
            local.tee 10
            local.get 10
            v128.load align=1
            local.get 7
            local.get 10
            i32.add
            v128.load align=1
            local.tee 11
            local.get 2
            local.get 9
            i32.add
            v128.load align=1
            local.tee 12
            v128.and
            local.get 11
            local.get 12
            v128.xor
            i32.const 1
            i8x16.shr_u
            i8x16.add
            i8x16.add
            v128.store align=1
            local.get 9
            i32.const 16
            i32.add
            local.tee 9
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 6
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 0
        local.get 2
        local.set 5
      end
      local.get 8
      local.get 3
      i32.const -1
      i32.xor
      i32.add
      local.get 6
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load8_u
        local.get 0
        local.get 7
        i32.add
        i32.load8_u
        local.get 5
        i32.load8_u
        i32.add
        i32.const 1
        i32.shr_u
        i32.add
        i32.store8
        local.get 3
        i32.const 1
        i32.or
        local.set 3
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        local.get 0
        i32.const 1
        i32.add
        local.set 0
      end
      local.get 4
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.load8_u
        local.get 0
        local.get 7
        i32.add
        i32.load8_u
        local.get 5
        i32.load8_u
        i32.add
        i32.const 1
        i32.shr_u
        i32.add
        i32.store8
        local.get 0
        local.get 0
        i32.load8_u offset=1
        local.get 0
        i32.const 1
        i32.add
        local.get 7
        i32.add
        i32.load8_u
        local.get 5
        i32.load8_u offset=1
        i32.add
        i32.const 1
        i32.shr_u
        i32.add
        i32.store8 offset=1
        local.get 0
        i32.const 2
        i32.add
        local.set 0
        local.get 5
        i32.const 2
        i32.add
        local.set 5
        local.get 3
        i32.const 2
        i32.add
        local.tee 3
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10402
  ;; Public source: png_handle_IHDR | third_party/externals/libpng/pngrutil.c | match: exact
  ;; Initial table slot: 1751
  (func $fn_10402 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=208
    i32.const 1
    i32.or
    i32.store offset=208
    local.get 0
    local.get 2
    i32.const 3
    i32.add
    local.tee 3
    i32.const 13
    call $fn_452
    local.get 0
    local.get 3
    i32.const 13
    call $fn_317
    local.get 0
    i32.const 0
    i32.const 0
    call $fn_343
    drop
    block  ;; label = @1
      local.get 2
      i32.load8_u offset=3
      i32.const 24
      i32.shl
      local.tee 4
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 2
        i32.load8_u offset=7
        i32.const 24
        i32.shl
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 2
        i32.load8_u offset=5
        local.set 6
        local.get 2
        i32.load8_u offset=4
        local.set 11
        local.get 2
        i32.load8_u offset=6
        local.set 12
        local.get 2
        i32.load8_u offset=10
        local.set 13
        local.get 2
        i32.load8_u offset=8
        local.set 14
        local.get 2
        i32.load8_u offset=9
        local.set 15
        local.get 2
        i32.load8_u offset=15
        local.set 7
        local.get 2
        i32.load8_u offset=12
        local.set 5
        local.get 2
        i32.load8_u offset=14
        local.set 8
        local.get 2
        i32.load8_u offset=13
        local.set 9
        local.get 0
        local.get 2
        i32.load8_u offset=11
        local.tee 10
        i32.store8 offset=432
        local.get 0
        local.get 12
        local.get 11
        i32.const 16
        i32.shl
        i32.or
        local.get 6
        i32.const 8
        i32.shl
        i32.or
        local.get 4
        i32.or
        local.tee 4
        i32.store offset=352
        local.get 0
        local.get 9
        i32.store8 offset=768
        local.get 0
        local.get 8
        i32.store8 offset=740
        local.get 0
        local.get 5
        i32.store8 offset=431
        local.get 0
        local.get 7
        i32.store8 offset=428
        local.get 0
        local.get 13
        local.get 14
        i32.const 16
        i32.shl
        i32.or
        local.get 15
        i32.const 8
        i32.shl
        i32.or
        local.get 3
        i32.or
        local.tee 6
        i32.store offset=356
        local.get 0
        i32.const 1
        i64.const 1127008025379073
        local.get 5
        i64.extend_i32_u
        i64.const 3
        i64.shl
        i64.shr_u
        i32.wrap_i64
        local.get 5
        i32.const 7
        i32.ge_u
        select
        local.tee 3
        i32.store8 offset=435
        local.get 0
        local.get 3
        local.get 10
        i32.mul
        local.tee 3
        i32.store8 offset=434
        local.get 0
        block (result i32)  ;; label = @3
          local.get 3
          i32.const 255
          i32.and
          local.tee 3
          i32.const 8
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 3
            i32.shr_u
            local.get 4
            i32.mul
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.mul
          i32.const 7
          i32.add
          i32.const 3
          i32.shr_u
        end
        i32.store offset=368
        local.get 0
        local.get 1
        local.get 4
        local.get 6
        local.get 10
        local.get 5
        local.get 7
        local.get 9
        local.get 8
        call $fn_5600
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        i32.const 3
        return
      end
      local.get 0
      i32.const 61547
      call $fn_284
      unreachable
    end
    local.get 0
    i32.const 61547
    call $fn_284
    unreachable)
  ;; Function 10403
  ;; Initial table slot: 1808
  (func $fn_10403 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.store offset=192
    local.get 0
    local.get 0
    i32.load offset=216
    i32.const 1048576
    i32.or
    i32.store offset=216)
  ;; Function 10404
  ;; Initial table slot: 1804
  (func $fn_10404 (type 0) (param i32)
    (local i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load offset=212
      local.tee 1
      i32.const 64
      i32.and
      if  ;; label = @2
        local.get 0
        i32.const 46671
        call $fn_868
        return
      end
      local.get 0
      local.get 1
      i32.const 16384
      i32.or
      i32.store offset=212
      local.get 0
      local.get 0
      i32.load offset=216
      i32.const 20480
      i32.or
      i32.store offset=216
    end)
  ;; Function 10405
  ;; Public source: png_default_read_data | third_party/externals/libpng/pngrio.c | match: exact
  ;; Initial table slot: 1750
  (func $fn_10405 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      local.get 0
      i32.load offset=188
      call $fn_6016
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 39123
      call $fn_284
      unreachable
    end)
  ;; Function 10406
  ;; Public source: png_set_option | third_party/externals/libpng/png.c | match: exact
  ;; Initial table slot: 5458
  (func $fn_10406 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -15
      i32.and
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=664
      local.tee 0
      i32.const 3
      local.get 1
      i32.shl
      i32.const -1
      i32.xor
      i32.and
      i32.const 3
      i32.const 2
      local.get 2
      select
      local.get 1
      i32.shl
      i32.or
      i32.store offset=664
      local.get 0
      local.get 1
      i32.shr_u
      i32.const 3
      i32.and
      local.set 3
    end
    local.get 3)
  ;; Function 10407
  ;; Public source: png_user_version_check | third_party/externals/libpng/png.c | match: exact
  ;; Initial table slot: 1746
  (func $fn_10407 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 1
          i32.load8_u
          local.tee 2
          i32.const 49
          i32.ne
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=212
            i32.const 131072
            i32.or
            i32.store offset=212
          end
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=1
            local.tee 3
            i32.const 46
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=212
              i32.const 131072
              i32.or
              i32.store offset=212
            end
            local.get 3
            i32.const 46
            i32.eq
            local.get 2
            i32.const 46
            i32.eq
            i32.add
            local.tee 5
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=2
            local.tee 2
            i32.const 54
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=212
              i32.const 131072
              i32.or
              i32.store offset=212
            end
            local.get 5
            local.get 2
            i32.const 46
            i32.eq
            i32.add
            local.tee 3
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=3
            local.tee 2
            i32.const 46
            i32.eq
            local.tee 5
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=212
              i32.const 131072
              i32.or
              i32.store offset=212
            end
            local.get 3
            local.get 5
            i32.add
            local.tee 3
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=4
            local.tee 2
            i32.const 53
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=212
              i32.const 131072
              i32.or
              i32.store offset=212
            end
            local.get 3
            local.get 2
            i32.const 46
            i32.eq
            i32.add
            local.tee 3
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=5
            local.tee 2
            i32.const 54
            i32.ne
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=212
              i32.const 131072
              i32.or
              i32.store offset=212
            end
            local.get 3
            local.get 2
            i32.const 46
            i32.eq
            i32.add
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=6
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load offset=212
            i32.const 131072
            i32.or
            i32.store offset=212
          end
          i32.const 1
          local.get 0
          i32.load8_u offset=214
          i32.const 2
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          drop
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=212
        i32.const 131072
        i32.or
        i32.store offset=212
      end
      local.get 4
      i32.const 128
      local.get 4
      i32.const 128
      local.get 4
      i32.const 128
      local.get 4
      i32.const 128
      i32.const 0
      i32.const 108422
      call $fn_974
      local.get 1
      call $fn_974
      i32.const 114549
      call $fn_974
      i32.const 105318
      call $fn_974
      drop
      local.get 0
      local.get 4
      call $via_image_encode_to_bytes_321
      i32.const 0
    end
    local.get 4
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 10408
  ;; Initial table slot: 1748
  (func $fn_10408 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $via_image_encode_to_bytes_294)
  ;; Function 10409
  ;; Public source: png_zalloc | third_party/externals/libpng/png.c | match: exact
  ;; Initial table slot: 1749
  (func $fn_10409 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    if (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        local.get 2
        i32.div_u
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        i32.const 111240
        call $via_image_encode_to_bytes_321
        i32.const 0
        return
      end
      local.get 0
      local.get 1
      local.get 2
      i32.mul
      call $fn_759
    else
      i32.const 0
    end)
  ;; Function 10410
  ;; Initial table slot: 4871
  (func $fn_10410 (type 2) (param i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=288
    end)
  ;; Function 10411
  ;; Public source: png_set_filter | third_party/externals/libpng/pngwrite.c | match: exact
  ;; Initial table slot: 4870
  (func $fn_10411 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      if  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 0
          i32.load8_u offset=736
          i32.const 4
          i32.and
          i32.const 2
          i32.shr_u
          local.get 1
          i32.const 64
          i32.eq
          i32.and
          i32.eqz
          br_if 2 (;@1;)
        end
        i32.const 8
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 255
                      i32.and
                      br_table 6 (;@3;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;) 0 (;@9;) 0 (;@9;) 0 (;@9;) 5 (;@4;)
                    end
                    local.get 0
                    i32.const 106708
                    call $fn_868
                    br 5 (;@3;)
                  end
                  i32.const 16
                  local.set 1
                  br 4 (;@3;)
                end
                i32.const 32
                local.set 1
                br 3 (;@3;)
              end
              i32.const 64
              local.set 1
              br 2 (;@3;)
            end
            i32.const 128
            local.set 1
            br 1 (;@3;)
          end
          local.get 2
          local.set 1
        end
        local.get 0
        local.get 1
        i32.store8 offset=430
        block  ;; label = @3
          local.get 0
          i32.load offset=388
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 2
            i32.const -225
            i32.and
            local.get 2
            local.get 0
            i32.load offset=356
            i32.const 1
            i32.eq
            select
            local.tee 1
            i32.const -209
            i32.and
            local.get 1
            local.get 0
            i32.load offset=352
            i32.const 1
            i32.eq
            select
            local.tee 2
            i32.const 224
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=384
            br_if 0 (;@4;)
            local.get 0
            i32.const 29293
            call $fn_1546
            local.get 2
            i32.const -225
            i32.and
            local.set 2
          end
          local.get 0
          i32.load offset=352
          local.set 1
          block (result i32)  ;; label = @4
            local.get 0
            i32.load8_u offset=433
            local.get 0
            i32.load8_u offset=436
            i32.mul
            local.tee 3
            i32.const 8
            i32.ge_u
            if  ;; label = @5
              local.get 1
              local.get 3
              i32.const 3
              i32.shr_u
              i32.mul
              br 1 (;@4;)
            end
            local.get 1
            local.get 3
            i32.mul
            i32.const 7
            i32.add
            i32.const 3
            i32.shr_u
          end
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          i32.load offset=392
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 0
            local.get 1
            call $fn_693
            i32.store offset=392
          end
          local.get 2
          i32.const 4
          i32.shr_u
          i32.const 1
          i32.and
          local.get 2
          i32.const 5
          i32.shr_u
          i32.const 1
          i32.and
          i32.add
          local.get 2
          i32.const 6
          i32.shr_u
          i32.const 1
          i32.and
          i32.add
          local.get 2
          i32.const 7
          i32.shr_u
          i32.const 1
          i32.and
          i32.add
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=396
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          local.get 1
          call $fn_693
          i32.store offset=396
        end
        local.get 0
        local.get 2
        i32.store8 offset=430
      end
      return
    end
    local.get 0
    i32.const 63972
    call $fn_284
    unreachable)
  ;; Function 10412
  ;; Initial table slot: 4909
  (func $fn_10412 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 3
        global.get 0
        i32.const 16
        i32.sub
        local.tee 17
        global.set 0
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 0
                  i32.load offset=376
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=429
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=209
                  i32.const 4
                  i32.and
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 0
                  i32.load offset=352
                  local.set 4
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load8_u offset=433
                    local.get 0
                    i32.load8_u offset=436
                    i32.mul
                    local.tee 5
                    i32.const 8
                    i32.ge_u
                    if  ;; label = @9
                      local.get 4
                      local.get 5
                      i32.const 3
                      i32.shr_u
                      i32.mul
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 5
                    i32.mul
                    i32.const 7
                    i32.add
                    i32.const 3
                    i32.shr_u
                  end
                  local.set 4
                  local.get 0
                  local.get 5
                  i32.store8 offset=438
                  local.get 0
                  local.get 0
                  i32.load8_u offset=434
                  i32.store8 offset=439
                  local.get 0
                  local.get 0
                  local.get 4
                  i32.const 1
                  i32.add
                  local.tee 4
                  call $fn_693
                  local.tee 5
                  i32.store offset=388
                  local.get 5
                  i32.const 0
                  i32.store8
                  local.get 0
                  local.get 0
                  i32.load8_u offset=430
                  local.tee 5
                  i32.const 31
                  i32.and
                  local.get 5
                  local.get 0
                  i32.load offset=356
                  i32.const 1
                  i32.eq
                  select
                  local.tee 5
                  i32.const 47
                  i32.and
                  local.get 5
                  local.get 0
                  i32.load offset=352
                  i32.const 1
                  i32.eq
                  select
                  local.tee 5
                  i32.const 8
                  local.get 5
                  select
                  local.tee 5
                  i32.store8 offset=430
                  block  ;; label = @8
                    local.get 5
                    i32.const 16
                    i32.lt_u
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=392
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 0
                      local.get 4
                      call $fn_693
                      i32.store offset=392
                      local.get 5
                      i32.const 5
                      i32.shr_u
                      i32.const 1
                      i32.and
                      local.get 5
                      i32.const 7
                      i32.shr_u
                      i32.add
                      local.get 5
                      i32.const 4
                      i32.shr_u
                      i32.const 1
                      i32.and
                      i32.add
                      local.get 5
                      i32.const 6
                      i32.shr_u
                      i32.const 1
                      i32.and
                      i32.add
                      i32.const 2
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 0
                      local.get 4
                      call $fn_693
                      i32.store offset=396
                    end
                    local.get 5
                    i32.const 32
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 0
                    local.get 4
                    call $fn_1783
                    i32.store offset=384
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=428
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=356
                        local.set 5
                        local.get 0
                        i32.load8_u offset=216
                        i32.const 2
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          local.get 5
                          i32.const 7
                          i32.add
                          i32.const 3
                          i32.shr_u
                          i32.store offset=360
                          local.get 0
                          local.get 0
                          i32.load offset=352
                          i32.const 7
                          i32.add
                          i32.const 3
                          i32.shr_u
                          i32.store offset=364
                          br 3 (;@8;)
                        end
                        local.get 0
                        local.get 5
                        i32.store offset=360
                        br 1 (;@9;)
                      end
                      local.get 0
                      local.get 0
                      i32.load offset=356
                      i32.store offset=360
                    end
                    local.get 0
                    local.get 0
                    i32.load offset=352
                    i32.store offset=364
                  end
                end
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=428
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=216
                  i32.const 2
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 0
                                i32.load8_u offset=429
                                br_table 0 (;@14;) 1 (;@13;) 2 (;@12;) 3 (;@11;) 4 (;@10;) 5 (;@9;) 6 (;@8;) 7 (;@7;)
                              end
                              local.get 0
                              i32.load8_u offset=376
                              i32.const 7
                              i32.and
                              i32.eqz
                              br_if 6 (;@7;)
                              local.get 0
                              call $fn_1229
                              br 7 (;@6;)
                            end
                            local.get 0
                            i32.load8_u offset=376
                            i32.const 7
                            i32.and
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=352
                              i32.const 4
                              i32.gt_u
                              br_if 6 (;@7;)
                            end
                            local.get 0
                            call $fn_1229
                            br 6 (;@6;)
                          end
                          local.get 0
                          i32.load offset=376
                          i32.const 7
                          i32.and
                          i32.const 4
                          i32.eq
                          br_if 4 (;@7;)
                          local.get 0
                          call $fn_1229
                          br 5 (;@6;)
                        end
                        local.get 0
                        i32.load8_u offset=376
                        i32.const 3
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=352
                          i32.const 2
                          i32.gt_u
                          br_if 4 (;@7;)
                        end
                        local.get 0
                        call $fn_1229
                        br 4 (;@6;)
                      end
                      local.get 0
                      i32.load offset=376
                      i32.const 3
                      i32.and
                      i32.const 2
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 0
                      call $fn_1229
                      br 3 (;@6;)
                    end
                    local.get 0
                    i32.load8_u offset=376
                    i32.const 1
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=352
                      i32.const 1
                      i32.gt_u
                      br_if 2 (;@7;)
                    end
                    local.get 0
                    call $fn_1229
                    br 2 (;@6;)
                  end
                  local.get 0
                  i32.load8_u offset=376
                  i32.const 1
                  i32.and
                  br_if 0 (;@7;)
                  local.get 0
                  call $fn_1229
                  br 1 (;@6;)
                end
                local.get 17
                local.get 0
                i32.load8_u offset=431
                i32.store8 offset=12
                local.get 17
                local.get 0
                i32.load offset=364
                local.tee 5
                i32.store offset=4
                local.get 17
                local.get 0
                i32.load8_u offset=436
                local.tee 4
                i32.store8 offset=14
                local.get 17
                local.get 0
                i32.load8_u offset=433
                local.tee 7
                i32.store8 offset=13
                local.get 17
                local.get 4
                local.get 7
                i32.mul
                local.tee 4
                i32.store8 offset=15
                local.get 17
                block (result i32)  ;; label = @7
                  local.get 4
                  i32.const 255
                  i32.and
                  local.tee 4
                  i32.const 8
                  i32.ge_u
                  if  ;; label = @8
                    local.get 4
                    i32.const 3
                    i32.shr_u
                    local.get 5
                    i32.mul
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 5
                  i32.mul
                  i32.const 7
                  i32.add
                  i32.const 3
                  i32.shr_u
                end
                local.tee 5
                i32.store offset=8
                local.get 5
                if  ;; label = @7
                  local.get 0
                  i32.load offset=388
                  i32.const 1
                  i32.add
                  local.get 3
                  local.get 5
                  memory.copy
                end
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=428
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=429
                  local.tee 8
                  i32.const 5
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=216
                  i32.const 2
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=388
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 8
                  i32.const 5
                  i32.le_u
                  if  ;; label = @8
                    local.get 17
                    i32.load offset=4
                    local.set 11
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 17
                                  i32.load8_u offset=15
                                  local.tee 5
                                  i32.const 1
                                  i32.sub
                                  br_table 0 (;@15;) 1 (;@14;) 3 (;@12;) 2 (;@13;) 3 (;@12;)
                                end
                                local.get 11
                                local.get 8
                                i32.const 311525
                                i32.add
                                i32.load8_u
                                local.tee 3
                                i32.le_u
                                br_if 5 (;@9;)
                                local.get 8
                                i32.const 311518
                                i32.add
                                i32.load8_u
                                local.set 9
                                local.get 4
                                local.set 5
                                local.get 3
                                local.set 6
                                loop  ;; label = @15
                                  local.get 4
                                  local.get 6
                                  i32.const 3
                                  i32.shr_u
                                  i32.add
                                  i32.load8_u
                                  local.get 6
                                  i32.const -1
                                  i32.xor
                                  i32.const 7
                                  i32.and
                                  i32.shr_u
                                  i32.const 7
                                  i32.shl
                                  i32.const 128
                                  i32.and
                                  local.set 7
                                  local.get 6
                                  local.get 9
                                  i32.add
                                  local.tee 6
                                  local.get 11
                                  i32.ge_u
                                  br_if 5 (;@10;)
                                  local.get 4
                                  local.get 6
                                  i32.const 3
                                  i32.shr_u
                                  i32.add
                                  i32.load8_u
                                  local.get 6
                                  i32.const -1
                                  i32.xor
                                  i32.const 7
                                  i32.and
                                  i32.shr_u
                                  i32.const 6
                                  i32.shl
                                  i32.const 64
                                  i32.and
                                  local.get 7
                                  i32.or
                                  local.set 7
                                  local.get 6
                                  local.get 9
                                  i32.add
                                  local.tee 6
                                  local.get 11
                                  i32.ge_u
                                  br_if 5 (;@10;)
                                  local.get 4
                                  local.get 6
                                  i32.const 3
                                  i32.shr_u
                                  i32.add
                                  i32.load8_u
                                  local.get 6
                                  i32.const -1
                                  i32.xor
                                  i32.const 7
                                  i32.and
                                  i32.shr_u
                                  i32.const 5
                                  i32.shl
                                  i32.const 32
                                  i32.and
                                  local.get 7
                                  i32.or
                                  local.set 7
                                  local.get 6
                                  local.get 9
                                  i32.add
                                  local.tee 6
                                  local.get 11
                                  i32.ge_u
                                  br_if 5 (;@10;)
                                  local.get 4
                                  local.get 6
                                  i32.const 3
                                  i32.shr_u
                                  i32.add
                                  i32.load8_u
                                  local.get 6
                                  i32.const -1
                                  i32.xor
                                  i32.const 7
                                  i32.and
                                  i32.shr_u
                                  i32.const 4
                                  i32.shl
                                  i32.const 16
                                  i32.and
                                  local.get 7
                                  i32.or
                                  local.set 7
                                  local.get 6
                                  local.get 9
                                  i32.add
                                  local.tee 6
                                  local.get 11
                                  i32.ge_u
                                  br_if 5 (;@10;)
                                  local.get 4
                                  local.get 6
                                  i32.const 3
                                  i32.shr_u
                                  i32.add
                                  i32.load8_u
                                  local.get 6
                                  i32.const -1
                                  i32.xor
                                  i32.const 7
                                  i32.and
                                  i32.shr_u
                                  i32.const 3
                                  i32.shl
                                  i32.const 8
                                  i32.and
                                  local.get 7
                                  i32.or
                                  local.set 7
                                  local.get 6
                                  local.get 9
                                  i32.add
                                  local.tee 6
                                  local.get 11
                                  i32.ge_u
                                  br_if 5 (;@10;)
                                  local.get 4
                                  local.get 6
                                  i32.const 3
                                  i32.shr_u
                                  i32.add
                                  i32.load8_u
                                  local.get 6
                                  i32.const -1
                                  i32.xor
                                  i32.const 7
                                  i32.and
                                  i32.shr_u
                                  i32.const 2
                                  i32.shl
                                  i32.const 4
                                  i32.and
                                  local.get 7
                                  i32.or
                                  local.set 7
                                  local.get 6
                                  local.get 9
                                  i32.add
                                  local.tee 6
                                  local.get 11
                                  i32.ge_u
                                  br_if 5 (;@10;)
                                  local.get 4
                                  local.get 6
                                  i32.const 3
                                  i32.shr_u
                                  i32.add
                                  i32.load8_u
                                  local.get 6
                                  i32.const -1
                                  i32.xor
                                  i32.const 7
                                  i32.and
                                  i32.shr_u
                                  i32.const 1
                                  i32.shl
                                  i32.const 2
                                  i32.and
                                  local.get 7
                                  i32.or
                                  local.set 7
                                  local.get 6
                                  local.get 9
                                  i32.add
                                  local.tee 6
                                  local.get 11
                                  i32.ge_u
                                  br_if 5 (;@10;)
                                  local.get 5
                                  local.get 4
                                  local.get 6
                                  i32.const 3
                                  i32.shr_u
                                  i32.add
                                  i32.load8_u
                                  local.get 6
                                  i32.const -1
                                  i32.xor
                                  i32.const 7
                                  i32.and
                                  i32.shr_u
                                  i32.const 1
                                  i32.and
                                  local.get 7
                                  i32.or
                                  i32.store8
                                  local.get 5
                                  i32.const 1
                                  i32.add
                                  local.set 5
                                  local.get 6
                                  local.get 9
                                  i32.add
                                  local.tee 6
                                  local.get 11
                                  i32.lt_u
                                  br_if 0 (;@15;)
                                end
                                br 5 (;@9;)
                              end
                              local.get 11
                              local.get 8
                              i32.const 311525
                              i32.add
                              i32.load8_u
                              local.tee 3
                              i32.le_u
                              br_if 4 (;@9;)
                              local.get 8
                              i32.const 311518
                              i32.add
                              i32.load8_u
                              local.set 9
                              local.get 4
                              local.set 5
                              local.get 3
                              local.set 6
                              loop  ;; label = @14
                                local.get 4
                                local.get 6
                                i32.const 2
                                i32.shr_u
                                i32.add
                                i32.load8_u
                                local.get 6
                                i32.const -1
                                i32.xor
                                i32.const 1
                                i32.shl
                                i32.const 6
                                i32.and
                                i32.shr_u
                                i32.const 6
                                i32.shl
                                i32.const 192
                                i32.and
                                local.set 7
                                local.get 6
                                local.get 9
                                i32.add
                                local.tee 6
                                local.get 11
                                i32.ge_u
                                br_if 4 (;@10;)
                                local.get 4
                                local.get 6
                                i32.const 2
                                i32.shr_u
                                i32.add
                                i32.load8_u
                                local.get 6
                                i32.const -1
                                i32.xor
                                i32.const 1
                                i32.shl
                                i32.const 6
                                i32.and
                                i32.shr_u
                                i32.const 4
                                i32.shl
                                i32.const 48
                                i32.and
                                local.get 7
                                i32.or
                                local.set 7
                                local.get 6
                                local.get 9
                                i32.add
                                local.tee 6
                                local.get 11
                                i32.ge_u
                                br_if 4 (;@10;)
                                local.get 4
                                local.get 6
                                i32.const 2
                                i32.shr_u
                                i32.add
                                i32.load8_u
                                local.get 6
                                i32.const -1
                                i32.xor
                                i32.const 1
                                i32.shl
                                i32.const 6
                                i32.and
                                i32.shr_u
                                i32.const 2
                                i32.shl
                                i32.const 12
                                i32.and
                                local.get 7
                                i32.or
                                local.set 7
                                local.get 6
                                local.get 9
                                i32.add
                                local.tee 6
                                local.get 11
                                i32.ge_u
                                br_if 4 (;@10;)
                                local.get 5
                                local.get 4
                                local.get 6
                                i32.const 2
                                i32.shr_u
                                i32.add
                                i32.load8_u
                                local.get 6
                                i32.const -1
                                i32.xor
                                i32.const 1
                                i32.shl
                                i32.const 6
                                i32.and
                                i32.shr_u
                                i32.const 3
                                i32.and
                                local.get 7
                                i32.or
                                i32.store8
                                local.get 5
                                i32.const 1
                                i32.add
                                local.set 5
                                local.get 6
                                local.get 9
                                i32.add
                                local.tee 6
                                local.get 11
                                i32.lt_u
                                br_if 0 (;@14;)
                              end
                              br 4 (;@9;)
                            end
                            local.get 11
                            local.get 8
                            i32.const 311525
                            i32.add
                            i32.load8_u
                            local.tee 3
                            i32.le_u
                            br_if 3 (;@9;)
                            local.get 8
                            i32.const 311518
                            i32.add
                            i32.load8_u
                            local.set 6
                            local.get 3
                            local.set 7
                            local.get 4
                            local.set 5
                            loop  ;; label = @13
                              local.get 4
                              local.get 7
                              i32.const 1
                              i32.shr_u
                              i32.add
                              i32.load8_u
                              local.get 7
                              i32.const -1
                              i32.xor
                              i32.const 2
                              i32.shl
                              i32.const 4
                              i32.and
                              i32.shr_u
                              i32.const 4
                              i32.shl
                              local.set 9
                              local.get 6
                              local.get 7
                              i32.add
                              local.tee 7
                              local.get 11
                              i32.ge_u
                              br_if 2 (;@11;)
                              local.get 5
                              local.get 4
                              local.get 7
                              i32.const 1
                              i32.shr_u
                              i32.add
                              i32.load8_u
                              local.get 7
                              i32.const -1
                              i32.xor
                              i32.const 2
                              i32.shl
                              i32.const 4
                              i32.and
                              i32.shr_u
                              i32.const 15
                              i32.and
                              local.get 9
                              i32.or
                              i32.store8
                              local.get 5
                              i32.const 1
                              i32.add
                              local.set 5
                              local.get 6
                              local.get 7
                              i32.add
                              local.tee 7
                              local.get 11
                              i32.lt_u
                              br_if 0 (;@13;)
                            end
                            br 3 (;@9;)
                          end
                          local.get 11
                          local.get 8
                          i32.const 311525
                          i32.add
                          i32.load8_u
                          local.tee 3
                          i32.le_u
                          br_if 2 (;@9;)
                          local.get 5
                          i32.const 3
                          i32.shr_u
                          local.set 6
                          local.get 8
                          i32.const 311518
                          i32.add
                          i32.load8_u
                          local.set 9
                          local.get 3
                          local.set 5
                          local.get 4
                          local.set 7
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 7
                              local.get 4
                              local.get 5
                              local.get 6
                              i32.mul
                              i32.add
                              local.tee 10
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 6
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 7
                              local.get 10
                              local.get 6
                              memory.copy
                            end
                            local.get 6
                            local.get 7
                            i32.add
                            local.set 7
                            local.get 5
                            local.get 9
                            i32.add
                            local.tee 5
                            local.get 11
                            i32.lt_u
                            br_if 0 (;@12;)
                          end
                          br 2 (;@9;)
                        end
                        local.get 9
                        i32.const 240
                        i32.and
                        local.set 7
                      end
                      local.get 5
                      local.get 7
                      i32.store8
                    end
                    local.get 17
                    local.get 8
                    i32.const 311518
                    i32.add
                    i32.load8_u
                    local.tee 5
                    local.get 17
                    i32.load offset=4
                    i32.add
                    local.get 3
                    i32.const -1
                    i32.xor
                    i32.add
                    local.get 5
                    i32.div_u
                    local.tee 5
                    i32.store offset=4
                    local.get 17
                    block (result i32)  ;; label = @9
                      local.get 17
                      i32.load8_u offset=15
                      local.tee 4
                      i32.const 8
                      i32.ge_u
                      if  ;; label = @10
                        local.get 4
                        i32.const 3
                        i32.shr_u
                        local.get 5
                        i32.mul
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 5
                      i32.mul
                      i32.const 7
                      i32.add
                      i32.const 3
                      i32.shr_u
                    end
                    i32.store offset=8
                  end
                  local.get 17
                  i32.load offset=4
                  br_if 0 (;@7;)
                  local.get 0
                  call $fn_1229
                  br 1 (;@6;)
                end
                local.get 0
                i32.load offset=216
                local.tee 3
                if  ;; label = @7
                  local.get 17
                  i32.const 4
                  i32.add
                  local.set 11
                  i32.const 0
                  local.set 5
                  i32.const 0
                  local.set 7
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 8
                  global.set 0
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 3
                      i32.const 1048576
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=196
                      local.tee 4
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 11
                      local.get 0
                      i32.load offset=388
                      i32.const 1
                      i32.add
                      local.get 4
                      call_indirect (type 4)
                      local.get 0
                      i32.load offset=216
                      local.set 3
                    end
                    local.get 3
                    i32.const 32768
                    i32.and
                    if  ;; label = @9
                      local.get 11
                      local.get 0
                      i32.load offset=388
                      i32.const 1
                      i32.add
                      local.get 0
                      i32.load offset=212
                      i32.const -1
                      i32.xor
                      i32.const 7
                      i32.shr_u
                      i32.const 1
                      i32.and
                      call $fn_3483
                      local.get 0
                      i32.load offset=216
                      local.set 3
                    end
                    local.get 3
                    i32.const 65536
                    i32.and
                    if  ;; label = @9
                      local.get 11
                      local.get 0
                      i32.load offset=388
                      i32.const 1
                      i32.add
                      call $fn_5594
                      local.get 0
                      i32.load offset=216
                      local.set 3
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 4
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 11
                      i32.load8_u offset=9
                      i32.const 8
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 11
                      i32.load8_u offset=10
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=388
                      i32.const 1
                      i32.add
                      local.set 4
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 0
                                  i32.load8_u offset=432
                                  local.tee 9
                                  i32.const 1
                                  i32.sub
                                  br_table 0 (;@15;) 1 (;@14;) 5 (;@10;) 2 (;@13;) 5 (;@10;)
                                end
                                local.get 11
                                i32.load
                                local.tee 7
                                i32.eqz
                                br_if 4 (;@10;)
                                local.get 4
                                local.set 6
                                loop  ;; label = @15
                                  i32.const 128
                                  i32.const 0
                                  local.get 4
                                  i32.load8_u
                                  select
                                  local.set 3
                                  local.get 5
                                  i32.const 1
                                  i32.or
                                  local.get 7
                                  i32.eq
                                  br_if 3 (;@12;)
                                  i32.const 64
                                  i32.const 0
                                  local.get 4
                                  i32.load8_u offset=1
                                  select
                                  local.get 3
                                  i32.or
                                  local.set 3
                                  local.get 5
                                  i32.const 2
                                  i32.or
                                  local.get 7
                                  i32.eq
                                  br_if 3 (;@12;)
                                  i32.const 32
                                  i32.const 0
                                  local.get 4
                                  i32.load8_u offset=2
                                  select
                                  local.get 3
                                  i32.or
                                  local.set 3
                                  local.get 5
                                  i32.const 3
                                  i32.or
                                  local.get 7
                                  i32.eq
                                  br_if 3 (;@12;)
                                  i32.const 16
                                  i32.const 0
                                  local.get 4
                                  i32.load8_u offset=3
                                  select
                                  local.get 3
                                  i32.or
                                  local.set 3
                                  local.get 5
                                  i32.const 4
                                  i32.or
                                  local.get 7
                                  i32.eq
                                  br_if 3 (;@12;)
                                  i32.const 8
                                  i32.const 0
                                  local.get 4
                                  i32.load8_u offset=4
                                  select
                                  local.get 3
                                  i32.or
                                  local.set 3
                                  local.get 5
                                  i32.const 5
                                  i32.or
                                  local.get 7
                                  i32.eq
                                  br_if 3 (;@12;)
                                  i32.const 4
                                  i32.const 0
                                  local.get 4
                                  i32.load8_u offset=5
                                  select
                                  local.get 3
                                  i32.or
                                  local.set 3
                                  local.get 5
                                  i32.const 6
                                  i32.or
                                  local.get 7
                                  i32.eq
                                  br_if 3 (;@12;)
                                  i32.const 2
                                  i32.const 0
                                  local.get 4
                                  i32.load8_u offset=6
                                  select
                                  local.get 3
                                  i32.or
                                  local.set 3
                                  local.get 5
                                  i32.const 7
                                  i32.or
                                  local.get 7
                                  i32.eq
                                  br_if 3 (;@12;)
                                  local.get 6
                                  local.get 3
                                  local.get 4
                                  i32.load8_u offset=7
                                  i32.const 0
                                  i32.ne
                                  i32.or
                                  i32.store8
                                  local.get 6
                                  i32.const 1
                                  i32.add
                                  local.set 6
                                  local.get 4
                                  i32.const 8
                                  i32.add
                                  local.set 4
                                  local.get 5
                                  i32.const 8
                                  i32.add
                                  local.tee 5
                                  local.get 7
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                br 4 (;@10;)
                              end
                              local.get 11
                              i32.load
                              local.tee 6
                              i32.eqz
                              br_if 3 (;@10;)
                              local.get 4
                              local.set 5
                              loop  ;; label = @14
                                local.get 5
                                i32.load8_u
                                i32.const 6
                                i32.shl
                                local.set 3
                                local.get 7
                                i32.const 1
                                i32.or
                                local.get 6
                                i32.eq
                                br_if 3 (;@11;)
                                local.get 3
                                local.get 5
                                i32.load8_u offset=1
                                i32.const 4
                                i32.shl
                                i32.const 48
                                i32.and
                                i32.or
                                local.set 3
                                local.get 7
                                i32.const 2
                                i32.or
                                local.get 6
                                i32.eq
                                br_if 3 (;@11;)
                                local.get 3
                                local.get 5
                                i32.load8_u offset=2
                                i32.const 2
                                i32.shl
                                i32.const 12
                                i32.and
                                i32.or
                                local.set 3
                                local.get 7
                                i32.const 3
                                i32.or
                                local.get 6
                                i32.eq
                                br_if 3 (;@11;)
                                local.get 4
                                local.get 5
                                i32.load8_u offset=3
                                i32.const 3
                                i32.and
                                local.get 3
                                i32.or
                                i32.store8
                                local.get 5
                                i32.const 4
                                i32.add
                                local.set 5
                                local.get 4
                                i32.const 1
                                i32.add
                                local.set 4
                                local.get 7
                                i32.const 4
                                i32.add
                                local.tee 7
                                local.get 6
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              br 3 (;@10;)
                            end
                            local.get 11
                            i32.load
                            local.tee 6
                            i32.eqz
                            br_if 2 (;@10;)
                            local.get 4
                            local.set 5
                            loop  ;; label = @13
                              local.get 5
                              i32.load8_u
                              i32.const 4
                              i32.shl
                              local.set 3
                              local.get 7
                              i32.const 1
                              i32.or
                              local.get 6
                              i32.eq
                              br_if 2 (;@11;)
                              local.get 4
                              local.get 5
                              i32.load8_u offset=1
                              i32.const 15
                              i32.and
                              local.get 3
                              i32.or
                              i32.store8
                              local.get 5
                              i32.const 2
                              i32.add
                              local.set 5
                              local.get 4
                              i32.const 1
                              i32.add
                              local.set 4
                              local.get 7
                              i32.const 2
                              i32.add
                              local.tee 7
                              local.get 6
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            br 2 (;@10;)
                          end
                          local.get 6
                          local.set 4
                        end
                        local.get 4
                        local.get 3
                        i32.store8
                      end
                      local.get 11
                      local.get 9
                      i32.store8 offset=9
                      local.get 11
                      local.get 11
                      i32.load8_u offset=10
                      local.get 9
                      i32.mul
                      local.tee 4
                      i32.store8 offset=11
                      local.get 11
                      i32.load
                      local.set 5
                      local.get 11
                      block (result i32)  ;; label = @10
                        local.get 4
                        i32.const 255
                        i32.and
                        local.tee 4
                        i32.const 8
                        i32.ge_u
                        if  ;; label = @11
                          local.get 4
                          i32.const 3
                          i32.shr_u
                          local.get 5
                          i32.mul
                          br 1 (;@10;)
                        end
                        local.get 4
                        local.get 5
                        i32.mul
                        i32.const 7
                        i32.add
                        i32.const 3
                        i32.shr_u
                      end
                      i32.store offset=4
                      local.get 0
                      i32.load offset=216
                      local.set 3
                    end
                    local.get 3
                    i32.const 16
                    i32.and
                    if  ;; label = @9
                      local.get 11
                      local.get 0
                      i32.load offset=388
                      i32.const 1
                      i32.add
                      call $fn_5595
                      local.get 0
                      i32.load offset=216
                      local.set 3
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 8
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 11
                      i32.load8_u offset=8
                      local.tee 7
                      i32.const 3
                      i32.eq
                      br_if 0 (;@9;)
                      local.get 11
                      i32.load8_u offset=9
                      local.set 4
                      block (result i32)  ;; label = @10
                        local.get 7
                        i32.const 2
                        i32.and
                        if  ;; label = @11
                          local.get 8
                          i32.const 12
                          i32.or
                          local.set 6
                          local.get 0
                          i32.load8_u offset=565
                          local.set 5
                          local.get 8
                          local.get 0
                          i32.load8_u offset=566
                          local.tee 3
                          i32.store offset=4
                          local.get 8
                          local.get 4
                          local.get 3
                          i32.sub
                          i32.store offset=20
                          local.get 8
                          local.get 0
                          i32.load8_u offset=567
                          local.tee 3
                          i32.store offset=8
                          local.get 8
                          local.get 4
                          local.get 3
                          i32.sub
                          i32.store offset=24
                          i32.const 3
                          local.set 9
                          local.get 8
                          i32.const 16
                          i32.add
                          i32.const 12
                          i32.or
                          br 1 (;@10;)
                        end
                        local.get 8
                        i32.const 4
                        i32.or
                        local.set 6
                        local.get 0
                        i32.load8_u offset=568
                        local.set 5
                        i32.const 1
                        local.set 9
                        local.get 8
                        i32.const 16
                        i32.add
                        i32.const 4
                        i32.or
                      end
                      local.set 3
                      local.get 0
                      i32.load offset=388
                      local.get 8
                      local.get 5
                      i32.const 255
                      i32.and
                      local.tee 10
                      i32.store
                      local.get 8
                      local.get 4
                      local.get 10
                      i32.sub
                      local.tee 5
                      i32.store offset=16
                      local.get 7
                      i32.const 4
                      i32.and
                      if  ;; label = @10
                        local.get 3
                        local.get 4
                        local.get 0
                        i32.load8_u offset=569
                        local.tee 3
                        i32.sub
                        i32.store
                        local.get 6
                        local.get 3
                        i32.store
                        local.get 9
                        i32.const 1
                        i32.add
                        local.set 9
                      end
                      i32.const 1
                      i32.add
                      local.set 7
                      block  ;; label = @10
                        local.get 4
                        i32.const 7
                        i32.le_u
                        if  ;; label = @11
                          local.get 11
                          i32.load offset=4
                          local.tee 6
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 4
                          if  ;; label = @12
                            i32.const 85
                            i32.const 255
                            i32.const 17
                            i32.const 255
                            local.get 0
                            i32.load8_u offset=568
                            local.tee 3
                            i32.const 3
                            i32.eq
                            select
                            local.get 4
                            i32.const 4
                            i32.ne
                            select
                            local.tee 9
                            local.get 3
                            i32.const 1
                            i32.eq
                            select
                            local.get 9
                            local.get 4
                            i32.const 2
                            i32.eq
                            select
                            local.set 12
                            local.get 6
                            i32.const 1
                            i32.ne
                            if  ;; label = @13
                              local.get 6
                              i32.const -2
                              i32.and
                              local.set 14
                              i32.const 0
                              local.set 9
                              loop  ;; label = @14
                                local.get 7
                                i32.load8_u
                                local.set 13
                                local.get 5
                                local.set 3
                                i32.const 0
                                local.set 4
                                loop  ;; label = @15
                                  local.get 13
                                  local.get 3
                                  i32.shl
                                  local.get 13
                                  i32.const 0
                                  local.get 3
                                  i32.sub
                                  i32.shr_u
                                  local.get 12
                                  i32.and
                                  local.get 3
                                  i32.const 0
                                  i32.gt_s
                                  local.tee 15
                                  select
                                  local.get 4
                                  i32.or
                                  local.set 4
                                  local.get 3
                                  local.get 10
                                  i32.sub
                                  local.set 3
                                  local.get 15
                                  br_if 0 (;@15;)
                                end
                                local.get 7
                                local.get 4
                                i32.store8
                                local.get 7
                                i32.load8_u offset=1
                                local.set 13
                                i32.const 0
                                local.set 4
                                local.get 5
                                local.set 3
                                loop  ;; label = @15
                                  local.get 13
                                  local.get 3
                                  i32.shl
                                  local.get 13
                                  i32.const 0
                                  local.get 3
                                  i32.sub
                                  i32.shr_u
                                  local.get 12
                                  i32.and
                                  local.get 3
                                  i32.const 0
                                  i32.gt_s
                                  local.tee 15
                                  select
                                  local.get 4
                                  i32.or
                                  local.set 4
                                  local.get 3
                                  local.get 10
                                  i32.sub
                                  local.set 3
                                  local.get 15
                                  br_if 0 (;@15;)
                                end
                                local.get 7
                                local.get 4
                                i32.store8 offset=1
                                local.get 7
                                i32.const 2
                                i32.add
                                local.set 7
                                local.get 9
                                i32.const 2
                                i32.add
                                local.tee 9
                                local.get 14
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 6
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 2 (;@10;)
                            local.get 7
                            i32.load8_u
                            local.set 4
                            i32.const 0
                            local.set 3
                            loop  ;; label = @13
                              local.get 4
                              local.get 5
                              i32.shl
                              local.get 4
                              i32.const 0
                              local.get 5
                              i32.sub
                              i32.shr_u
                              local.get 12
                              i32.and
                              local.get 5
                              i32.const 0
                              i32.gt_s
                              local.tee 6
                              select
                              local.get 3
                              i32.or
                              local.set 3
                              local.get 5
                              local.get 10
                              i32.sub
                              local.set 5
                              local.get 6
                              br_if 0 (;@13;)
                            end
                            local.get 7
                            local.get 3
                            i32.store8
                            br 2 (;@10;)
                          end
                          local.get 6
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 7
                          i32.const 0
                          local.get 6
                          memory.fill
                          br 1 (;@10;)
                        end
                        local.get 11
                        i32.load
                        local.get 9
                        i32.mul
                        local.set 5
                        local.get 4
                        i32.const 8
                        i32.eq
                        if  ;; label = @11
                          local.get 5
                          i32.eqz
                          br_if 1 (;@10;)
                          i32.const 0
                          local.set 6
                          loop  ;; label = @12
                            i32.const 0
                            local.set 4
                            local.get 6
                            local.get 9
                            i32.rem_u
                            i32.const 2
                            i32.shl
                            local.tee 10
                            local.get 8
                            i32.const 16
                            i32.add
                            i32.add
                            i32.load
                            local.tee 3
                            i32.const 0
                            local.get 8
                            local.get 10
                            i32.add
                            i32.load
                            local.tee 12
                            i32.sub
                            i32.gt_s
                            if  ;; label = @13
                              local.get 7
                              i32.load8_u
                              local.set 10
                              loop  ;; label = @14
                                local.get 10
                                local.get 3
                                i32.shl
                                local.get 10
                                i32.const 0
                                local.get 3
                                i32.sub
                                i32.shr_u
                                local.get 3
                                i32.const 0
                                i32.gt_s
                                local.tee 13
                                select
                                local.get 4
                                i32.or
                                local.set 4
                                local.get 3
                                local.get 12
                                i32.sub
                                local.set 3
                                local.get 13
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 7
                            local.get 4
                            i32.store8
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 7
                            local.get 6
                            i32.const 1
                            i32.add
                            local.tee 6
                            local.get 5
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 1 (;@10;)
                        end
                        local.get 5
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 0
                        local.set 6
                        loop  ;; label = @11
                          i32.const 0
                          local.set 4
                          local.get 6
                          local.get 9
                          i32.rem_u
                          i32.const 2
                          i32.shl
                          local.tee 10
                          local.get 8
                          i32.const 16
                          i32.add
                          i32.add
                          i32.load
                          local.tee 3
                          i32.const 0
                          local.get 8
                          local.get 10
                          i32.add
                          i32.load
                          local.tee 12
                          i32.sub
                          i32.gt_s
                          if  ;; label = @12
                            local.get 7
                            i32.load8_u offset=1
                            local.get 7
                            i32.load8_u
                            i32.const 8
                            i32.shl
                            i32.or
                            local.set 10
                            loop  ;; label = @13
                              local.get 10
                              local.get 3
                              i32.shl
                              local.get 10
                              i32.const 0
                              local.get 3
                              i32.sub
                              i32.shr_u
                              local.get 3
                              i32.const 0
                              i32.gt_s
                              local.tee 13
                              select
                              local.get 4
                              i32.or
                              local.set 4
                              local.get 3
                              local.get 12
                              i32.sub
                              local.set 3
                              local.get 13
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 7
                          local.get 4
                          i32.const 8
                          i32.shl
                          local.get 4
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.store16 align=1
                          local.get 7
                          i32.const 2
                          i32.add
                          local.set 7
                          local.get 6
                          i32.const 1
                          i32.add
                          local.tee 6
                          local.get 5
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      i32.load offset=216
                      local.set 3
                    end
                    block  ;; label = @9
                      local.get 3
                      i32.const 131072
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=388
                      i32.const 1
                      i32.add
                      local.set 3
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 11
                          i32.load8_u offset=8
                          i32.const 4
                          i32.sub
                          br_table 1 (;@10;) 2 (;@9;) 0 (;@11;) 2 (;@9;)
                        end
                        local.get 11
                        i32.load
                        local.set 5
                        local.get 11
                        i32.load8_u offset=9
                        i32.const 8
                        i32.eq
                        if  ;; label = @11
                          local.get 5
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 5
                          i32.const 1
                          i32.ne
                          if  ;; label = @12
                            local.get 5
                            i32.const -2
                            i32.and
                            local.set 7
                            i32.const 0
                            local.set 4
                            loop  ;; label = @13
                              local.get 3
                              i32.load8_u
                              local.set 6
                              local.get 3
                              local.get 3
                              i32.load8_u offset=1
                              i32.store8
                              local.get 3
                              local.get 3
                              i32.load16_u offset=2 align=1
                              i32.store16 offset=1 align=1
                              local.get 3
                              local.get 6
                              i32.store8 offset=3
                              local.get 3
                              i32.load8_u offset=4
                              local.set 6
                              local.get 3
                              local.get 3
                              i32.load8_u offset=5
                              i32.store8 offset=4
                              local.get 3
                              local.get 3
                              i32.load16_u offset=6 align=1
                              i32.store16 offset=5 align=1
                              local.get 3
                              local.get 6
                              i32.store8 offset=7
                              local.get 3
                              i32.const 8
                              i32.add
                              local.set 3
                              local.get 4
                              i32.const 2
                              i32.add
                              local.tee 4
                              local.get 7
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 5
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 3
                          i32.load8_u
                          local.set 5
                          local.get 3
                          local.get 3
                          i32.load8_u offset=1
                          i32.store8
                          local.get 3
                          local.get 3
                          i32.load16_u offset=2 align=1
                          i32.store16 offset=1 align=1
                          local.get 3
                          local.get 5
                          i32.store8 offset=3
                          br 2 (;@9;)
                        end
                        local.get 5
                        i32.eqz
                        br_if 1 (;@9;)
                        i32.const 0
                        local.set 4
                        loop  ;; label = @11
                          local.get 3
                          i32.load16_u align=1
                          local.set 7
                          local.get 3
                          local.get 3
                          i32.load8_u offset=2
                          i32.store8
                          local.get 3
                          i32.load16_u offset=3 align=1
                          local.set 6
                          local.get 3
                          local.get 3
                          i32.load8_u offset=5
                          i32.store8 offset=3
                          local.get 3
                          local.get 6
                          i32.store16 offset=1 align=1
                          local.get 3
                          local.get 3
                          i32.load16_u offset=6 align=1
                          i32.store16 offset=4 align=1
                          local.get 3
                          local.get 7
                          i32.store16 offset=6 align=1
                          local.get 3
                          i32.const 8
                          i32.add
                          local.set 3
                          local.get 4
                          i32.const 1
                          i32.add
                          local.tee 4
                          local.get 5
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      local.get 11
                      i32.load
                      local.set 9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 11
                          i32.load8_u offset=9
                          i32.const 8
                          i32.eq
                          if  ;; label = @12
                            local.get 9
                            i32.eqz
                            br_if 3 (;@9;)
                            i32.const 0
                            local.set 5
                            local.get 9
                            i32.const 32
                            i32.lt_u
                            br_if 1 (;@11;)
                            local.get 3
                            local.get 9
                            i32.const 1
                            i32.sub
                            local.tee 4
                            i32.const 1
                            i32.shl
                            i32.add
                            local.get 3
                            i32.lt_u
                            br_if 1 (;@11;)
                            i32.const 0
                            local.set 6
                            local.get 4
                            i32.const 0
                            i32.lt_s
                            br_if 1 (;@11;)
                            local.get 3
                            local.get 9
                            i32.const -16
                            i32.and
                            local.tee 7
                            i32.const 1
                            i32.shl
                            i32.add
                            local.set 4
                            loop  ;; label = @13
                              local.get 3
                              local.get 6
                              i32.const 1
                              i32.shl
                              i32.add
                              local.tee 10
                              local.get 10
                              v128.load align=1
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
                              v128.store align=1
                              local.get 10
                              local.get 10
                              v128.load offset=16 align=1
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
                              v128.store offset=16 align=1
                              local.get 6
                              i32.const 16
                              i32.add
                              local.tee 6
                              local.get 7
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 7
                            local.get 9
                            i32.eq
                            br_if 3 (;@9;)
                            br 2 (;@10;)
                          end
                          local.get 9
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 9
                          i32.const 1
                          i32.ne
                          if  ;; label = @12
                            local.get 9
                            i32.const -2
                            i32.and
                            local.set 5
                            i32.const 0
                            local.set 4
                            loop  ;; label = @13
                              local.get 3
                              local.get 3
                              i32.load align=1
                              i32.const 16
                              i32.rotl
                              i32.store align=1
                              local.get 3
                              local.get 3
                              i32.load offset=4 align=1
                              i32.const 16
                              i32.rotl
                              i32.store offset=4 align=1
                              local.get 3
                              i32.const 8
                              i32.add
                              local.set 3
                              local.get 4
                              i32.const 2
                              i32.add
                              local.tee 4
                              local.get 5
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 9
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 2 (;@9;)
                          local.get 3
                          local.get 3
                          i32.load align=1
                          i32.const 16
                          i32.rotl
                          i32.store align=1
                          br 2 (;@9;)
                        end
                        i32.const 0
                        local.set 7
                        local.get 3
                        local.set 4
                      end
                      block  ;; label = @10
                        local.get 9
                        i32.const 3
                        i32.and
                        local.tee 6
                        i32.eqz
                        if  ;; label = @11
                          local.get 7
                          local.set 3
                          br 1 (;@10;)
                        end
                        local.get 7
                        local.set 3
                        loop  ;; label = @11
                          local.get 4
                          i32.load8_u offset=1
                          local.set 10
                          local.get 4
                          local.get 4
                          i32.load8_u
                          i32.store8 offset=1
                          local.get 4
                          local.get 10
                          i32.store8
                          local.get 3
                          i32.const 1
                          i32.add
                          local.set 3
                          local.get 4
                          i32.const 2
                          i32.add
                          local.set 4
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 7
                      local.get 9
                      i32.sub
                      i32.const -4
                      i32.gt_u
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 4
                        i32.load8_u offset=1
                        local.set 5
                        local.get 4
                        local.get 4
                        i32.load8_u
                        i32.store8 offset=1
                        local.get 4
                        local.get 5
                        i32.store8
                        local.get 4
                        i32.load8_u offset=2
                        local.set 5
                        local.get 4
                        local.get 4
                        i32.load8_u offset=3
                        i32.store8 offset=2
                        local.get 4
                        local.get 5
                        i32.store8 offset=3
                        local.get 4
                        i32.load8_u offset=4
                        local.set 5
                        local.get 4
                        local.get 4
                        i32.load8_u offset=5
                        i32.store8 offset=4
                        local.get 4
                        local.get 5
                        i32.store8 offset=5
                        local.get 4
                        i32.load8_u offset=6
                        local.set 5
                        local.get 4
                        local.get 4
                        i32.load8_u offset=7
                        i32.store8 offset=6
                        local.get 4
                        local.get 5
                        i32.store8 offset=7
                        local.get 4
                        i32.const 8
                        i32.add
                        local.set 4
                        local.get 3
                        i32.const 4
                        i32.add
                        local.tee 3
                        local.get 9
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=218
                      i32.const 8
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=388
                      i32.const 1
                      i32.add
                      local.set 4
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 11
                          i32.load8_u offset=8
                          i32.const 4
                          i32.sub
                          br_table 1 (;@10;) 2 (;@9;) 0 (;@11;) 2 (;@9;)
                        end
                        local.get 11
                        i32.load
                        local.set 9
                        local.get 11
                        i32.load8_u offset=9
                        i32.const 8
                        i32.eq
                        if  ;; label = @11
                          local.get 9
                          i32.eqz
                          br_if 2 (;@9;)
                          i32.const 0
                          local.set 5
                          local.get 9
                          i32.const 17
                          i32.ge_u
                          if  ;; label = @12
                            local.get 4
                            i32.const 63
                            i32.add
                            local.set 10
                            local.get 4
                            i32.const 59
                            i32.add
                            local.set 12
                            local.get 4
                            i32.const 55
                            i32.add
                            local.set 13
                            local.get 4
                            i32.const 51
                            i32.add
                            local.set 14
                            local.get 4
                            i32.const 47
                            i32.add
                            local.set 15
                            local.get 4
                            i32.const 43
                            i32.add
                            local.set 16
                            local.get 4
                            i32.const 39
                            i32.add
                            local.set 19
                            local.get 4
                            i32.const 35
                            i32.add
                            local.set 18
                            local.get 4
                            i32.const 31
                            i32.add
                            local.set 20
                            local.get 4
                            i32.const 27
                            i32.add
                            local.set 21
                            local.get 4
                            i32.const 23
                            i32.add
                            local.set 22
                            local.get 4
                            i32.const 19
                            i32.add
                            local.set 23
                            local.get 4
                            i32.const 15
                            i32.add
                            local.set 24
                            local.get 4
                            i32.const 11
                            i32.add
                            local.set 25
                            local.get 4
                            i32.const 7
                            i32.add
                            local.set 26
                            local.get 4
                            i32.const 3
                            i32.add
                            local.set 27
                            local.get 4
                            local.get 9
                            local.get 9
                            i32.const 15
                            i32.and
                            local.tee 5
                            i32.const 16
                            local.get 5
                            select
                            i32.sub
                            local.tee 5
                            i32.const 2
                            i32.shl
                            i32.add
                            local.set 4
                            i32.const 0
                            local.set 6
                            loop  ;; label = @13
                              local.get 27
                              local.get 6
                              i32.const 2
                              i32.shl
                              local.tee 3
                              i32.add
                              local.tee 7
                              local.get 7
                              v128.load align=1
                              local.get 7
                              v128.load offset=16 align=1
                              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
                              local.get 7
                              v128.load offset=32 align=1
                              local.get 7
                              v128.load offset=48 align=1
                              i8x16.shuffle 0 0 0 0 0 0 0 0 0 4 8 12 16 20 24 28
                              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                              v128.not
                              local.tee 29
                              v128.store8_lane 0
                              local.get 3
                              local.get 26
                              i32.add
                              local.get 29
                              v128.store8_lane 1
                              local.get 3
                              local.get 25
                              i32.add
                              local.get 29
                              v128.store8_lane 2
                              local.get 3
                              local.get 24
                              i32.add
                              local.get 29
                              v128.store8_lane 3
                              local.get 3
                              local.get 23
                              i32.add
                              local.get 29
                              v128.store8_lane 4
                              local.get 3
                              local.get 22
                              i32.add
                              local.get 29
                              v128.store8_lane 5
                              local.get 3
                              local.get 21
                              i32.add
                              local.get 29
                              v128.store8_lane 6
                              local.get 3
                              local.get 20
                              i32.add
                              local.get 29
                              v128.store8_lane 7
                              local.get 3
                              local.get 18
                              i32.add
                              local.get 29
                              v128.store8_lane 8
                              local.get 3
                              local.get 19
                              i32.add
                              local.get 29
                              v128.store8_lane 9
                              local.get 3
                              local.get 16
                              i32.add
                              local.get 29
                              v128.store8_lane 10
                              local.get 3
                              local.get 15
                              i32.add
                              local.get 29
                              v128.store8_lane 11
                              local.get 3
                              local.get 14
                              i32.add
                              local.get 29
                              v128.store8_lane 12
                              local.get 3
                              local.get 13
                              i32.add
                              local.get 29
                              v128.store8_lane 13
                              local.get 3
                              local.get 12
                              i32.add
                              local.get 29
                              v128.store8_lane 14
                              local.get 3
                              local.get 10
                              i32.add
                              local.get 29
                              v128.store8_lane 15
                              local.get 6
                              i32.const 16
                              i32.add
                              local.tee 6
                              local.get 5
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          loop  ;; label = @12
                            local.get 4
                            local.get 4
                            i32.load8_u offset=3
                            i32.const -1
                            i32.xor
                            i32.store8 offset=3
                            local.get 4
                            i32.const 4
                            i32.add
                            local.set 4
                            local.get 5
                            i32.const 1
                            i32.add
                            local.tee 5
                            local.get 9
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 2 (;@9;)
                        end
                        local.get 9
                        i32.eqz
                        br_if 1 (;@9;)
                        i32.const 0
                        local.set 7
                        block  ;; label = @11
                          local.get 9
                          i32.const 17
                          i32.lt_u
                          if  ;; label = @12
                            local.get 4
                            local.set 5
                            br 1 (;@11;)
                          end
                          local.get 4
                          local.get 9
                          local.get 9
                          i32.const 15
                          i32.and
                          local.tee 5
                          i32.const 16
                          local.get 5
                          select
                          i32.sub
                          local.tee 7
                          i32.const 3
                          i32.shl
                          i32.add
                          local.set 5
                          i32.const 0
                          local.set 6
                          loop  ;; label = @12
                            local.get 4
                            local.get 6
                            i32.const 3
                            i32.shl
                            i32.add
                            local.tee 3
                            i32.const 126
                            i32.add
                            local.get 3
                            v128.load offset=6 align=1
                            local.tee 30
                            local.get 3
                            i32.const 22
                            i32.add
                            local.tee 10
                            v128.load align=1
                            local.tee 31
                            i8x16.shuffle 0 8 16 24 0 0 0 0 0 0 0 0 0 0 0 0
                            local.get 3
                            i32.const 38
                            i32.add
                            local.tee 12
                            v128.load align=1
                            local.tee 33
                            local.get 3
                            i32.const 54
                            i32.add
                            local.tee 13
                            v128.load align=1
                            local.tee 32
                            i8x16.shuffle 0 0 0 0 0 8 16 24 0 0 0 0 0 0 0 0
                            i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                            local.get 3
                            i32.const 70
                            i32.add
                            local.tee 14
                            v128.load align=1
                            local.tee 34
                            local.get 3
                            i32.const 86
                            i32.add
                            local.tee 15
                            v128.load align=1
                            local.tee 35
                            i8x16.shuffle 0 0 0 0 0 0 0 0 0 8 16 24 0 0 0 0
                            local.get 3
                            i32.const 102
                            i32.add
                            local.tee 16
                            v128.load align=1
                            local.tee 36
                            local.get 3
                            i32.const 118
                            i32.add
                            local.tee 19
                            v128.load align=1
                            local.tee 37
                            i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 0 8 16 24
                            i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                            v128.not
                            local.tee 29
                            v128.store8_lane 15
                            local.get 19
                            local.get 29
                            v128.store8_lane 14
                            local.get 3
                            i32.const 110
                            i32.add
                            local.get 29
                            v128.store8_lane 13
                            local.get 16
                            local.get 29
                            v128.store8_lane 12
                            local.get 3
                            i32.const 94
                            i32.add
                            local.get 29
                            v128.store8_lane 11
                            local.get 15
                            local.get 29
                            v128.store8_lane 10
                            local.get 3
                            i32.const 78
                            i32.add
                            local.get 29
                            v128.store8_lane 9
                            local.get 14
                            local.get 29
                            v128.store8_lane 8
                            local.get 3
                            i32.const 62
                            i32.add
                            local.get 29
                            v128.store8_lane 7
                            local.get 13
                            local.get 29
                            v128.store8_lane 6
                            local.get 3
                            i32.const 46
                            i32.add
                            local.get 29
                            v128.store8_lane 5
                            local.get 12
                            local.get 29
                            v128.store8_lane 4
                            local.get 3
                            i32.const 30
                            i32.add
                            local.get 29
                            v128.store8_lane 3
                            local.get 10
                            local.get 29
                            v128.store8_lane 2
                            local.get 3
                            i32.const 14
                            i32.add
                            local.get 29
                            v128.store8_lane 1
                            local.get 3
                            local.get 29
                            v128.store8_lane offset=6 0
                            local.get 3
                            i32.const 127
                            i32.add
                            local.get 30
                            local.get 31
                            i8x16.shuffle 1 9 17 25 0 0 0 0 0 0 0 0 0 0 0 0
                            local.get 33
                            local.get 32
                            i8x16.shuffle 0 0 0 0 1 9 17 25 0 0 0 0 0 0 0 0
                            i8x16.shuffle 0 1 2 3 20 21 22 23 0 0 0 0 0 0 0 0
                            local.get 34
                            local.get 35
                            i8x16.shuffle 0 0 0 0 0 0 0 0 1 9 17 25 0 0 0 0
                            local.get 36
                            local.get 37
                            i8x16.shuffle 0 0 0 0 0 0 0 0 0 0 0 0 1 9 17 25
                            i8x16.shuffle 0 0 0 0 0 0 0 0 8 9 10 11 28 29 30 31
                            i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                            v128.not
                            local.tee 29
                            v128.store8_lane 15
                            local.get 3
                            i32.const 119
                            i32.add
                            local.get 29
                            v128.store8_lane 14
                            local.get 3
                            i32.const 111
                            i32.add
                            local.get 29
                            v128.store8_lane 13
                            local.get 3
                            i32.const 103
                            i32.add
                            local.get 29
                            v128.store8_lane 12
                            local.get 3
                            i32.const 95
                            i32.add
                            local.get 29
                            v128.store8_lane 11
                            local.get 3
                            i32.const 87
                            i32.add
                            local.get 29
                            v128.store8_lane 10
                            local.get 3
                            i32.const 79
                            i32.add
                            local.get 29
                            v128.store8_lane 9
                            local.get 3
                            i32.const 71
                            i32.add
                            local.get 29
                            v128.store8_lane 8
                            local.get 3
                            i32.const 63
                            i32.add
                            local.get 29
                            v128.store8_lane 7
                            local.get 3
                            i32.const 55
                            i32.add
                            local.get 29
                            v128.store8_lane 6
                            local.get 3
                            i32.const 47
                            i32.add
                            local.get 29
                            v128.store8_lane 5
                            local.get 3
                            i32.const 39
                            i32.add
                            local.get 29
                            v128.store8_lane 4
                            local.get 3
                            i32.const 31
                            i32.add
                            local.get 29
                            v128.store8_lane 3
                            local.get 3
                            i32.const 23
                            i32.add
                            local.get 29
                            v128.store8_lane 2
                            local.get 3
                            i32.const 15
                            i32.add
                            local.get 29
                            v128.store8_lane 1
                            local.get 3
                            local.get 29
                            v128.store8_lane offset=7 0
                            local.get 6
                            i32.const 16
                            i32.add
                            local.tee 6
                            local.get 7
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        loop  ;; label = @11
                          local.get 5
                          local.get 5
                          i32.load8_u offset=6
                          i32.const -1
                          i32.xor
                          i32.store8 offset=6
                          local.get 5
                          local.get 5
                          i32.load8_u offset=7
                          i32.const -1
                          i32.xor
                          i32.store8 offset=7
                          local.get 5
                          i32.const 8
                          i32.add
                          local.set 5
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 7
                          local.get 9
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      local.get 11
                      i32.load
                      local.set 9
                      local.get 11
                      i32.load8_u offset=9
                      i32.const 8
                      i32.eq
                      if  ;; label = @10
                        local.get 9
                        i32.eqz
                        br_if 1 (;@9;)
                        i32.const 0
                        local.set 5
                        local.get 9
                        i32.const 17
                        i32.ge_u
                        if  ;; label = @11
                          local.get 4
                          i32.const 31
                          i32.add
                          local.set 10
                          local.get 4
                          i32.const 29
                          i32.add
                          local.set 12
                          local.get 4
                          i32.const 27
                          i32.add
                          local.set 13
                          local.get 4
                          i32.const 25
                          i32.add
                          local.set 14
                          local.get 4
                          i32.const 23
                          i32.add
                          local.set 15
                          local.get 4
                          i32.const 21
                          i32.add
                          local.set 16
                          local.get 4
                          i32.const 19
                          i32.add
                          local.set 19
                          local.get 4
                          i32.const 17
                          i32.add
                          local.set 18
                          local.get 4
                          i32.const 15
                          i32.add
                          local.set 20
                          local.get 4
                          i32.const 13
                          i32.add
                          local.set 21
                          local.get 4
                          i32.const 11
                          i32.add
                          local.set 22
                          local.get 4
                          i32.const 9
                          i32.add
                          local.set 23
                          local.get 4
                          i32.const 7
                          i32.add
                          local.set 24
                          local.get 4
                          i32.const 5
                          i32.add
                          local.set 25
                          local.get 4
                          i32.const 3
                          i32.add
                          local.set 26
                          local.get 4
                          i32.const 1
                          i32.add
                          local.set 27
                          local.get 4
                          local.get 9
                          local.get 9
                          i32.const 15
                          i32.and
                          local.tee 5
                          i32.const 16
                          local.get 5
                          select
                          i32.sub
                          local.tee 5
                          i32.const 1
                          i32.shl
                          i32.add
                          local.set 4
                          i32.const 0
                          local.set 7
                          loop  ;; label = @12
                            local.get 27
                            local.get 7
                            i32.const 1
                            i32.shl
                            local.tee 3
                            i32.add
                            local.tee 6
                            local.get 6
                            v128.load align=1
                            local.get 6
                            v128.load offset=16 align=1
                            i8x16.shuffle 0 2 4 6 8 10 12 14 16 18 20 22 24 26 28 30
                            v128.not
                            local.tee 29
                            v128.store8_lane 0
                            local.get 3
                            local.get 26
                            i32.add
                            local.get 29
                            v128.store8_lane 1
                            local.get 3
                            local.get 25
                            i32.add
                            local.get 29
                            v128.store8_lane 2
                            local.get 3
                            local.get 24
                            i32.add
                            local.get 29
                            v128.store8_lane 3
                            local.get 3
                            local.get 23
                            i32.add
                            local.get 29
                            v128.store8_lane 4
                            local.get 3
                            local.get 22
                            i32.add
                            local.get 29
                            v128.store8_lane 5
                            local.get 3
                            local.get 21
                            i32.add
                            local.get 29
                            v128.store8_lane 6
                            local.get 3
                            local.get 20
                            i32.add
                            local.get 29
                            v128.store8_lane 7
                            local.get 3
                            local.get 18
                            i32.add
                            local.get 29
                            v128.store8_lane 8
                            local.get 3
                            local.get 19
                            i32.add
                            local.get 29
                            v128.store8_lane 9
                            local.get 3
                            local.get 16
                            i32.add
                            local.get 29
                            v128.store8_lane 10
                            local.get 3
                            local.get 15
                            i32.add
                            local.get 29
                            v128.store8_lane 11
                            local.get 3
                            local.get 14
                            i32.add
                            local.get 29
                            v128.store8_lane 12
                            local.get 3
                            local.get 13
                            i32.add
                            local.get 29
                            v128.store8_lane 13
                            local.get 3
                            local.get 12
                            i32.add
                            local.get 29
                            v128.store8_lane 14
                            local.get 3
                            local.get 10
                            i32.add
                            local.get 29
                            v128.store8_lane 15
                            local.get 7
                            i32.const 16
                            i32.add
                            local.tee 7
                            local.get 5
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        loop  ;; label = @11
                          local.get 4
                          local.get 4
                          i32.load8_u offset=1
                          i32.const -1
                          i32.xor
                          i32.store8 offset=1
                          local.get 4
                          i32.const 2
                          i32.add
                          local.set 4
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 9
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        br 1 (;@9;)
                      end
                      local.get 9
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 7
                      block  ;; label = @10
                        local.get 9
                        i32.const 17
                        i32.lt_u
                        if  ;; label = @11
                          local.get 4
                          local.set 5
                          br 1 (;@10;)
                        end
                        local.get 4
                        local.get 9
                        local.get 9
                        i32.const 15
                        i32.and
                        local.tee 5
                        i32.const 16
                        local.get 5
                        select
                        i32.sub
                        local.tee 7
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 5
                        i32.const 0
                        local.set 6
                        loop  ;; label = @11
                          local.get 4
                          local.get 6
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 3
                          i32.const 62
                          i32.add
                          local.get 3
                          v128.load offset=2 align=1
                          local.tee 30
                          local.get 3
                          i32.const 18
                          i32.add
                          local.tee 10
                          v128.load align=1
                          local.tee 31
                          i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
                          local.get 3
                          i32.const 34
                          i32.add
                          local.tee 12
                          v128.load align=1
                          local.tee 33
                          local.get 3
                          i32.const 50
                          i32.add
                          local.tee 13
                          v128.load align=1
                          local.tee 32
                          i8x16.shuffle 0 0 0 0 0 0 0 0 0 4 8 12 16 20 24 28
                          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                          v128.not
                          local.tee 29
                          v128.store8_lane 15
                          local.get 3
                          i32.const 58
                          i32.add
                          local.get 29
                          v128.store8_lane 14
                          local.get 3
                          i32.const 54
                          i32.add
                          local.get 29
                          v128.store8_lane 13
                          local.get 13
                          local.get 29
                          v128.store8_lane 12
                          local.get 3
                          i32.const 46
                          i32.add
                          local.get 29
                          v128.store8_lane 11
                          local.get 3
                          i32.const 42
                          i32.add
                          local.get 29
                          v128.store8_lane 10
                          local.get 3
                          i32.const 38
                          i32.add
                          local.get 29
                          v128.store8_lane 9
                          local.get 12
                          local.get 29
                          v128.store8_lane 8
                          local.get 3
                          i32.const 30
                          i32.add
                          local.get 29
                          v128.store8_lane 7
                          local.get 3
                          i32.const 26
                          i32.add
                          local.get 29
                          v128.store8_lane 6
                          local.get 3
                          i32.const 22
                          i32.add
                          local.get 29
                          v128.store8_lane 5
                          local.get 10
                          local.get 29
                          v128.store8_lane 4
                          local.get 3
                          i32.const 14
                          i32.add
                          local.get 29
                          v128.store8_lane 3
                          local.get 3
                          i32.const 10
                          i32.add
                          local.get 29
                          v128.store8_lane 2
                          local.get 3
                          i32.const 6
                          i32.add
                          local.get 29
                          v128.store8_lane 1
                          local.get 3
                          local.get 29
                          v128.store8_lane offset=2 0
                          local.get 3
                          i32.const 63
                          i32.add
                          local.get 30
                          local.get 31
                          i8x16.shuffle 1 5 9 13 17 21 25 29 0 0 0 0 0 0 0 0
                          local.get 33
                          local.get 32
                          i8x16.shuffle 0 0 0 0 0 0 0 0 1 5 9 13 17 21 25 29
                          i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                          v128.not
                          local.tee 29
                          v128.store8_lane 15
                          local.get 3
                          i32.const 59
                          i32.add
                          local.get 29
                          v128.store8_lane 14
                          local.get 3
                          i32.const 55
                          i32.add
                          local.get 29
                          v128.store8_lane 13
                          local.get 3
                          i32.const 51
                          i32.add
                          local.get 29
                          v128.store8_lane 12
                          local.get 3
                          i32.const 47
                          i32.add
                          local.get 29
                          v128.store8_lane 11
                          local.get 3
                          i32.const 43
                          i32.add
                          local.get 29
                          v128.store8_lane 10
                          local.get 3
                          i32.const 39
                          i32.add
                          local.get 29
                          v128.store8_lane 9
                          local.get 3
                          i32.const 35
                          i32.add
                          local.get 29
                          v128.store8_lane 8
                          local.get 3
                          i32.const 31
                          i32.add
                          local.get 29
                          v128.store8_lane 7
                          local.get 3
                          i32.const 27
                          i32.add
                          local.get 29
                          v128.store8_lane 6
                          local.get 3
                          i32.const 23
                          i32.add
                          local.get 29
                          v128.store8_lane 5
                          local.get 3
                          i32.const 19
                          i32.add
                          local.get 29
                          v128.store8_lane 4
                          local.get 3
                          i32.const 15
                          i32.add
                          local.get 29
                          v128.store8_lane 3
                          local.get 3
                          i32.const 11
                          i32.add
                          local.get 29
                          v128.store8_lane 2
                          local.get 3
                          i32.const 7
                          i32.add
                          local.get 29
                          v128.store8_lane 1
                          local.get 3
                          local.get 29
                          v128.store8_lane offset=3 0
                          local.get 6
                          i32.const 16
                          i32.add
                          local.tee 6
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      loop  ;; label = @10
                        local.get 5
                        local.get 5
                        i32.load8_u offset=2
                        i32.const -1
                        i32.xor
                        i32.store8 offset=2
                        local.get 5
                        local.get 5
                        i32.load8_u offset=3
                        i32.const -1
                        i32.xor
                        i32.store8 offset=3
                        local.get 5
                        i32.const 4
                        i32.add
                        local.set 5
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 9
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 0
                    i32.load offset=216
                    local.tee 5
                    i32.const 1
                    i32.and
                    if (result i32)  ;; label = @9
                      local.get 11
                      local.get 0
                      i32.load offset=388
                      i32.const 1
                      i32.add
                      call $fn_5593
                      local.get 0
                      i32.load offset=216
                    else
                      local.get 5
                    end
                    i32.const 32
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 11
                    local.get 0
                    i32.load offset=388
                    i32.const 1
                    i32.add
                    call $fn_5596
                  end
                  local.get 8
                  i32.const 32
                  i32.add
                  global.set 0
                end
                local.get 17
                i32.load8_u offset=15
                local.tee 5
                local.get 0
                i32.load8_u offset=434
                i32.ne
                br_if 2 (;@4;)
                local.get 5
                local.get 0
                i32.load8_u offset=439
                i32.ne
                br_if 2 (;@4;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=736
                    i32.const 4
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load8_u offset=740
                    i32.const 64
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 17
                    i32.load8_u offset=12
                    local.tee 5
                    i32.const 2
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 0
                    i32.load offset=388
                    i32.const 1
                    i32.add
                    local.set 4
                    local.get 17
                    i32.load offset=4
                    local.set 3
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 17
                        i32.load8_u offset=13
                        i32.const 8
                        i32.sub
                        br_table 0 (;@10;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 1 (;@9;) 2 (;@8;)
                      end
                      i32.const 3
                      local.set 7
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          i32.const 2
                          i32.sub
                          br_table 1 (;@10;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 0 (;@11;) 3 (;@8;)
                        end
                        i32.const 4
                        local.set 7
                      end
                      local.get 3
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 3
                      i32.const 1
                      i32.ne
                      if  ;; label = @10
                        local.get 3
                        i32.const -2
                        i32.and
                        local.set 6
                        i32.const 0
                        local.set 5
                        loop  ;; label = @11
                          local.get 4
                          local.get 4
                          i32.load8_u
                          local.get 4
                          i32.load8_u offset=1
                          local.tee 11
                          i32.sub
                          i32.store8
                          local.get 4
                          local.get 4
                          i32.load8_u offset=2
                          local.get 11
                          i32.sub
                          i32.store8 offset=2
                          local.get 4
                          local.get 7
                          i32.add
                          local.tee 4
                          local.get 4
                          i32.load8_u offset=2
                          local.get 4
                          i32.load8_u offset=1
                          local.tee 11
                          i32.sub
                          i32.store8 offset=2
                          local.get 4
                          local.get 4
                          i32.load8_u
                          local.get 11
                          i32.sub
                          i32.store8
                          local.get 4
                          local.get 7
                          i32.add
                          local.set 4
                          local.get 5
                          i32.const 2
                          i32.add
                          local.tee 5
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 3
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 4
                      local.get 4
                      i32.load8_u
                      local.get 4
                      i32.load8_u offset=1
                      local.tee 5
                      i32.sub
                      i32.store8
                      local.get 4
                      local.get 4
                      i32.load8_u offset=2
                      local.get 5
                      i32.sub
                      i32.store8 offset=2
                      br 1 (;@8;)
                    end
                    i32.const 6
                    local.set 7
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.const 2
                        i32.sub
                        br_table 1 (;@9;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 0 (;@10;) 2 (;@8;)
                      end
                      i32.const 8
                      local.set 7
                    end
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 5
                    loop  ;; label = @9
                      local.get 4
                      local.get 4
                      i32.load8_u offset=5
                      local.get 4
                      i32.load8_u offset=4
                      i32.const 8
                      i32.shl
                      i32.or
                      local.get 4
                      i32.load8_u offset=3
                      local.get 4
                      i32.load8_u offset=2
                      i32.const 8
                      i32.shl
                      i32.or
                      local.tee 6
                      i32.sub
                      local.tee 11
                      i32.store8 offset=5
                      local.get 4
                      local.get 4
                      i32.load8_u offset=1
                      local.get 4
                      i32.load8_u
                      i32.const 8
                      i32.shl
                      i32.or
                      local.get 6
                      i32.sub
                      local.tee 6
                      i32.store8 offset=1
                      local.get 4
                      local.get 11
                      i32.const 8
                      i32.shr_u
                      i32.store8 offset=4
                      local.get 4
                      local.get 6
                      i32.const 8
                      i32.shr_u
                      i32.store8
                      local.get 4
                      local.get 7
                      i32.add
                      local.set 4
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 3
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 17
                  i32.load8_u offset=12
                  local.set 5
                end
                block  ;; label = @7
                  local.get 5
                  i32.const 255
                  i32.and
                  i32.const 3
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=420
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 17
                  i32.const 4
                  i32.add
                  call $fn_5592
                end
                i32.const 0
                local.set 8
                i32.const 0
                local.set 7
                i32.const 0
                local.set 6
                i32.const 0
                local.set 13
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.set 29
                i32.const 0
                local.set 11
                local.get 17
                i32.load8_u offset=15
                local.tee 16
                i32.const 7
                i32.add
                local.set 19
                local.get 0
                i32.load offset=388
                local.set 10
                local.get 0
                i32.load8_u offset=430
                local.set 14
                block  ;; label = @7
                  local.get 17
                  i32.load offset=8
                  local.tee 15
                  i32.const 33554431
                  i32.ge_u
                  if  ;; label = @8
                    local.get 14
                    i32.const 0
                    local.get 14
                    i32.sub
                    i32.and
                    local.set 14
                    i32.const -257
                    local.set 4
                    br 1 (;@7;)
                  end
                  i32.const -257
                  local.set 4
                  local.get 14
                  i32.const 8
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 14
                  i32.const 8
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 15
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 10
                  local.set 3
                  i32.const 0
                  local.set 4
                  local.get 15
                  i32.const 4
                  i32.ge_u
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 5
                    local.get 3
                    local.get 15
                    i32.const 33554428
                    i32.and
                    local.tee 8
                    i32.add
                    local.set 3
                    loop  ;; label = @9
                      v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                      local.get 4
                      local.get 5
                      i32.add
                      v128.load32_zero align=1
                      local.tee 30
                      i16x8.extend_low_i8x16_u
                      i32x4.extend_low_i16x8_u
                      local.tee 31
                      i32x4.sub
                      local.get 31
                      local.get 30
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      i8x16.lt_s
                      i16x8.extend_low_i8x16_s
                      i32x4.extend_low_i16x8_s
                      v128.bitselect
                      local.get 29
                      i32x4.add
                      local.set 29
                      local.get 4
                      i32.const 4
                      i32.add
                      local.tee 4
                      local.get 8
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 29
                    local.get 29
                    local.get 29
                    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                    i32x4.add
                    local.tee 29
                    local.get 29
                    local.get 29
                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                    i32x4.add
                    i32x4.extract_lane 0
                    local.set 4
                    local.get 8
                    local.get 15
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 4
                    i32.const 256
                    local.get 3
                    i32.load8_s offset=1
                    local.tee 5
                    i32.const 255
                    i32.and
                    local.tee 9
                    i32.sub
                    local.get 9
                    local.get 5
                    i32.const 0
                    i32.lt_s
                    select
                    i32.add
                    local.set 4
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 8
                    i32.const 1
                    i32.add
                    local.tee 8
                    local.get 15
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 19
                i32.const 3
                i32.shr_u
                local.set 9
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 14
                      i32.const 16
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=392
                        local.tee 11
                        i32.const 1
                        i32.store8
                        local.get 10
                        i32.const 1
                        i32.add
                        local.set 8
                        local.get 11
                        i32.const 1
                        i32.add
                        local.set 3
                        block  ;; label = @11
                          local.get 16
                          i32.eqz
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 16
                            i32.const 121
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 11
                            local.get 10
                            i32.sub
                            i32.const 16
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 8
                            v128.load align=1
                            v128.store align=1
                            local.get 9
                            i32.const 48
                            i32.and
                            local.tee 6
                            i32.const 16
                            i32.ne
                            if  ;; label = @13
                              local.get 11
                              local.get 10
                              v128.load offset=17 align=1
                              v128.store offset=17 align=1
                            end
                            local.get 3
                            local.get 6
                            i32.add
                            local.set 3
                            local.get 6
                            local.get 8
                            i32.add
                            local.set 8
                            local.get 6
                            local.get 9
                            i32.eq
                            br_if 1 (;@11;)
                          end
                          block  ;; label = @12
                            local.get 9
                            i32.const 7
                            i32.and
                            local.tee 5
                            i32.eqz
                            if  ;; label = @13
                              local.get 6
                              local.set 4
                              br 1 (;@12;)
                            end
                            local.get 6
                            local.set 4
                            loop  ;; label = @13
                              local.get 3
                              local.get 8
                              i32.load8_u
                              i32.store8
                              local.get 8
                              i32.const 1
                              i32.add
                              local.set 8
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                              local.get 4
                              i32.const 1
                              i32.add
                              local.set 4
                              local.get 7
                              i32.const 1
                              i32.add
                              local.tee 7
                              local.get 5
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 6
                          local.get 9
                          i32.sub
                          i32.const -7
                          i32.ge_u
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            local.get 3
                            local.get 8
                            i32.load8_u
                            i32.store8
                            local.get 3
                            local.get 8
                            i32.load8_u offset=1
                            i32.store8 offset=1
                            local.get 3
                            local.get 8
                            i32.load8_u offset=2
                            i32.store8 offset=2
                            local.get 3
                            local.get 8
                            i32.load8_u offset=3
                            i32.store8 offset=3
                            local.get 3
                            local.get 8
                            i32.load8_u offset=4
                            i32.store8 offset=4
                            local.get 3
                            local.get 8
                            i32.load8_u offset=5
                            i32.store8 offset=5
                            local.get 3
                            local.get 8
                            i32.load8_u offset=6
                            i32.store8 offset=6
                            local.get 3
                            local.get 8
                            i32.load8_u offset=7
                            i32.store8 offset=7
                            local.get 8
                            i32.const 8
                            i32.add
                            local.set 8
                            local.get 3
                            i32.const 8
                            i32.add
                            local.set 3
                            local.get 4
                            i32.const 8
                            i32.add
                            local.tee 4
                            local.get 9
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 9
                        local.get 15
                        i32.ge_u
                        br_if 3 (;@7;)
                        local.get 15
                        local.get 9
                        i32.sub
                        local.tee 12
                        i32.const 16
                        i32.lt_u
                        br_if 1 (;@9;)
                        local.get 10
                        local.get 3
                        i32.sub
                        i32.const -17
                        i32.gt_u
                        br_if 1 (;@9;)
                        local.get 3
                        local.get 8
                        i32.sub
                        i32.const 16
                        i32.lt_u
                        br_if 1 (;@9;)
                        local.get 10
                        i32.const 1
                        i32.add
                        local.set 13
                        local.get 8
                        local.get 12
                        i32.const -16
                        i32.and
                        local.tee 6
                        i32.add
                        local.set 7
                        local.get 3
                        local.get 6
                        i32.add
                        local.set 4
                        local.get 6
                        local.get 10
                        i32.add
                        local.set 10
                        local.get 6
                        local.get 9
                        i32.add
                        local.set 9
                        i32.const 0
                        local.set 5
                        loop  ;; label = @11
                          local.get 3
                          local.get 5
                          i32.add
                          local.get 5
                          local.get 8
                          i32.add
                          v128.load align=1
                          local.get 5
                          local.get 13
                          i32.add
                          v128.load align=1
                          i8x16.sub
                          v128.store align=1
                          local.get 5
                          i32.const 16
                          i32.add
                          local.tee 5
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 6
                        local.get 12
                        i32.eq
                        br_if 3 (;@7;)
                        br 2 (;@8;)
                      end
                      block (result i32)  ;; label = @10
                        local.get 10
                        local.get 14
                        i32.const 16
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        local.get 0
                        i32.load offset=392
                        local.tee 6
                        i32.const 1
                        i32.store8
                        local.get 10
                        i32.const 1
                        i32.add
                        local.set 3
                        local.get 6
                        i32.const 1
                        i32.add
                        local.set 8
                        block  ;; label = @11
                          local.get 16
                          i32.eqz
                          br_if 0 (;@11;)
                          block  ;; label = @12
                            local.get 16
                            i32.const 25
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 6
                            local.get 10
                            i32.sub
                            i32.const 4
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 8
                            local.get 3
                            i32.load align=1
                            local.tee 5
                            i32.store align=1
                            block (result v128)  ;; label = @13
                              v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                              local.get 5
                              i32x4.splat
                              local.tee 29
                              i16x8.extend_low_i8x16_u
                              i32x4.extend_low_i16x8_u
                              local.tee 30
                              i32x4.sub
                              local.get 30
                              local.get 29
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              i8x16.lt_s
                              i16x8.extend_low_i8x16_s
                              i32x4.extend_low_i16x8_s
                              v128.bitselect
                              local.tee 29
                              local.get 9
                              i32.const 60
                              i32.and
                              local.tee 11
                              i32.const 4
                              i32.eq
                              br_if 0 (;@13;)
                              drop
                              local.get 6
                              local.get 10
                              i32.load offset=5 align=1
                              local.tee 5
                              i32.store offset=5 align=1
                              v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                              local.get 5
                              i32x4.splat
                              local.tee 30
                              i16x8.extend_low_i8x16_u
                              i32x4.extend_low_i16x8_u
                              local.tee 31
                              i32x4.sub
                              local.get 31
                              local.get 30
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              i8x16.lt_s
                              i16x8.extend_low_i8x16_s
                              i32x4.extend_low_i16x8_s
                              v128.bitselect
                              local.get 29
                              i32x4.add
                              local.tee 29
                              local.get 11
                              i32.const 8
                              i32.eq
                              br_if 0 (;@13;)
                              drop
                              local.get 6
                              local.get 10
                              i32.load offset=9 align=1
                              local.tee 5
                              i32.store offset=9 align=1
                              v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                              local.get 5
                              i32x4.splat
                              local.tee 30
                              i16x8.extend_low_i8x16_u
                              i32x4.extend_low_i16x8_u
                              local.tee 31
                              i32x4.sub
                              local.get 31
                              local.get 30
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              i8x16.lt_s
                              i16x8.extend_low_i8x16_s
                              i32x4.extend_low_i16x8_s
                              v128.bitselect
                              local.get 29
                              i32x4.add
                              local.tee 29
                              local.get 11
                              i32.const 12
                              i32.eq
                              br_if 0 (;@13;)
                              drop
                              local.get 6
                              local.get 10
                              i32.load offset=13 align=1
                              local.tee 5
                              i32.store offset=13 align=1
                              v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                              local.get 5
                              i32x4.splat
                              local.tee 30
                              i16x8.extend_low_i8x16_u
                              i32x4.extend_low_i16x8_u
                              local.tee 31
                              i32x4.sub
                              local.get 31
                              local.get 30
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              i8x16.lt_s
                              i16x8.extend_low_i8x16_s
                              i32x4.extend_low_i16x8_s
                              v128.bitselect
                              local.get 29
                              i32x4.add
                              local.tee 29
                              local.get 11
                              i32.const 16
                              i32.eq
                              br_if 0 (;@13;)
                              drop
                              local.get 6
                              local.get 10
                              i32.load offset=17 align=1
                              local.tee 5
                              i32.store offset=17 align=1
                              v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                              local.get 5
                              i32x4.splat
                              local.tee 30
                              i16x8.extend_low_i8x16_u
                              i32x4.extend_low_i16x8_u
                              local.tee 31
                              i32x4.sub
                              local.get 31
                              local.get 30
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              i8x16.lt_s
                              i16x8.extend_low_i8x16_s
                              i32x4.extend_low_i16x8_s
                              v128.bitselect
                              local.get 29
                              i32x4.add
                              local.tee 29
                              local.get 11
                              i32.const 20
                              i32.eq
                              br_if 0 (;@13;)
                              drop
                              local.get 6
                              local.get 10
                              i32.load offset=21 align=1
                              local.tee 5
                              i32.store offset=21 align=1
                              v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                              local.get 5
                              i32x4.splat
                              local.tee 30
                              i16x8.extend_low_i8x16_u
                              i32x4.extend_low_i16x8_u
                              local.tee 31
                              i32x4.sub
                              local.get 31
                              local.get 30
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              i8x16.lt_s
                              i16x8.extend_low_i8x16_s
                              i32x4.extend_low_i16x8_s
                              v128.bitselect
                              local.get 29
                              i32x4.add
                              local.tee 29
                              local.get 11
                              i32.const 24
                              i32.eq
                              br_if 0 (;@13;)
                              drop
                              local.get 6
                              local.get 10
                              i32.load offset=25 align=1
                              local.tee 5
                              i32.store offset=25 align=1
                              v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                              local.get 5
                              i32x4.splat
                              local.tee 30
                              i16x8.extend_low_i8x16_u
                              i32x4.extend_low_i16x8_u
                              local.tee 31
                              i32x4.sub
                              local.get 31
                              local.get 30
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              i8x16.lt_s
                              i16x8.extend_low_i8x16_s
                              i32x4.extend_low_i16x8_s
                              v128.bitselect
                              local.get 29
                              i32x4.add
                              local.tee 29
                              local.get 11
                              i32.const 28
                              i32.eq
                              br_if 0 (;@13;)
                              drop
                              local.get 6
                              local.get 10
                              i32.load offset=29 align=1
                              local.tee 5
                              i32.store offset=29 align=1
                              v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                              local.get 5
                              i32x4.splat
                              local.tee 30
                              i16x8.extend_low_i8x16_u
                              i32x4.extend_low_i16x8_u
                              local.tee 31
                              i32x4.sub
                              local.get 31
                              local.get 30
                              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                              i8x16.lt_s
                              i16x8.extend_low_i8x16_s
                              i32x4.extend_low_i16x8_s
                              v128.bitselect
                              local.get 29
                              i32x4.add
                            end
                            local.set 29
                            local.get 8
                            local.get 11
                            i32.add
                            local.set 8
                            local.get 3
                            local.get 11
                            i32.add
                            local.set 3
                            local.get 29
                            local.get 29
                            local.get 29
                            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                            i32x4.add
                            local.tee 29
                            local.get 29
                            local.get 29
                            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                            i32x4.add
                            i32x4.extract_lane 0
                            local.set 7
                            local.get 9
                            local.get 11
                            i32.eq
                            br_if 1 (;@11;)
                          end
                          block  ;; label = @12
                            local.get 9
                            i32.const 3
                            i32.and
                            local.tee 18
                            i32.eqz
                            if  ;; label = @13
                              local.get 11
                              local.set 5
                              br 1 (;@12;)
                            end
                            local.get 11
                            local.set 5
                            loop  ;; label = @13
                              local.get 8
                              local.get 3
                              i32.load8_s
                              local.tee 12
                              i32.store8
                              local.get 7
                              i32.const 256
                              local.get 12
                              i32.const 255
                              i32.and
                              local.tee 20
                              i32.sub
                              local.get 20
                              local.get 12
                              i32.const 0
                              i32.lt_s
                              select
                              i32.add
                              local.set 7
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                              local.get 8
                              i32.const 1
                              i32.add
                              local.set 8
                              local.get 5
                              i32.const 1
                              i32.add
                              local.set 5
                              local.get 13
                              i32.const 1
                              i32.add
                              local.tee 13
                              local.get 18
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 11
                          local.get 9
                          i32.sub
                          i32.const -3
                          i32.ge_u
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            local.get 8
                            local.get 3
                            i32.load8_s
                            local.tee 11
                            i32.store8
                            local.get 8
                            local.get 3
                            i32.load8_s offset=1
                            local.tee 12
                            i32.store8 offset=1
                            local.get 8
                            local.get 3
                            i32.load8_s offset=2
                            local.tee 13
                            i32.store8 offset=2
                            local.get 8
                            local.get 3
                            i32.load8_s offset=3
                            local.tee 18
                            i32.store8 offset=3
                            local.get 7
                            i32.const 256
                            local.get 11
                            i32.const 255
                            i32.and
                            local.tee 20
                            i32.sub
                            local.get 20
                            local.get 11
                            i32.const 0
                            i32.lt_s
                            select
                            i32.add
                            i32.const 256
                            local.get 12
                            i32.const 255
                            i32.and
                            local.tee 7
                            i32.sub
                            local.get 7
                            local.get 12
                            i32.const 0
                            i32.lt_s
                            select
                            i32.add
                            i32.const 256
                            local.get 13
                            i32.const 255
                            i32.and
                            local.tee 7
                            i32.sub
                            local.get 7
                            local.get 13
                            i32.const 0
                            i32.lt_s
                            select
                            i32.add
                            i32.const 256
                            local.get 18
                            i32.const 255
                            i32.and
                            local.tee 7
                            i32.sub
                            local.get 7
                            local.get 18
                            i32.const 0
                            i32.lt_s
                            select
                            i32.add
                            local.set 7
                            local.get 3
                            i32.const 4
                            i32.add
                            local.set 3
                            local.get 8
                            i32.const 4
                            i32.add
                            local.set 8
                            local.get 5
                            i32.const 4
                            i32.add
                            local.tee 5
                            local.get 9
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        block  ;; label = @11
                          local.get 9
                          local.get 15
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 10
                          local.set 5
                          local.get 9
                          local.set 13
                          loop  ;; label = @12
                            local.get 8
                            local.get 3
                            i32.load8_u
                            local.get 5
                            i32.load8_u offset=1
                            i32.sub
                            local.tee 11
                            i32.store8
                            local.get 7
                            i32.const 256
                            local.get 11
                            i32.const 255
                            i32.and
                            local.tee 12
                            i32.sub
                            local.get 12
                            local.get 11
                            i32.extend8_s
                            i32.const 0
                            i32.lt_s
                            select
                            i32.add
                            local.tee 7
                            local.get 4
                            i32.gt_u
                            br_if 1 (;@11;)
                            local.get 8
                            i32.const 1
                            i32.add
                            local.set 8
                            local.get 3
                            i32.const 1
                            i32.add
                            local.set 3
                            local.get 5
                            i32.const 1
                            i32.add
                            local.set 5
                            local.get 13
                            i32.const 1
                            i32.add
                            local.tee 13
                            local.get 15
                            i32.lt_u
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 10
                        local.get 4
                        local.get 7
                        i32.le_u
                        br_if 0 (;@10;)
                        drop
                        local.get 0
                        i32.load offset=396
                        local.tee 5
                        if  ;; label = @11
                          local.get 0
                          local.get 6
                          i32.store offset=396
                          local.get 0
                          local.get 5
                          i32.store offset=392
                        end
                        local.get 7
                        local.set 4
                        local.get 6
                      end
                      local.set 11
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 14
                          i32.const 32
                          i32.eq
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=392
                            local.tee 11
                            i32.const 2
                            i32.store8
                            local.get 15
                            i32.eqz
                            br_if 5 (;@7;)
                            local.get 0
                            i32.load offset=384
                            local.set 3
                            i32.const 0
                            local.set 7
                            local.get 15
                            i32.const 16
                            i32.lt_u
                            br_if 1 (;@11;)
                            local.get 11
                            local.get 10
                            i32.sub
                            i32.const 16
                            i32.lt_u
                            br_if 1 (;@11;)
                            local.get 11
                            local.get 3
                            i32.sub
                            i32.const 16
                            i32.lt_u
                            br_if 1 (;@11;)
                            local.get 10
                            i32.const 1
                            i32.add
                            local.set 6
                            local.get 11
                            i32.const 1
                            i32.add
                            local.set 9
                            local.get 3
                            i32.const 1
                            i32.add
                            local.set 12
                            local.get 10
                            local.get 15
                            i32.const -16
                            i32.and
                            local.tee 5
                            i32.add
                            local.set 10
                            local.get 5
                            local.get 11
                            i32.add
                            local.set 8
                            local.get 3
                            local.get 5
                            i32.add
                            local.set 3
                            i32.const 0
                            local.set 4
                            loop  ;; label = @13
                              local.get 4
                              local.get 9
                              i32.add
                              local.get 4
                              local.get 6
                              i32.add
                              v128.load align=1
                              local.get 4
                              local.get 12
                              i32.add
                              v128.load align=1
                              i8x16.sub
                              v128.store align=1
                              local.get 4
                              i32.const 16
                              i32.add
                              local.tee 4
                              local.get 5
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            local.get 5
                            local.get 15
                            i32.eq
                            br_if 5 (;@7;)
                            br 2 (;@10;)
                          end
                          block  ;; label = @12
                            local.get 14
                            i32.const 32
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=392
                            local.tee 5
                            i32.const 2
                            i32.store8
                            block  ;; label = @13
                              local.get 15
                              i32.eqz
                              if  ;; label = @14
                                i32.const 0
                                local.set 6
                                br 1 (;@13;)
                              end
                              local.get 0
                              i32.load offset=384
                              local.set 3
                              local.get 5
                              local.set 8
                              local.get 10
                              local.set 7
                              i32.const 0
                              local.set 6
                              i32.const 0
                              local.set 13
                              loop  ;; label = @14
                                local.get 8
                                local.get 7
                                i32.load8_u offset=1
                                local.get 3
                                i32.load8_u offset=1
                                i32.sub
                                local.tee 12
                                i32.store8 offset=1
                                local.get 6
                                i32.const 256
                                local.get 12
                                i32.const 255
                                i32.and
                                local.tee 18
                                i32.sub
                                local.get 18
                                local.get 12
                                i32.extend8_s
                                i32.const 0
                                i32.lt_s
                                select
                                i32.add
                                local.tee 6
                                local.get 4
                                i32.gt_u
                                br_if 1 (;@13;)
                                local.get 8
                                i32.const 1
                                i32.add
                                local.set 8
                                local.get 3
                                i32.const 1
                                i32.add
                                local.set 3
                                local.get 7
                                i32.const 1
                                i32.add
                                local.set 7
                                local.get 13
                                i32.const 1
                                i32.add
                                local.tee 13
                                local.get 15
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 4
                            local.get 6
                            i32.le_u
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=396
                            local.tee 4
                            if  ;; label = @13
                              local.get 0
                              local.get 5
                              i32.store offset=396
                              local.get 0
                              local.get 4
                              i32.store offset=392
                            end
                            local.get 6
                            local.set 4
                            local.get 5
                            local.set 11
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 14
                              i32.const 64
                              i32.eq
                              if  ;; label = @14
                                local.get 0
                                i32.load offset=392
                                local.tee 11
                                i32.const 3
                                i32.store8
                                local.get 10
                                i32.const 1
                                i32.add
                                local.set 8
                                local.get 11
                                i32.const 1
                                i32.add
                                local.set 3
                                local.get 0
                                i32.load offset=384
                                local.tee 7
                                i32.const 1
                                i32.add
                                local.set 4
                                block  ;; label = @15
                                  local.get 16
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 5
                                  block  ;; label = @16
                                    local.get 16
                                    i32.const 121
                                    i32.lt_u
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 13
                                      br 1 (;@16;)
                                    end
                                    local.get 11
                                    local.get 10
                                    i32.sub
                                    i32.const 16
                                    i32.lt_u
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 13
                                      br 1 (;@16;)
                                    end
                                    local.get 11
                                    local.get 7
                                    i32.sub
                                    i32.const 16
                                    i32.lt_u
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 13
                                      br 1 (;@16;)
                                    end
                                    local.get 3
                                    local.get 8
                                    v128.load align=1
                                    local.get 4
                                    v128.load align=1
                                    i32.const 1
                                    i8x16.shr_u
                                    i8x16.sub
                                    v128.store align=1
                                    local.get 9
                                    i32.const 48
                                    i32.and
                                    local.tee 13
                                    i32.const 16
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 11
                                      local.get 10
                                      v128.load offset=17 align=1
                                      local.get 7
                                      v128.load offset=17 align=1
                                      i32.const 1
                                      i8x16.shr_u
                                      i8x16.sub
                                      v128.store offset=17 align=1
                                    end
                                    local.get 4
                                    local.get 13
                                    i32.add
                                    local.set 4
                                    local.get 3
                                    local.get 13
                                    i32.add
                                    local.set 3
                                    local.get 8
                                    local.get 13
                                    i32.add
                                    local.set 8
                                    local.get 9
                                    local.get 13
                                    i32.eq
                                    br_if 1 (;@15;)
                                  end
                                  block  ;; label = @16
                                    local.get 9
                                    i32.const 3
                                    i32.and
                                    local.tee 6
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 13
                                      local.set 7
                                      br 1 (;@16;)
                                    end
                                    local.get 13
                                    local.set 7
                                    loop  ;; label = @17
                                      local.get 3
                                      local.get 8
                                      i32.load8_u
                                      local.get 4
                                      i32.load8_u
                                      i32.const 1
                                      i32.shr_u
                                      i32.sub
                                      i32.store8
                                      local.get 8
                                      i32.const 1
                                      i32.add
                                      local.set 8
                                      local.get 3
                                      i32.const 1
                                      i32.add
                                      local.set 3
                                      local.get 4
                                      i32.const 1
                                      i32.add
                                      local.set 4
                                      local.get 7
                                      i32.const 1
                                      i32.add
                                      local.set 7
                                      local.get 5
                                      i32.const 1
                                      i32.add
                                      local.tee 5
                                      local.get 6
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 13
                                  local.get 9
                                  i32.sub
                                  i32.const -3
                                  i32.ge_u
                                  br_if 0 (;@15;)
                                  loop  ;; label = @16
                                    local.get 3
                                    local.get 8
                                    i32.load8_u
                                    local.get 4
                                    i32.load8_u
                                    i32.const 1
                                    i32.shr_u
                                    i32.sub
                                    i32.store8
                                    local.get 3
                                    local.get 8
                                    i32.load8_u offset=1
                                    local.get 4
                                    i32.load8_u offset=1
                                    i32.const 1
                                    i32.shr_u
                                    i32.sub
                                    i32.store8 offset=1
                                    local.get 3
                                    local.get 8
                                    i32.load8_u offset=2
                                    local.get 4
                                    i32.load8_u offset=2
                                    i32.const 1
                                    i32.shr_u
                                    i32.sub
                                    i32.store8 offset=2
                                    local.get 3
                                    local.get 8
                                    i32.load8_u offset=3
                                    local.get 4
                                    i32.load8_u offset=3
                                    i32.const 1
                                    i32.shr_u
                                    i32.sub
                                    i32.store8 offset=3
                                    local.get 8
                                    i32.const 4
                                    i32.add
                                    local.set 8
                                    local.get 3
                                    i32.const 4
                                    i32.add
                                    local.set 3
                                    local.get 4
                                    i32.const 4
                                    i32.add
                                    local.set 4
                                    local.get 7
                                    i32.const 4
                                    i32.add
                                    local.tee 7
                                    local.get 9
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 9
                                local.get 15
                                i32.ge_u
                                br_if 7 (;@7;)
                                local.get 15
                                local.get 9
                                i32.sub
                                local.tee 14
                                i32.const 16
                                i32.lt_u
                                br_if 1 (;@13;)
                                local.get 10
                                local.get 3
                                i32.sub
                                i32.const -17
                                i32.gt_u
                                br_if 1 (;@13;)
                                local.get 3
                                local.get 8
                                i32.sub
                                i32.const 16
                                i32.lt_u
                                br_if 1 (;@13;)
                                local.get 3
                                local.get 4
                                i32.sub
                                i32.const 16
                                i32.lt_u
                                br_if 1 (;@13;)
                                local.get 10
                                i32.const 1
                                i32.add
                                local.set 16
                                local.get 8
                                local.get 14
                                i32.const -16
                                i32.and
                                local.tee 12
                                i32.add
                                local.set 6
                                local.get 3
                                local.get 12
                                i32.add
                                local.set 5
                                local.get 4
                                local.get 12
                                i32.add
                                local.set 7
                                local.get 10
                                local.get 12
                                i32.add
                                local.set 10
                                local.get 9
                                local.get 12
                                i32.add
                                local.set 9
                                i32.const 0
                                local.set 13
                                loop  ;; label = @15
                                  local.get 3
                                  local.get 13
                                  i32.add
                                  local.get 8
                                  local.get 13
                                  i32.add
                                  v128.load align=1
                                  local.get 13
                                  local.get 16
                                  i32.add
                                  v128.load align=1
                                  local.tee 29
                                  local.get 4
                                  local.get 13
                                  i32.add
                                  v128.load align=1
                                  local.tee 30
                                  v128.and
                                  local.get 29
                                  local.get 30
                                  v128.xor
                                  i32.const 1
                                  i8x16.shr_u
                                  i8x16.add
                                  i8x16.sub
                                  v128.store align=1
                                  local.get 13
                                  i32.const 16
                                  i32.add
                                  local.tee 13
                                  local.get 12
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                                local.get 12
                                local.get 14
                                i32.eq
                                br_if 7 (;@7;)
                                br 2 (;@12;)
                              end
                              block  ;; label = @14
                                local.get 14
                                i32.const 64
                                i32.and
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                i32.load offset=392
                                local.tee 13
                                i32.const 3
                                i32.store8
                                local.get 10
                                i32.const 1
                                i32.add
                                local.set 3
                                local.get 13
                                i32.const 1
                                i32.add
                                local.set 8
                                local.get 0
                                i32.load offset=384
                                local.tee 6
                                i32.const 1
                                i32.add
                                local.set 7
                                block  ;; label = @15
                                  local.get 16
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 0
                                    local.set 5
                                    br 1 (;@15;)
                                  end
                                  i32.const 0
                                  local.set 5
                                  block  ;; label = @16
                                    local.get 16
                                    i32.const 25
                                    i32.lt_u
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 12
                                      br 1 (;@16;)
                                    end
                                    local.get 13
                                    local.get 10
                                    i32.sub
                                    i32.const 4
                                    i32.lt_u
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 12
                                      br 1 (;@16;)
                                    end
                                    local.get 13
                                    local.get 6
                                    i32.sub
                                    i32.const 4
                                    i32.lt_u
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 12
                                      br 1 (;@16;)
                                    end
                                    local.get 8
                                    local.get 3
                                    v128.load32_zero align=1
                                    local.get 7
                                    v128.load32_zero align=1
                                    i32.const 1
                                    i8x16.shr_u
                                    i8x16.sub
                                    local.tee 29
                                    v128.store32_lane align=1 0
                                    block (result v128)  ;; label = @17
                                      v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                      local.get 29
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 30
                                      i32x4.sub
                                      local.get 30
                                      local.get 29
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      i8x16.lt_s
                                      i16x8.extend_low_i8x16_s
                                      i32x4.extend_low_i16x8_s
                                      v128.bitselect
                                      local.tee 30
                                      local.get 9
                                      i32.const 60
                                      i32.and
                                      local.tee 12
                                      i32.const 4
                                      i32.eq
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 13
                                      i32.const 5
                                      i32.add
                                      local.get 10
                                      i32.const 5
                                      i32.add
                                      v128.load32_zero align=1
                                      local.get 6
                                      i32.const 5
                                      i32.add
                                      v128.load32_zero align=1
                                      i32.const 1
                                      i8x16.shr_u
                                      i8x16.sub
                                      local.tee 29
                                      v128.store32_lane align=1 0
                                      v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                      local.get 29
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 31
                                      i32x4.sub
                                      local.get 31
                                      local.get 29
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      i8x16.lt_s
                                      i16x8.extend_low_i8x16_s
                                      i32x4.extend_low_i16x8_s
                                      v128.bitselect
                                      local.get 30
                                      i32x4.add
                                      local.tee 30
                                      local.get 12
                                      i32.const 8
                                      i32.eq
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 13
                                      i32.const 9
                                      i32.add
                                      local.get 10
                                      i32.const 9
                                      i32.add
                                      v128.load32_zero align=1
                                      local.get 6
                                      i32.const 9
                                      i32.add
                                      v128.load32_zero align=1
                                      i32.const 1
                                      i8x16.shr_u
                                      i8x16.sub
                                      local.tee 29
                                      v128.store32_lane align=1 0
                                      v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                      local.get 29
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 31
                                      i32x4.sub
                                      local.get 31
                                      local.get 29
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      i8x16.lt_s
                                      i16x8.extend_low_i8x16_s
                                      i32x4.extend_low_i16x8_s
                                      v128.bitselect
                                      local.get 30
                                      i32x4.add
                                      local.tee 30
                                      local.get 12
                                      i32.const 12
                                      i32.eq
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 13
                                      i32.const 13
                                      i32.add
                                      local.get 10
                                      i32.const 13
                                      i32.add
                                      v128.load32_zero align=1
                                      local.get 6
                                      i32.const 13
                                      i32.add
                                      v128.load32_zero align=1
                                      i32.const 1
                                      i8x16.shr_u
                                      i8x16.sub
                                      local.tee 29
                                      v128.store32_lane align=1 0
                                      v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                      local.get 29
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 31
                                      i32x4.sub
                                      local.get 31
                                      local.get 29
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      i8x16.lt_s
                                      i16x8.extend_low_i8x16_s
                                      i32x4.extend_low_i16x8_s
                                      v128.bitselect
                                      local.get 30
                                      i32x4.add
                                      local.tee 30
                                      local.get 12
                                      i32.const 16
                                      i32.eq
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 13
                                      i32.const 17
                                      i32.add
                                      local.get 10
                                      i32.const 17
                                      i32.add
                                      v128.load32_zero align=1
                                      local.get 6
                                      i32.const 17
                                      i32.add
                                      v128.load32_zero align=1
                                      i32.const 1
                                      i8x16.shr_u
                                      i8x16.sub
                                      local.tee 29
                                      v128.store32_lane align=1 0
                                      v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                      local.get 29
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 31
                                      i32x4.sub
                                      local.get 31
                                      local.get 29
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      i8x16.lt_s
                                      i16x8.extend_low_i8x16_s
                                      i32x4.extend_low_i16x8_s
                                      v128.bitselect
                                      local.get 30
                                      i32x4.add
                                      local.tee 30
                                      local.get 12
                                      i32.const 20
                                      i32.eq
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 13
                                      i32.const 21
                                      i32.add
                                      local.get 10
                                      i32.const 21
                                      i32.add
                                      v128.load32_zero align=1
                                      local.get 6
                                      i32.const 21
                                      i32.add
                                      v128.load32_zero align=1
                                      i32.const 1
                                      i8x16.shr_u
                                      i8x16.sub
                                      local.tee 29
                                      v128.store32_lane align=1 0
                                      v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                      local.get 29
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 31
                                      i32x4.sub
                                      local.get 31
                                      local.get 29
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      i8x16.lt_s
                                      i16x8.extend_low_i8x16_s
                                      i32x4.extend_low_i16x8_s
                                      v128.bitselect
                                      local.get 30
                                      i32x4.add
                                      local.tee 30
                                      local.get 12
                                      i32.const 24
                                      i32.eq
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 13
                                      i32.const 25
                                      i32.add
                                      local.get 10
                                      i32.const 25
                                      i32.add
                                      v128.load32_zero align=1
                                      local.get 6
                                      i32.const 25
                                      i32.add
                                      v128.load32_zero align=1
                                      i32.const 1
                                      i8x16.shr_u
                                      i8x16.sub
                                      local.tee 29
                                      v128.store32_lane align=1 0
                                      v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                      local.get 29
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 31
                                      i32x4.sub
                                      local.get 31
                                      local.get 29
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      i8x16.lt_s
                                      i16x8.extend_low_i8x16_s
                                      i32x4.extend_low_i16x8_s
                                      v128.bitselect
                                      local.get 30
                                      i32x4.add
                                      local.tee 30
                                      local.get 12
                                      i32.const 28
                                      i32.eq
                                      br_if 0 (;@17;)
                                      drop
                                      local.get 13
                                      i32.const 29
                                      i32.add
                                      local.get 10
                                      i32.const 29
                                      i32.add
                                      v128.load32_zero align=1
                                      local.get 6
                                      i32.const 29
                                      i32.add
                                      v128.load32_zero align=1
                                      i32.const 1
                                      i8x16.shr_u
                                      i8x16.sub
                                      local.tee 29
                                      v128.store32_lane align=1 0
                                      v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                      local.get 29
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 31
                                      i32x4.sub
                                      local.get 31
                                      local.get 29
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      i8x16.lt_s
                                      i16x8.extend_low_i8x16_s
                                      i32x4.extend_low_i16x8_s
                                      v128.bitselect
                                      local.get 30
                                      i32x4.add
                                    end
                                    local.set 29
                                    local.get 7
                                    local.get 12
                                    i32.add
                                    local.set 7
                                    local.get 8
                                    local.get 12
                                    i32.add
                                    local.set 8
                                    local.get 3
                                    local.get 12
                                    i32.add
                                    local.set 3
                                    local.get 29
                                    local.get 29
                                    local.get 29
                                    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                    i32x4.add
                                    local.tee 29
                                    local.get 29
                                    local.get 29
                                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                    i32x4.add
                                    i32x4.extract_lane 0
                                    local.set 5
                                    local.get 9
                                    local.get 12
                                    i32.eq
                                    br_if 1 (;@15;)
                                  end
                                  local.get 12
                                  i32.const 1
                                  i32.or
                                  local.set 6
                                  local.get 19
                                  i32.const 8
                                  i32.and
                                  if  ;; label = @16
                                    local.get 8
                                    local.get 3
                                    i32.load8_u
                                    local.get 7
                                    i32.load8_u
                                    i32.const 1
                                    i32.shr_u
                                    i32.sub
                                    local.tee 12
                                    i32.store8
                                    local.get 5
                                    i32.const 256
                                    local.get 12
                                    i32.const 255
                                    i32.and
                                    local.tee 18
                                    i32.sub
                                    local.get 18
                                    local.get 12
                                    i32.extend8_s
                                    i32.const 0
                                    i32.lt_s
                                    select
                                    i32.add
                                    local.set 5
                                    local.get 8
                                    i32.const 1
                                    i32.add
                                    local.set 8
                                    local.get 6
                                    local.set 12
                                    local.get 7
                                    i32.const 1
                                    i32.add
                                    local.set 7
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 3
                                  end
                                  local.get 6
                                  local.get 9
                                  i32.eq
                                  br_if 0 (;@15;)
                                  loop  ;; label = @16
                                    local.get 8
                                    local.get 3
                                    i32.load8_u
                                    local.get 7
                                    i32.load8_u
                                    i32.const 1
                                    i32.shr_u
                                    i32.sub
                                    local.tee 6
                                    i32.store8
                                    local.get 8
                                    local.get 3
                                    i32.load8_u offset=1
                                    local.get 7
                                    i32.load8_u offset=1
                                    i32.const 1
                                    i32.shr_u
                                    i32.sub
                                    local.tee 18
                                    i32.store8 offset=1
                                    local.get 5
                                    i32.const 256
                                    local.get 6
                                    i32.const 255
                                    i32.and
                                    local.tee 20
                                    i32.sub
                                    local.get 20
                                    local.get 6
                                    i32.extend8_s
                                    i32.const 0
                                    i32.lt_s
                                    select
                                    i32.add
                                    i32.const 256
                                    local.get 18
                                    i32.const 255
                                    i32.and
                                    local.tee 5
                                    i32.sub
                                    local.get 5
                                    local.get 18
                                    i32.extend8_s
                                    i32.const 0
                                    i32.lt_s
                                    select
                                    i32.add
                                    local.set 5
                                    local.get 3
                                    i32.const 2
                                    i32.add
                                    local.set 3
                                    local.get 8
                                    i32.const 2
                                    i32.add
                                    local.set 8
                                    local.get 7
                                    i32.const 2
                                    i32.add
                                    local.set 7
                                    local.get 12
                                    i32.const 2
                                    i32.add
                                    local.tee 12
                                    local.get 9
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                end
                                block  ;; label = @15
                                  local.get 9
                                  local.get 15
                                  i32.ge_u
                                  br_if 0 (;@15;)
                                  local.get 10
                                  local.set 6
                                  local.get 9
                                  local.set 12
                                  loop  ;; label = @16
                                    local.get 8
                                    local.get 3
                                    i32.load8_u
                                    local.get 6
                                    i32.load8_u offset=1
                                    local.get 7
                                    i32.load8_u
                                    i32.add
                                    i32.const 1
                                    i32.shr_u
                                    i32.sub
                                    local.tee 18
                                    i32.store8
                                    local.get 5
                                    i32.const 256
                                    local.get 18
                                    i32.const 255
                                    i32.and
                                    local.tee 20
                                    i32.sub
                                    local.get 20
                                    local.get 18
                                    i32.extend8_s
                                    i32.const 0
                                    i32.lt_s
                                    select
                                    i32.add
                                    local.tee 5
                                    local.get 4
                                    i32.gt_u
                                    br_if 1 (;@15;)
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 3
                                    local.get 7
                                    i32.const 1
                                    i32.add
                                    local.set 7
                                    local.get 8
                                    i32.const 1
                                    i32.add
                                    local.set 8
                                    local.get 6
                                    i32.const 1
                                    i32.add
                                    local.set 6
                                    local.get 12
                                    i32.const 1
                                    i32.add
                                    local.tee 12
                                    local.get 15
                                    i32.lt_u
                                    br_if 0 (;@16;)
                                  end
                                end
                                local.get 4
                                local.get 5
                                i32.le_u
                                br_if 0 (;@14;)
                                local.get 0
                                i32.load offset=396
                                local.tee 4
                                if  ;; label = @15
                                  local.get 0
                                  local.get 13
                                  i32.store offset=396
                                  local.get 0
                                  local.get 4
                                  i32.store offset=392
                                end
                                local.get 5
                                local.set 4
                                local.get 13
                                local.set 11
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 14
                                  i32.const 128
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 0
                                    i32.load offset=392
                                    local.tee 11
                                    i32.const 4
                                    i32.store8
                                    local.get 10
                                    i32.const 1
                                    i32.add
                                    local.set 4
                                    local.get 11
                                    i32.const 1
                                    i32.add
                                    local.set 3
                                    local.get 0
                                    i32.load offset=384
                                    local.tee 7
                                    i32.const 1
                                    i32.add
                                    local.set 8
                                    block  ;; label = @17
                                      local.get 16
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      i32.const 0
                                      local.set 6
                                      block  ;; label = @18
                                        local.get 16
                                        i32.const 121
                                        i32.lt_u
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 12
                                          br 1 (;@18;)
                                        end
                                        local.get 11
                                        local.get 10
                                        i32.sub
                                        i32.const 16
                                        i32.lt_u
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 12
                                          br 1 (;@18;)
                                        end
                                        local.get 11
                                        local.get 7
                                        i32.sub
                                        i32.const 16
                                        i32.lt_u
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 12
                                          br 1 (;@18;)
                                        end
                                        local.get 3
                                        local.get 4
                                        v128.load align=1
                                        local.get 8
                                        v128.load align=1
                                        i8x16.sub
                                        v128.store align=1
                                        local.get 9
                                        i32.const 48
                                        i32.and
                                        local.tee 12
                                        i32.const 16
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 11
                                          local.get 10
                                          v128.load offset=17 align=1
                                          local.get 7
                                          v128.load offset=17 align=1
                                          i8x16.sub
                                          v128.store offset=17 align=1
                                        end
                                        local.get 4
                                        local.get 12
                                        i32.add
                                        local.set 4
                                        local.get 3
                                        local.get 12
                                        i32.add
                                        local.set 3
                                        local.get 8
                                        local.get 12
                                        i32.add
                                        local.set 8
                                        local.get 9
                                        local.get 12
                                        i32.eq
                                        br_if 1 (;@17;)
                                      end
                                      block  ;; label = @18
                                        local.get 9
                                        i32.const 3
                                        i32.and
                                        local.tee 13
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 12
                                          local.set 5
                                          br 1 (;@18;)
                                        end
                                        local.get 12
                                        local.set 5
                                        loop  ;; label = @19
                                          local.get 3
                                          local.get 4
                                          i32.load8_u
                                          local.get 8
                                          i32.load8_u
                                          i32.sub
                                          i32.store8
                                          local.get 8
                                          i32.const 1
                                          i32.add
                                          local.set 8
                                          local.get 3
                                          i32.const 1
                                          i32.add
                                          local.set 3
                                          local.get 4
                                          i32.const 1
                                          i32.add
                                          local.set 4
                                          local.get 5
                                          i32.const 1
                                          i32.add
                                          local.set 5
                                          local.get 6
                                          i32.const 1
                                          i32.add
                                          local.tee 6
                                          local.get 13
                                          i32.ne
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 12
                                      local.get 9
                                      i32.sub
                                      i32.const -3
                                      i32.ge_u
                                      br_if 0 (;@17;)
                                      loop  ;; label = @18
                                        local.get 3
                                        local.get 4
                                        i32.load8_u
                                        local.get 8
                                        i32.load8_u
                                        i32.sub
                                        i32.store8
                                        local.get 3
                                        local.get 4
                                        i32.load8_u offset=1
                                        local.get 8
                                        i32.load8_u offset=1
                                        i32.sub
                                        i32.store8 offset=1
                                        local.get 3
                                        local.get 4
                                        i32.load8_u offset=2
                                        local.get 8
                                        i32.load8_u offset=2
                                        i32.sub
                                        i32.store8 offset=2
                                        local.get 3
                                        local.get 4
                                        i32.load8_u offset=3
                                        local.get 8
                                        i32.load8_u offset=3
                                        i32.sub
                                        i32.store8 offset=3
                                        local.get 8
                                        i32.const 4
                                        i32.add
                                        local.set 8
                                        local.get 3
                                        i32.const 4
                                        i32.add
                                        local.set 3
                                        local.get 4
                                        i32.const 4
                                        i32.add
                                        local.set 4
                                        local.get 5
                                        i32.const 4
                                        i32.add
                                        local.tee 5
                                        local.get 9
                                        i32.ne
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 9
                                    local.get 15
                                    i32.ge_u
                                    br_if 9 (;@7;)
                                    local.get 15
                                    local.get 9
                                    i32.sub
                                    local.tee 16
                                    i32.const 16
                                    i32.lt_u
                                    br_if 1 (;@15;)
                                    local.get 7
                                    local.get 3
                                    i32.sub
                                    i32.const -17
                                    i32.gt_u
                                    br_if 1 (;@15;)
                                    local.get 3
                                    local.get 8
                                    i32.sub
                                    i32.const 16
                                    i32.lt_u
                                    br_if 1 (;@15;)
                                    local.get 3
                                    local.get 4
                                    i32.sub
                                    i32.const 16
                                    i32.lt_u
                                    br_if 1 (;@15;)
                                    local.get 10
                                    local.get 3
                                    i32.sub
                                    i32.const -17
                                    i32.gt_u
                                    br_if 1 (;@15;)
                                    local.get 7
                                    i32.const 1
                                    i32.add
                                    local.set 19
                                    local.get 10
                                    i32.const 1
                                    i32.add
                                    local.set 18
                                    local.get 9
                                    local.get 16
                                    i32.const -16
                                    i32.and
                                    local.tee 14
                                    i32.add
                                    local.set 9
                                    local.get 10
                                    local.get 14
                                    i32.add
                                    local.set 10
                                    local.get 7
                                    local.get 14
                                    i32.add
                                    local.set 7
                                    local.get 8
                                    local.get 14
                                    i32.add
                                    local.set 13
                                    local.get 3
                                    local.get 14
                                    i32.add
                                    local.set 6
                                    local.get 4
                                    local.get 14
                                    i32.add
                                    local.set 5
                                    i32.const 0
                                    local.set 12
                                    loop  ;; label = @17
                                      local.get 3
                                      local.get 12
                                      i32.add
                                      local.get 4
                                      local.get 12
                                      i32.add
                                      v128.load align=1
                                      local.get 12
                                      local.get 19
                                      i32.add
                                      v128.load align=1
                                      local.tee 29
                                      local.get 8
                                      local.get 12
                                      i32.add
                                      v128.load align=1
                                      local.tee 30
                                      local.get 29
                                      local.get 12
                                      local.get 18
                                      i32.add
                                      v128.load align=1
                                      local.tee 31
                                      i8x16.max_u
                                      local.get 31
                                      local.get 29
                                      i8x16.min_u
                                      i8x16.sub
                                      local.tee 33
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 34
                                      local.get 31
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.get 29
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 32
                                      i32x4.sub
                                      local.get 30
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.get 32
                                      i32x4.sub
                                      i32x4.add
                                      i32x4.abs
                                      local.tee 35
                                      i32x4.gt_u
                                      local.get 33
                                      local.get 29
                                      i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 36
                                      local.get 31
                                      local.get 29
                                      i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.get 29
                                      local.get 29
                                      i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 32
                                      i32x4.sub
                                      local.get 30
                                      local.get 29
                                      i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.get 32
                                      i32x4.sub
                                      i32x4.add
                                      i32x4.abs
                                      local.tee 37
                                      i32x4.gt_u
                                      i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
                                      local.get 33
                                      local.get 29
                                      i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 38
                                      local.get 31
                                      local.get 29
                                      i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.get 29
                                      local.get 29
                                      i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 32
                                      i32x4.sub
                                      local.get 30
                                      local.get 29
                                      i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.get 32
                                      i32x4.sub
                                      i32x4.add
                                      i32x4.abs
                                      local.tee 39
                                      i32x4.gt_u
                                      local.tee 32
                                      i32x4.extract_lane 0
                                      i8x16.replace_lane 8
                                      local.get 32
                                      i32x4.extract_lane 1
                                      i8x16.replace_lane 9
                                      local.get 32
                                      i32x4.extract_lane 2
                                      i8x16.replace_lane 10
                                      local.get 32
                                      i32x4.extract_lane 3
                                      i8x16.replace_lane 11
                                      local.get 33
                                      local.get 29
                                      i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 32
                                      local.get 31
                                      local.get 29
                                      i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.get 29
                                      local.get 29
                                      i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.tee 33
                                      i32x4.sub
                                      local.get 30
                                      local.get 29
                                      i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      local.get 33
                                      i32x4.sub
                                      i32x4.add
                                      i32x4.abs
                                      local.tee 40
                                      i32x4.gt_u
                                      local.tee 33
                                      i32x4.extract_lane 0
                                      i8x16.replace_lane 12
                                      local.get 33
                                      i32x4.extract_lane 1
                                      i8x16.replace_lane 13
                                      local.get 33
                                      i32x4.extract_lane 2
                                      i8x16.replace_lane 14
                                      local.get 33
                                      i32x4.extract_lane 3
                                      i8x16.replace_lane 15
                                      v128.bitselect
                                      local.get 31
                                      local.get 34
                                      local.get 35
                                      i32x4.min_u
                                      local.get 30
                                      local.get 29
                                      i8x16.max_u
                                      local.get 30
                                      local.get 29
                                      i8x16.min_u
                                      i8x16.sub
                                      local.tee 29
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      i32x4.lt_u
                                      local.get 36
                                      local.get 37
                                      i32x4.min_u
                                      local.get 29
                                      local.get 29
                                      i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      i32x4.lt_u
                                      i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
                                      local.get 38
                                      local.get 39
                                      i32x4.min_u
                                      local.get 29
                                      local.get 29
                                      i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      i32x4.lt_u
                                      local.tee 30
                                      i32x4.extract_lane 0
                                      i8x16.replace_lane 8
                                      local.get 30
                                      i32x4.extract_lane 1
                                      i8x16.replace_lane 9
                                      local.get 30
                                      i32x4.extract_lane 2
                                      i8x16.replace_lane 10
                                      local.get 30
                                      i32x4.extract_lane 3
                                      i8x16.replace_lane 11
                                      local.get 32
                                      local.get 40
                                      i32x4.min_u
                                      local.get 29
                                      local.get 29
                                      i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
                                      i16x8.extend_low_i8x16_u
                                      i32x4.extend_low_i16x8_u
                                      i32x4.lt_u
                                      local.tee 29
                                      i32x4.extract_lane 0
                                      i8x16.replace_lane 12
                                      local.get 29
                                      i32x4.extract_lane 1
                                      i8x16.replace_lane 13
                                      local.get 29
                                      i32x4.extract_lane 2
                                      i8x16.replace_lane 14
                                      local.get 29
                                      i32x4.extract_lane 3
                                      i8x16.replace_lane 15
                                      v128.bitselect
                                      i8x16.sub
                                      v128.store align=1
                                      local.get 12
                                      i32.const 16
                                      i32.add
                                      local.tee 12
                                      local.get 14
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                    local.get 14
                                    local.get 16
                                    i32.eq
                                    br_if 9 (;@7;)
                                    br 2 (;@14;)
                                  end
                                  local.get 14
                                  i32.const 128
                                  i32.and
                                  i32.eqz
                                  br_if 8 (;@7;)
                                  local.get 0
                                  i32.load offset=392
                                  local.tee 12
                                  i32.const 4
                                  i32.store8
                                  local.get 10
                                  i32.const 1
                                  i32.add
                                  local.set 3
                                  local.get 12
                                  i32.const 1
                                  i32.add
                                  local.set 8
                                  local.get 0
                                  i32.load offset=384
                                  local.tee 6
                                  i32.const 1
                                  i32.add
                                  local.set 7
                                  block  ;; label = @16
                                    local.get 16
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 5
                                      br 1 (;@16;)
                                    end
                                    i32.const 0
                                    local.set 5
                                    block  ;; label = @17
                                      local.get 16
                                      i32.const 25
                                      i32.lt_u
                                      if  ;; label = @18
                                        i32.const 0
                                        local.set 14
                                        br 1 (;@17;)
                                      end
                                      local.get 12
                                      local.get 10
                                      i32.sub
                                      i32.const 4
                                      i32.lt_u
                                      if  ;; label = @18
                                        i32.const 0
                                        local.set 14
                                        br 1 (;@17;)
                                      end
                                      local.get 12
                                      local.get 6
                                      i32.sub
                                      i32.const 4
                                      i32.lt_u
                                      if  ;; label = @18
                                        i32.const 0
                                        local.set 14
                                        br 1 (;@17;)
                                      end
                                      local.get 8
                                      local.get 3
                                      v128.load32_zero align=1
                                      local.get 7
                                      v128.load32_zero align=1
                                      i8x16.sub
                                      local.tee 29
                                      v128.store32_lane align=1 0
                                      block (result v128)  ;; label = @18
                                        v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                        local.get 29
                                        i16x8.extend_low_i8x16_u
                                        i32x4.extend_low_i16x8_u
                                        local.tee 30
                                        i32x4.sub
                                        local.get 30
                                        local.get 29
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i8x16.lt_s
                                        i16x8.extend_low_i8x16_s
                                        i32x4.extend_low_i16x8_s
                                        v128.bitselect
                                        local.tee 30
                                        local.get 9
                                        i32.const 60
                                        i32.and
                                        local.tee 14
                                        i32.const 4
                                        i32.eq
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 12
                                        i32.const 5
                                        i32.add
                                        local.get 10
                                        i32.const 5
                                        i32.add
                                        v128.load32_zero align=1
                                        local.get 6
                                        i32.const 5
                                        i32.add
                                        v128.load32_zero align=1
                                        i8x16.sub
                                        local.tee 29
                                        v128.store32_lane align=1 0
                                        v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                        local.get 29
                                        i16x8.extend_low_i8x16_u
                                        i32x4.extend_low_i16x8_u
                                        local.tee 31
                                        i32x4.sub
                                        local.get 31
                                        local.get 29
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i8x16.lt_s
                                        i16x8.extend_low_i8x16_s
                                        i32x4.extend_low_i16x8_s
                                        v128.bitselect
                                        local.get 30
                                        i32x4.add
                                        local.tee 30
                                        local.get 14
                                        i32.const 8
                                        i32.eq
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 12
                                        i32.const 9
                                        i32.add
                                        local.get 10
                                        i32.const 9
                                        i32.add
                                        v128.load32_zero align=1
                                        local.get 6
                                        i32.const 9
                                        i32.add
                                        v128.load32_zero align=1
                                        i8x16.sub
                                        local.tee 29
                                        v128.store32_lane align=1 0
                                        v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                        local.get 29
                                        i16x8.extend_low_i8x16_u
                                        i32x4.extend_low_i16x8_u
                                        local.tee 31
                                        i32x4.sub
                                        local.get 31
                                        local.get 29
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i8x16.lt_s
                                        i16x8.extend_low_i8x16_s
                                        i32x4.extend_low_i16x8_s
                                        v128.bitselect
                                        local.get 30
                                        i32x4.add
                                        local.tee 30
                                        local.get 14
                                        i32.const 12
                                        i32.eq
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 12
                                        i32.const 13
                                        i32.add
                                        local.get 10
                                        i32.const 13
                                        i32.add
                                        v128.load32_zero align=1
                                        local.get 6
                                        i32.const 13
                                        i32.add
                                        v128.load32_zero align=1
                                        i8x16.sub
                                        local.tee 29
                                        v128.store32_lane align=1 0
                                        v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                        local.get 29
                                        i16x8.extend_low_i8x16_u
                                        i32x4.extend_low_i16x8_u
                                        local.tee 31
                                        i32x4.sub
                                        local.get 31
                                        local.get 29
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i8x16.lt_s
                                        i16x8.extend_low_i8x16_s
                                        i32x4.extend_low_i16x8_s
                                        v128.bitselect
                                        local.get 30
                                        i32x4.add
                                        local.tee 30
                                        local.get 14
                                        i32.const 16
                                        i32.eq
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 12
                                        i32.const 17
                                        i32.add
                                        local.get 10
                                        i32.const 17
                                        i32.add
                                        v128.load32_zero align=1
                                        local.get 6
                                        i32.const 17
                                        i32.add
                                        v128.load32_zero align=1
                                        i8x16.sub
                                        local.tee 29
                                        v128.store32_lane align=1 0
                                        v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                        local.get 29
                                        i16x8.extend_low_i8x16_u
                                        i32x4.extend_low_i16x8_u
                                        local.tee 31
                                        i32x4.sub
                                        local.get 31
                                        local.get 29
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i8x16.lt_s
                                        i16x8.extend_low_i8x16_s
                                        i32x4.extend_low_i16x8_s
                                        v128.bitselect
                                        local.get 30
                                        i32x4.add
                                        local.tee 30
                                        local.get 14
                                        i32.const 20
                                        i32.eq
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 12
                                        i32.const 21
                                        i32.add
                                        local.get 10
                                        i32.const 21
                                        i32.add
                                        v128.load32_zero align=1
                                        local.get 6
                                        i32.const 21
                                        i32.add
                                        v128.load32_zero align=1
                                        i8x16.sub
                                        local.tee 29
                                        v128.store32_lane align=1 0
                                        v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                        local.get 29
                                        i16x8.extend_low_i8x16_u
                                        i32x4.extend_low_i16x8_u
                                        local.tee 31
                                        i32x4.sub
                                        local.get 31
                                        local.get 29
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i8x16.lt_s
                                        i16x8.extend_low_i8x16_s
                                        i32x4.extend_low_i16x8_s
                                        v128.bitselect
                                        local.get 30
                                        i32x4.add
                                        local.tee 30
                                        local.get 14
                                        i32.const 24
                                        i32.eq
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 12
                                        i32.const 25
                                        i32.add
                                        local.get 10
                                        i32.const 25
                                        i32.add
                                        v128.load32_zero align=1
                                        local.get 6
                                        i32.const 25
                                        i32.add
                                        v128.load32_zero align=1
                                        i8x16.sub
                                        local.tee 29
                                        v128.store32_lane align=1 0
                                        v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                        local.get 29
                                        i16x8.extend_low_i8x16_u
                                        i32x4.extend_low_i16x8_u
                                        local.tee 31
                                        i32x4.sub
                                        local.get 31
                                        local.get 29
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i8x16.lt_s
                                        i16x8.extend_low_i8x16_s
                                        i32x4.extend_low_i16x8_s
                                        v128.bitselect
                                        local.get 30
                                        i32x4.add
                                        local.tee 30
                                        local.get 14
                                        i32.const 28
                                        i32.eq
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 12
                                        i32.const 29
                                        i32.add
                                        local.get 10
                                        i32.const 29
                                        i32.add
                                        v128.load32_zero align=1
                                        local.get 6
                                        i32.const 29
                                        i32.add
                                        v128.load32_zero align=1
                                        i8x16.sub
                                        local.tee 29
                                        v128.store32_lane align=1 0
                                        v128.const i32x4 0x00000100 0x00000100 0x00000100 0x00000100
                                        local.get 29
                                        i16x8.extend_low_i8x16_u
                                        i32x4.extend_low_i16x8_u
                                        local.tee 31
                                        i32x4.sub
                                        local.get 31
                                        local.get 29
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        i8x16.lt_s
                                        i16x8.extend_low_i8x16_s
                                        i32x4.extend_low_i16x8_s
                                        v128.bitselect
                                        local.get 30
                                        i32x4.add
                                      end
                                      local.set 29
                                      local.get 3
                                      local.get 14
                                      i32.add
                                      local.set 3
                                      local.get 8
                                      local.get 14
                                      i32.add
                                      local.set 8
                                      local.get 7
                                      local.get 14
                                      i32.add
                                      local.set 7
                                      local.get 29
                                      local.get 29
                                      local.get 29
                                      i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                                      i32x4.add
                                      local.tee 29
                                      local.get 29
                                      local.get 29
                                      i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                                      i32x4.add
                                      i32x4.extract_lane 0
                                      local.set 5
                                      local.get 9
                                      local.get 14
                                      i32.eq
                                      br_if 1 (;@16;)
                                    end
                                    local.get 14
                                    i32.const 1
                                    i32.or
                                    local.set 13
                                    local.get 19
                                    i32.const 8
                                    i32.and
                                    if  ;; label = @17
                                      local.get 8
                                      local.get 3
                                      i32.load8_u
                                      local.get 7
                                      i32.load8_u
                                      i32.sub
                                      local.tee 14
                                      i32.store8
                                      local.get 5
                                      i32.const 256
                                      local.get 14
                                      i32.const 255
                                      i32.and
                                      local.tee 16
                                      i32.sub
                                      local.get 16
                                      local.get 14
                                      i32.extend8_s
                                      i32.const 0
                                      i32.lt_s
                                      select
                                      i32.add
                                      local.set 5
                                      local.get 8
                                      i32.const 1
                                      i32.add
                                      local.set 8
                                      local.get 13
                                      local.set 14
                                      local.get 7
                                      i32.const 1
                                      i32.add
                                      local.set 7
                                      local.get 3
                                      i32.const 1
                                      i32.add
                                      local.set 3
                                    end
                                    local.get 9
                                    local.get 13
                                    i32.eq
                                    br_if 0 (;@16;)
                                    loop  ;; label = @17
                                      local.get 8
                                      local.get 3
                                      i32.load8_u
                                      local.get 7
                                      i32.load8_u
                                      i32.sub
                                      local.tee 13
                                      i32.store8
                                      local.get 8
                                      local.get 3
                                      i32.load8_u offset=1
                                      local.get 7
                                      i32.load8_u offset=1
                                      i32.sub
                                      local.tee 16
                                      i32.store8 offset=1
                                      local.get 5
                                      i32.const 256
                                      local.get 13
                                      i32.const 255
                                      i32.and
                                      local.tee 19
                                      i32.sub
                                      local.get 19
                                      local.get 13
                                      i32.extend8_s
                                      i32.const 0
                                      i32.lt_s
                                      select
                                      i32.add
                                      i32.const 256
                                      local.get 16
                                      i32.const 255
                                      i32.and
                                      local.tee 5
                                      i32.sub
                                      local.get 5
                                      local.get 16
                                      i32.extend8_s
                                      i32.const 0
                                      i32.lt_s
                                      select
                                      i32.add
                                      local.set 5
                                      local.get 7
                                      i32.const 2
                                      i32.add
                                      local.set 7
                                      local.get 8
                                      i32.const 2
                                      i32.add
                                      local.set 8
                                      local.get 3
                                      i32.const 2
                                      i32.add
                                      local.set 3
                                      local.get 14
                                      i32.const 2
                                      i32.add
                                      local.tee 14
                                      local.get 9
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  block  ;; label = @16
                                    local.get 9
                                    local.get 15
                                    i32.ge_u
                                    br_if 0 (;@16;)
                                    loop  ;; label = @17
                                      local.get 8
                                      local.get 3
                                      i32.load8_u
                                      local.get 6
                                      i32.load8_u offset=1
                                      local.tee 13
                                      local.get 7
                                      i32.load8_u
                                      local.tee 16
                                      local.get 10
                                      i32.load8_u offset=1
                                      local.tee 19
                                      local.get 13
                                      i32.sub
                                      local.tee 14
                                      local.get 14
                                      i32.const 31
                                      i32.shr_s
                                      local.tee 18
                                      i32.xor
                                      local.get 18
                                      i32.sub
                                      local.tee 18
                                      local.get 14
                                      local.get 16
                                      local.get 13
                                      i32.sub
                                      local.tee 13
                                      i32.add
                                      local.tee 14
                                      local.get 14
                                      i32.const 31
                                      i32.shr_s
                                      local.tee 14
                                      i32.xor
                                      local.get 14
                                      i32.sub
                                      local.tee 14
                                      i32.gt_u
                                      select
                                      local.tee 16
                                      local.get 16
                                      local.get 19
                                      local.get 14
                                      local.get 13
                                      local.get 13
                                      i32.const 31
                                      i32.shr_s
                                      local.tee 16
                                      i32.xor
                                      local.get 16
                                      i32.sub
                                      i32.const 255
                                      i32.and
                                      local.tee 13
                                      i32.lt_u
                                      select
                                      local.get 13
                                      local.get 18
                                      i32.gt_u
                                      select
                                      i32.sub
                                      local.tee 13
                                      i32.store8
                                      local.get 5
                                      i32.const 256
                                      local.get 13
                                      i32.const 255
                                      i32.and
                                      local.tee 14
                                      i32.sub
                                      local.get 14
                                      local.get 13
                                      i32.extend8_s
                                      i32.const 0
                                      i32.lt_s
                                      select
                                      i32.add
                                      local.tee 5
                                      local.get 4
                                      i32.gt_u
                                      br_if 1 (;@16;)
                                      local.get 7
                                      i32.const 1
                                      i32.add
                                      local.set 7
                                      local.get 3
                                      i32.const 1
                                      i32.add
                                      local.set 3
                                      local.get 8
                                      i32.const 1
                                      i32.add
                                      local.set 8
                                      local.get 10
                                      i32.const 1
                                      i32.add
                                      local.set 10
                                      local.get 6
                                      i32.const 1
                                      i32.add
                                      local.set 6
                                      local.get 9
                                      i32.const 1
                                      i32.add
                                      local.tee 9
                                      local.get 15
                                      i32.lt_u
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 4
                                  local.get 5
                                  i32.le_u
                                  br_if 8 (;@7;)
                                  local.get 0
                                  i32.load offset=396
                                  local.tee 5
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 12
                                    i32.store offset=396
                                    local.get 0
                                    local.get 5
                                    i32.store offset=392
                                  end
                                  local.get 12
                                  local.set 11
                                  br 8 (;@7;)
                                end
                                local.get 4
                                local.set 5
                                local.get 3
                                local.set 6
                                local.get 8
                                local.set 13
                              end
                              loop  ;; label = @14
                                local.get 6
                                local.get 5
                                i32.load8_u
                                local.get 7
                                i32.load8_u offset=1
                                local.tee 4
                                local.get 13
                                i32.load8_u
                                local.tee 8
                                local.get 10
                                i32.load8_u offset=1
                                local.tee 12
                                local.get 4
                                i32.sub
                                local.tee 3
                                local.get 3
                                i32.const 31
                                i32.shr_s
                                local.tee 14
                                i32.xor
                                local.get 14
                                i32.sub
                                local.tee 14
                                local.get 3
                                local.get 8
                                local.get 4
                                i32.sub
                                local.tee 4
                                i32.add
                                local.tee 3
                                local.get 3
                                i32.const 31
                                i32.shr_s
                                local.tee 3
                                i32.xor
                                local.get 3
                                i32.sub
                                local.tee 3
                                i32.gt_u
                                select
                                local.tee 8
                                local.get 8
                                local.get 12
                                local.get 3
                                local.get 4
                                local.get 4
                                i32.const 31
                                i32.shr_s
                                local.tee 8
                                i32.xor
                                local.get 8
                                i32.sub
                                i32.const 255
                                i32.and
                                local.tee 4
                                i32.lt_u
                                select
                                local.get 4
                                local.get 14
                                i32.gt_u
                                select
                                i32.sub
                                i32.store8
                                local.get 6
                                i32.const 1
                                i32.add
                                local.set 6
                                local.get 5
                                i32.const 1
                                i32.add
                                local.set 5
                                local.get 13
                                i32.const 1
                                i32.add
                                local.set 13
                                local.get 7
                                i32.const 1
                                i32.add
                                local.set 7
                                local.get 10
                                i32.const 1
                                i32.add
                                local.set 10
                                local.get 9
                                i32.const 1
                                i32.add
                                local.tee 9
                                local.get 15
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              br 6 (;@7;)
                            end
                            local.get 4
                            local.set 7
                            local.get 3
                            local.set 5
                            local.get 8
                            local.set 6
                          end
                          local.get 9
                          i32.const 1
                          i32.add
                          local.set 4
                          local.get 15
                          local.get 9
                          i32.sub
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 5
                            local.get 6
                            i32.load8_u
                            local.get 10
                            i32.load8_u offset=1
                            local.get 7
                            i32.load8_u
                            i32.add
                            i32.const 1
                            i32.shr_u
                            i32.sub
                            i32.store8
                            local.get 7
                            i32.const 1
                            i32.add
                            local.set 7
                            local.get 6
                            i32.const 1
                            i32.add
                            local.set 6
                            local.get 10
                            i32.const 1
                            i32.add
                            local.set 10
                            local.get 4
                            local.set 9
                            local.get 5
                            i32.const 1
                            i32.add
                            local.set 5
                          end
                          local.get 4
                          local.get 15
                          i32.eq
                          br_if 4 (;@7;)
                          loop  ;; label = @12
                            local.get 5
                            local.get 6
                            i32.load8_u
                            local.get 10
                            i32.load8_u offset=1
                            local.get 7
                            i32.load8_u
                            i32.add
                            i32.const 1
                            i32.shr_u
                            i32.sub
                            i32.store8
                            local.get 5
                            local.get 6
                            i32.load8_u offset=1
                            local.get 10
                            i32.load8_u offset=2
                            local.get 7
                            i32.load8_u offset=1
                            i32.add
                            i32.const 1
                            i32.shr_u
                            i32.sub
                            i32.store8 offset=1
                            local.get 5
                            i32.const 2
                            i32.add
                            local.set 5
                            local.get 7
                            i32.const 2
                            i32.add
                            local.set 7
                            local.get 6
                            i32.const 2
                            i32.add
                            local.set 6
                            local.get 10
                            i32.const 2
                            i32.add
                            local.set 10
                            local.get 9
                            i32.const 2
                            i32.add
                            local.tee 9
                            local.get 15
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          br 4 (;@7;)
                        end
                        i32.const 0
                        local.set 5
                        local.get 11
                        local.set 8
                      end
                      block  ;; label = @10
                        local.get 15
                        i32.const 3
                        i32.and
                        local.tee 6
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          local.set 4
                          br 1 (;@10;)
                        end
                        local.get 5
                        local.set 4
                        loop  ;; label = @11
                          local.get 8
                          local.get 10
                          i32.load8_u offset=1
                          local.get 3
                          i32.load8_u offset=1
                          i32.sub
                          i32.store8 offset=1
                          local.get 4
                          i32.const 1
                          i32.add
                          local.set 4
                          local.get 10
                          i32.const 1
                          i32.add
                          local.set 10
                          local.get 8
                          i32.const 1
                          i32.add
                          local.set 8
                          local.get 3
                          i32.const 1
                          i32.add
                          local.set 3
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 7
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 5
                      local.get 15
                      i32.sub
                      i32.const -4
                      i32.gt_u
                      br_if 2 (;@7;)
                      loop  ;; label = @10
                        local.get 8
                        local.get 10
                        i32.load8_u offset=1
                        local.get 3
                        i32.load8_u offset=1
                        i32.sub
                        i32.store8 offset=1
                        local.get 8
                        local.get 10
                        i32.load8_u offset=2
                        local.get 3
                        i32.load8_u offset=2
                        i32.sub
                        i32.store8 offset=2
                        local.get 8
                        local.get 10
                        i32.load8_u offset=3
                        local.get 3
                        i32.load8_u offset=3
                        i32.sub
                        i32.store8 offset=3
                        local.get 8
                        local.get 10
                        i32.load8_u offset=4
                        local.get 3
                        i32.load8_u offset=4
                        i32.sub
                        i32.store8 offset=4
                        local.get 10
                        i32.const 4
                        i32.add
                        local.set 10
                        local.get 8
                        i32.const 4
                        i32.add
                        local.set 8
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                        local.get 4
                        i32.const 4
                        i32.add
                        local.tee 4
                        local.get 15
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      br 2 (;@7;)
                    end
                    local.get 3
                    local.set 4
                    local.get 8
                    local.set 7
                  end
                  block  ;; label = @8
                    local.get 15
                    local.get 9
                    i32.sub
                    i32.const 3
                    i32.and
                    local.tee 5
                    i32.eqz
                    if  ;; label = @9
                      local.get 9
                      local.set 3
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.set 8
                    local.get 9
                    local.set 3
                    loop  ;; label = @9
                      local.get 4
                      local.get 7
                      i32.load8_u
                      local.get 10
                      i32.load8_u offset=1
                      i32.sub
                      i32.store8
                      local.get 4
                      i32.const 1
                      i32.add
                      local.set 4
                      local.get 7
                      i32.const 1
                      i32.add
                      local.set 7
                      local.get 3
                      i32.const 1
                      i32.add
                      local.set 3
                      local.get 10
                      i32.const 1
                      i32.add
                      local.set 10
                      local.get 8
                      i32.const 1
                      i32.add
                      local.tee 8
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 9
                  local.get 15
                  i32.sub
                  i32.const -4
                  i32.gt_u
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 4
                    local.get 7
                    i32.load8_u
                    local.get 10
                    i32.load8_u offset=1
                    i32.sub
                    i32.store8
                    local.get 4
                    local.get 7
                    i32.load8_u offset=1
                    local.get 10
                    i32.load8_u offset=2
                    i32.sub
                    i32.store8 offset=1
                    local.get 4
                    local.get 7
                    i32.load8_u offset=2
                    local.get 10
                    i32.load8_u offset=3
                    i32.sub
                    i32.store8 offset=2
                    local.get 4
                    local.get 7
                    i32.load8_u offset=3
                    local.get 10
                    i32.load8_u offset=4
                    i32.sub
                    i32.store8 offset=3
                    local.get 4
                    i32.const 4
                    i32.add
                    local.set 4
                    local.get 7
                    i32.const 4
                    i32.add
                    local.set 7
                    local.get 10
                    i32.const 4
                    i32.add
                    local.set 10
                    local.get 3
                    i32.const 4
                    i32.add
                    local.tee 3
                    local.get 15
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                local.get 11
                local.get 17
                i32.load offset=8
                i32.const 1
                i32.add
                i32.const 0
                call $fn_3479
                local.get 0
                i32.load offset=384
                local.tee 5
                if  ;; label = @7
                  local.get 0
                  i32.load offset=388
                  local.set 4
                  local.get 0
                  local.get 5
                  i32.store offset=388
                  local.get 0
                  local.get 4
                  i32.store offset=384
                end
                local.get 0
                call $fn_1229
                local.get 0
                local.get 0
                i32.load offset=480
                i32.const 1
                i32.add
                local.tee 5
                i32.store offset=480
                local.get 5
                local.get 0
                i32.load offset=476
                i32.const 1
                i32.sub
                i32.gt_u
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=376
                    local.get 0
                    i32.load offset=360
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 0
                    i32.const 0
                    i32.const 2
                    call $fn_3479
                    local.get 0
                    i32.const 0
                    i32.store offset=480
                    local.get 0
                    i32.load offset=472
                    local.tee 5
                    if  ;; label = @9
                      local.get 0
                      local.get 5
                      call_indirect (type 0)
                    end
                  end
                end
                local.get 0
                i32.load offset=592
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 0
                i32.load offset=376
                local.get 0
                i32.load8_u offset=429
                local.get 5
                call_indirect (type 4)
              end
              local.get 17
              i32.const 16
              i32.add
              global.set 0
              br 2 (;@3;)
            end
            local.get 0
            i32.const 26571
            call $fn_284
            unreachable
          end
          local.get 0
          i32.const 39039
          call $fn_284
          unreachable
        end
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 28
        i32.const 1
        i32.add
        local.tee 28
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 10413
  ;; Initial table slot: 4910
  (func $fn_10413 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=208
        i32.const 4
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=431
          i32.const 3
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=420
          local.get 0
          i32.load16_u offset=416
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          i32.const 58684
          call $fn_1377
        end
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=9
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=209
            i32.const 2
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.const 100
            i32.add
            call $fn_5583
          end
          local.get 1
          i32.load offset=88
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 1
            i32.load offset=96
            local.set 3
            loop  ;; label = @5
              block  ;; label = @6
                local.get 3
                local.get 6
                i32.const 28
                i32.mul
                local.tee 4
                i32.add
                local.tee 2
                i32.load
                local.tee 5
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  local.get 2
                  i32.load offset=4
                  local.get 2
                  i32.load offset=20
                  local.get 2
                  i32.load offset=24
                  local.get 2
                  i32.load offset=8
                  call $fn_5584
                  local.get 1
                  i32.load offset=96
                  local.tee 3
                  local.get 4
                  i32.add
                  local.tee 2
                  i32.load
                  i32.const -1
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    i32.const -3
                    i32.store
                    br 2 (;@6;)
                  end
                  local.get 2
                  i32.const -2
                  i32.store
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.load offset=4
                  local.get 2
                  i32.load offset=8
                  call $fn_5585
                  local.get 1
                  i32.load offset=96
                  local.tee 3
                  local.get 4
                  i32.add
                  i32.const -2
                  i32.store
                  br 1 (;@6;)
                end
                local.get 5
                i32.const -1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                i32.load offset=4
                local.get 2
                i32.load offset=8
                call $fn_5587
                local.get 1
                i32.load offset=96
                local.tee 3
                local.get 4
                i32.add
                i32.const -3
                i32.store
              end
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 1
              i32.load offset=88
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=10
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=209
            i32.const 64
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.load offset=168
            local.get 1
            i32.load offset=164
            call $fn_5588
          end
          local.get 1
          i32.load offset=208
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=204
          local.tee 2
          local.get 3
          i32.const 20
          i32.mul
          i32.add
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load8_u offset=16
              i32.const 8
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 2
              call $fn_3474
              local.tee 1
              i32.const 1
              i32.eq
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 1
                i32.const 3
                i32.eq
                br_if 0 (;@6;)
                local.get 2
                i32.load8_u offset=3
                i32.const 32
                i32.and
                br_if 0 (;@6;)
                local.get 1
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=712
                i32.const 3
                i32.ne
                br_if 1 (;@5;)
              end
              local.get 2
              i32.load offset=12
              local.tee 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 52994
                call $via_image_encode_to_bytes_321
                local.get 2
                i32.load offset=12
                local.set 1
              end
              local.get 0
              local.get 2
              local.get 2
              i32.load offset=8
              local.get 1
              call $fn_3480
            end
            local.get 2
            i32.const 20
            i32.add
            local.tee 2
            local.get 3
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 0
        i32.load offset=208
        i32.const 8
        i32.or
        i32.store offset=208
        global.get 0
        i32.const 16
        i32.sub
        local.tee 1
        global.set 0
        local.get 0
        if  ;; label = @3
          local.get 0
          i32.const 34
          i32.store offset=824
          local.get 1
          i64.const 4921947622597459968
          i64.store offset=4 align=4
          local.get 0
          local.get 1
          i32.const 4
          i32.add
          i32.const 8
          call $fn_378
          local.get 0
          i32.const 1229278788
          i32.store offset=380
          local.get 0
          call $fn_831
          local.get 0
          local.get 1
          i32.const 8
          i32.add
          i32.const 4
          call $fn_317
          local.get 0
          i32.const 130
          i32.store offset=824
          local.get 1
          local.get 0
          i32.load offset=408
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
          i32.store offset=12 align=1
          local.get 0
          local.get 1
          i32.const 12
          i32.add
          i32.const 4
          call $fn_378
        end
        local.get 0
        local.get 0
        i32.load offset=208
        i32.const 16
        i32.or
        i32.store offset=208
        local.get 1
        i32.const 16
        i32.add
        global.set 0
      end
      return
    end
    local.get 0
    i32.const 61084
    call $fn_284
    unreachable)
  ;; Function 10414
  ;; Initial table slot: 4906
  (func $fn_10414 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.eqz
        local.tee 4
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        local.tee 2
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          br_if 0 (;@3;)
          local.get 2
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=209
          i32.const 4
          i32.and
          br_if 0 (;@3;)
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          local.get 2
          i64.const 727905341920923785
          i64.store offset=8
          local.get 0
          i32.const 18
          i32.store offset=824
          local.get 0
          local.get 0
          i32.load8_u offset=437
          local.tee 3
          local.get 2
          i32.const 8
          i32.add
          i32.add
          i32.const 8
          local.get 3
          i32.sub
          call $fn_378
          local.get 0
          i32.load8_u offset=437
          i32.const 2
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=208
            i32.const 4096
            i32.or
            i32.store offset=208
          end
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=209
            i32.const 16
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=736
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.const 50385
            call $via_image_encode_to_bytes_321
            local.get 0
            i32.const 0
            i32.store offset=736
          end
          local.get 1
          i32.load
          local.set 4
          local.get 1
          i32.load offset=4
          local.set 8
          local.get 1
          i32.load8_u offset=24
          local.set 3
          local.get 1
          i32.load8_u offset=25
          local.set 7
          local.get 1
          i32.load8_u offset=26
          local.get 1
          i32.load8_u offset=27
          local.set 6
          local.get 1
          i32.load8_u offset=28
          local.set 10
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 7
                          br_table 0 (;@11;) 5 (;@6;) 1 (;@10;) 2 (;@9;) 3 (;@8;) 5 (;@6;) 4 (;@7;) 5 (;@6;)
                        end
                        local.get 3
                        i32.const 16
                        i32.le_u
                        i32.const 0
                        i32.const 1
                        local.get 3
                        i32.shl
                        i32.const 65814
                        i32.and
                        select
                        br_if 5 (;@5;)
                        local.get 0
                        i32.const 62151
                        call $fn_284
                        unreachable
                      end
                      i32.const 3
                      local.set 9
                      block  ;; label = @10
                        local.get 3
                        i32.const 8
                        i32.sub
                        br_table 6 (;@4;) 0 (;@10;) 0 (;@10;) 0 (;@10;) 0 (;@10;) 0 (;@10;) 0 (;@10;) 0 (;@10;) 6 (;@4;) 0 (;@10;)
                      end
                      local.get 0
                      i32.const 62303
                      call $fn_284
                      unreachable
                    end
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.tee 9
                    i32.const 7
                    i32.le_u
                    i32.const 139
                    local.get 9
                    i32.shr_u
                    i32.const 1
                    i32.and
                    i32.and
                    br_if 3 (;@5;)
                    local.get 0
                    i32.const 62222
                    call $fn_284
                    unreachable
                  end
                  i32.const 2
                  local.set 9
                  block  ;; label = @8
                    local.get 3
                    i32.const 8
                    i32.sub
                    br_table 4 (;@4;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 4 (;@4;) 0 (;@8;)
                  end
                  local.get 0
                  i32.const 62259
                  call $fn_284
                  unreachable
                end
                i32.const 4
                local.set 9
                block  ;; label = @7
                  local.get 3
                  i32.const 8
                  i32.sub
                  br_table 3 (;@4;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 0 (;@7;) 3 (;@4;) 0 (;@7;)
                end
                local.get 0
                i32.const 62335
                call $fn_284
                unreachable
              end
              local.get 0
              i32.const 66175
              call $fn_284
              unreachable
            end
            i32.const 1
            local.set 9
          end
          local.get 0
          local.get 9
          i32.store8 offset=435
          if  ;; label = @4
            local.get 0
            i32.const 66240
            call $via_image_encode_to_bytes_321
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=736
                  i32.const 4
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=209
                  i32.const 16
                  i32.and
                  br_if 0 (;@7;)
                  local.get 6
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 7
                  i32.const -5
                  i32.and
                  i32.const 2
                  i32.ne
                  local.get 6
                  i32.const 64
                  i32.ne
                  i32.or
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 6
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              i32.const 66210
              call $via_image_encode_to_bytes_321
            end
            i32.const 0
            local.set 6
          end
          local.get 10
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 66275
            call $via_image_encode_to_bytes_321
            i32.const 1
            local.set 10
          end
          local.get 0
          local.get 7
          i32.store8 offset=431
          local.get 0
          local.get 3
          i32.store8 offset=432
          local.get 0
          i32.const 0
          i32.store8 offset=768
          local.get 0
          local.get 6
          i32.store8 offset=740
          local.get 0
          local.get 10
          i32.store8 offset=428
          local.get 0
          local.get 8
          i32.store offset=356
          local.get 0
          local.get 4
          i32.store offset=352
          local.get 0
          local.get 0
          i32.load8_u offset=435
          local.tee 9
          local.get 3
          i32.mul
          local.tee 11
          i32.store8 offset=434
          local.get 0
          local.get 9
          i32.store8 offset=436
          local.get 0
          local.get 3
          i32.store8 offset=433
          local.get 0
          local.get 4
          i32.store offset=364
          local.get 0
          block (result i32)  ;; label = @4
            local.get 11
            i32.const 255
            i32.and
            local.tee 9
            i32.const 8
            i32.ge_u
            if  ;; label = @5
              local.get 9
              i32.const 3
              i32.shr_u
              local.get 4
              i32.mul
              br 1 (;@4;)
            end
            local.get 4
            local.get 9
            i32.mul
            i32.const 7
            i32.add
            i32.const 3
            i32.shr_u
          end
          i32.store offset=368
          local.get 2
          local.get 10
          i32.store8 offset=15
          local.get 2
          local.get 6
          i32.store8 offset=14
          local.get 2
          i32.const 0
          i32.store8 offset=13
          local.get 2
          local.get 7
          i32.store8 offset=12
          local.get 2
          local.get 3
          i32.store8 offset=11
          local.get 2
          local.get 4
          i32.store8 offset=6
          local.get 2
          local.get 4
          i32.const 8
          i32.shr_u
          i32.store8 offset=5
          local.get 2
          local.get 4
          i32.const 16
          i32.shr_u
          i32.store8 offset=4
          local.get 2
          local.get 4
          i32.const 24
          i32.shr_u
          i32.store8 offset=3
          local.get 2
          local.get 8
          i32.store8 offset=10
          local.get 2
          local.get 8
          i32.const 8
          i32.shr_u
          i32.store8 offset=9
          local.get 2
          local.get 8
          i32.const 16
          i32.shr_u
          i32.store8 offset=8
          local.get 2
          local.get 8
          i32.const 24
          i32.shr_u
          i32.store8 offset=7
          local.get 0
          i32.const 1229472850
          local.get 2
          i32.const 3
          i32.add
          i32.const 13
          call $fn_668
          local.get 0
          i32.load8_u offset=430
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load8_u offset=431
            i32.const 3
            i32.ne
            if (result i32)  ;; label = @5
              i32.const 8
              i32.const -8
              local.get 0
              i32.load8_u offset=432
              i32.const 8
              i32.lt_u
              select
            else
              i32.const 8
            end
            i32.store8 offset=430
          end
          local.get 0
          i32.const 1
          i32.store offset=208
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          block  ;; label = @4
            local.get 1
            i32.load offset=208
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=204
            local.tee 2
            local.get 3
            i32.const 20
            i32.mul
            i32.add
            local.set 6
            loop  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load8_u offset=16
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 2
                call $fn_3474
                local.tee 3
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 3
                  i32.const 3
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load8_u offset=3
                  i32.const 32
                  i32.and
                  br_if 0 (;@7;)
                  local.get 3
                  br_if 1 (;@6;)
                  local.get 0
                  i32.load offset=712
                  i32.const 3
                  i32.ne
                  br_if 1 (;@6;)
                end
                local.get 2
                i32.load offset=12
                local.tee 4
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.const 52994
                  call $via_image_encode_to_bytes_321
                  local.get 2
                  i32.load offset=12
                  local.set 4
                end
                local.get 0
                local.get 2
                local.get 2
                i32.load offset=8
                local.get 4
                call $fn_3480
              end
              local.get 2
              i32.const 20
              i32.add
              local.tee 2
              local.get 6
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 1
          i32.load offset=8
          local.tee 2
          i32.const 2
          i32.and
          if  ;; label = @4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 2
            global.set 0
            block  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 7
                i32.const 2
                i32.and
                if  ;; label = @7
                  i32.const 8
                  local.set 4
                  local.get 7
                  i32.const 3
                  i32.ne
                  if  ;; label = @8
                    local.get 0
                    i32.load8_u offset=433
                    local.set 4
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.load8_u offset=108
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      local.get 4
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load8_u offset=109
                      local.tee 6
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 6
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load8_u offset=110
                      local.tee 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 8
                      i32.ge_u
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    i32.const 66146
                    call $via_image_encode_to_bytes_321
                    br 3 (;@5;)
                  end
                  local.get 2
                  local.get 8
                  i32.store8 offset=14
                  local.get 2
                  local.get 6
                  i32.store8 offset=13
                  local.get 2
                  local.get 3
                  i32.store8 offset=12
                  i32.const 3
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  local.get 1
                  i32.load8_u offset=111
                  local.tee 3
                  if  ;; label = @8
                    local.get 3
                    local.get 0
                    i32.load8_u offset=433
                    i32.le_u
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  i32.const 66146
                  call $via_image_encode_to_bytes_321
                  br 2 (;@5;)
                end
                local.get 2
                local.get 3
                i32.store8 offset=12
                i32.const 1
              end
              local.set 3
              local.get 0
              i32.const 1933723988
              local.get 2
              i32.const 12
              i32.add
              local.get 7
              i32.const 4
              i32.and
              if (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load8_u offset=112
                  local.tee 4
                  if  ;; label = @8
                    local.get 4
                    local.get 0
                    i32.load8_u offset=433
                    i32.le_u
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  i32.const 66146
                  call $via_image_encode_to_bytes_321
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 12
                i32.add
                local.get 3
                i32.add
                local.get 4
                i32.store8
                local.get 3
                i32.const 1
                i32.add
              else
                local.get 3
              end
              call $fn_668
            end
            local.get 2
            i32.const 16
            i32.add
            global.set 0
            local.get 1
            i32.load offset=8
            local.set 2
          end
          local.get 2
          i32.const 262144
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load offset=56
            local.set 3
            local.get 1
            i32.load offset=60
            local.set 4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 2
            global.set 0
            local.get 2
            local.get 4
            i32.store8 offset=15
            local.get 2
            local.get 4
            i32.const 8
            i32.shr_u
            i32.store8 offset=14
            local.get 2
            local.get 4
            i32.const 16
            i32.shr_u
            i32.store8 offset=13
            local.get 2
            local.get 4
            i32.const 24
            i32.shr_u
            i32.store8 offset=12
            local.get 2
            local.get 3
            i32.store8 offset=11
            local.get 2
            local.get 3
            i32.const 8
            i32.shr_u
            i32.store8 offset=10
            local.get 2
            local.get 3
            i32.const 16
            i32.shr_u
            i32.store8 offset=9
            local.get 2
            local.get 3
            i32.const 24
            i32.shr_u
            i32.store8 offset=8
            local.get 0
            i32.const 1665944649
            local.get 2
            i32.const 8
            i32.add
            i32.const 8
            call $fn_668
            local.get 2
            i32.const 16
            i32.add
            global.set 0
            local.get 1
            i32.load offset=8
            local.set 2
          end
          local.get 2
          i32.const 524288
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load16_u offset=64
            local.set 6
            local.get 1
            i32.load16_u offset=66
            local.set 7
            local.get 1
            i32.load16_u offset=68
            local.set 8
            local.get 1
            i32.load16_u offset=70
            local.set 10
            local.get 1
            i32.load16_u offset=72
            local.set 9
            local.get 1
            i32.load16_u offset=74
            local.set 11
            local.get 1
            i32.load16_u offset=76
            local.set 12
            local.get 1
            i32.load16_u offset=78
            local.set 13
            local.get 1
            i32.load offset=80
            local.set 3
            local.get 1
            i32.load offset=84
            local.set 4
            global.get 0
            i32.const 32
            i32.sub
            local.tee 2
            global.set 0
            local.get 2
            local.get 4
            i32.store8 offset=23
            local.get 2
            local.get 4
            i32.const 8
            i32.shr_u
            i32.store8 offset=22
            local.get 2
            local.get 4
            i32.const 16
            i32.shr_u
            i32.store8 offset=21
            local.get 2
            local.get 4
            i32.const 24
            i32.shr_u
            i32.store8 offset=20
            local.get 2
            local.get 3
            i32.store8 offset=19
            local.get 2
            local.get 3
            i32.const 8
            i32.shr_u
            i32.store8 offset=18
            local.get 2
            local.get 3
            i32.const 16
            i32.shr_u
            i32.store8 offset=17
            local.get 2
            local.get 3
            i32.const 24
            i32.shr_u
            i32.store8 offset=16
            local.get 2
            local.get 13
            i32.store8 offset=15
            local.get 2
            local.get 13
            i32.const 8
            i32.shr_u
            i32.store8 offset=14
            local.get 2
            local.get 12
            i32.store8 offset=13
            local.get 2
            local.get 12
            i32.const 8
            i32.shr_u
            i32.store8 offset=12
            local.get 2
            local.get 11
            i32.store8 offset=11
            local.get 2
            local.get 11
            i32.const 8
            i32.shr_u
            i32.store8 offset=10
            local.get 2
            local.get 9
            i32.store8 offset=9
            local.get 2
            local.get 9
            i32.const 8
            i32.shr_u
            i32.store8 offset=8
            local.get 2
            local.get 10
            i32.store8 offset=7
            local.get 2
            local.get 10
            i32.const 8
            i32.shr_u
            i32.store8 offset=6
            local.get 2
            local.get 8
            i32.store8 offset=5
            local.get 2
            local.get 8
            i32.const 8
            i32.shr_u
            i32.store8 offset=4
            local.get 2
            local.get 7
            i32.store8 offset=3
            local.get 2
            local.get 7
            i32.const 8
            i32.shr_u
            i32.store8 offset=2
            local.get 2
            local.get 6
            i32.store8 offset=1
            local.get 2
            local.get 6
            i32.const 8
            i32.shr_u
            i32.store8
            local.get 0
            i32.const 1833190230
            local.get 2
            i32.const 24
            call $fn_668
            local.get 2
            i32.const 32
            i32.add
            global.set 0
            local.get 1
            i32.load offset=8
            local.set 2
          end
          local.get 2
          i32.const 131072
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load8_u offset=40
            local.set 3
            local.get 1
            i32.load8_u offset=41
            local.set 4
            local.get 1
            i32.load8_u offset=42
            local.set 6
            local.get 1
            i32.load8_u offset=43
            local.set 7
            global.get 0
            i32.const 16
            i32.sub
            local.tee 2
            global.set 0
            local.get 0
            if  ;; label = @5
              local.get 0
              i32.const 34
              i32.store offset=824
              local.get 2
              i64.const 5783547036091547648
              i64.store offset=8 align=1
              local.get 0
              local.get 2
              i32.const 8
              i32.add
              local.tee 8
              i32.const 8
              call $fn_378
              local.get 0
              i32.const 1665745744
              i32.store offset=380
              local.get 0
              call $fn_831
              local.get 0
              local.get 2
              i32.const 12
              i32.add
              i32.const 4
              call $fn_317
              local.get 0
              i32.const 66
              i32.store offset=824
              local.get 2
              local.get 7
              i32.store8 offset=7
              local.get 2
              local.get 6
              i32.store8 offset=6
              local.get 2
              local.get 4
              i32.store8 offset=5
              local.get 2
              local.get 3
              i32.store8 offset=4
              local.get 0
              local.get 2
              i32.const 4
              i32.add
              local.tee 3
              i32.const 4
              call $fn_378
              local.get 0
              local.get 3
              i32.const 4
              call $fn_317
              local.get 0
              i32.const 130
              i32.store offset=824
              local.get 2
              local.get 0
              i32.load offset=408
              local.tee 3
              i32.const 24
              i32.shl
              local.get 3
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 3
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 3
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=8 align=1
              local.get 0
              local.get 8
              i32.const 4
              call $fn_378
            end
            local.get 2
            i32.const 16
            i32.add
            global.set 0
            local.get 1
            i32.load offset=8
            local.set 2
          end
          local.get 2
          i32.const 4096
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load offset=44
            local.set 7
            local.get 1
            i32.load offset=48
            local.set 2
            local.get 1
            i32.load offset=52
            local.set 4
            global.get 0
            i32.const 1136
            i32.sub
            local.tee 3
            global.set 0
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          if  ;; label = @12
                            local.get 4
                            i32.const 131
                            i32.le_u
                            br_if 1 (;@11;)
                            local.get 2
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
                            local.get 4
                            i32.ne
                            br_if 2 (;@10;)
                            local.get 4
                            i32.const 3
                            i32.and
                            if  ;; label = @13
                              local.get 2
                              i32.load8_u offset=8
                              i32.const 4
                              i32.ge_u
                              br_if 4 (;@9;)
                            end
                            local.get 0
                            local.get 7
                            local.get 3
                            i32.const 1040
                            i32.add
                            local.tee 7
                            call $fn_1780
                            local.tee 6
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 3
                            local.get 6
                            i32.add
                            i32.const 1041
                            i32.add
                            i32.const 0
                            i32.store8
                            local.get 3
                            i32.const 0
                            i32.store offset=12
                            local.get 3
                            local.get 4
                            i32.store offset=8
                            local.get 3
                            local.get 2
                            i32.store offset=4
                            local.get 0
                            i32.const 1766015824
                            local.get 3
                            i32.const 4
                            i32.add
                            local.get 6
                            i32.const 2
                            i32.add
                            local.tee 2
                            call $fn_3477
                            br_if 5 (;@7;)
                            local.get 3
                            i32.load offset=12
                            local.set 6
                            block  ;; label = @13
                              local.get 0
                              if  ;; label = @14
                                local.get 0
                                i32.const 34
                                i32.store offset=824
                                local.get 3
                                i32.const 1346585449
                                i32.store offset=1132 align=1
                                local.get 3
                                local.get 2
                                local.get 6
                                i32.add
                                local.tee 4
                                i32.store8 offset=1131
                                local.get 3
                                local.get 4
                                i32.const 8
                                i32.shr_u
                                i32.store8 offset=1130
                                local.get 3
                                local.get 4
                                i32.const 16
                                i32.shr_u
                                i32.store8 offset=1129
                                local.get 3
                                local.get 4
                                i32.const 24
                                i32.shr_u
                                i32.store8 offset=1128
                                local.get 0
                                local.get 3
                                i32.const 1128
                                i32.add
                                i32.const 8
                                call $fn_378
                                local.get 0
                                i32.const 1766015824
                                i32.store offset=380
                                local.get 0
                                call $fn_831
                                local.get 0
                                local.get 3
                                i32.const 1132
                                i32.add
                                i32.const 4
                                call $fn_317
                                local.get 0
                                i32.const 66
                                i32.store offset=824
                                local.get 2
                                if  ;; label = @15
                                  local.get 0
                                  local.get 7
                                  local.get 2
                                  call $fn_378
                                  local.get 0
                                  local.get 7
                                  local.get 2
                                  call $fn_317
                                end
                                local.get 0
                                i32.const 280
                                i32.add
                                local.set 4
                                local.get 3
                                i32.const 16
                                i32.add
                                local.set 6
                                i32.const 1024
                                local.set 7
                                local.get 3
                                i32.load offset=12
                                local.set 2
                                loop  ;; label = @15
                                  local.get 4
                                  i32.load
                                  local.set 4
                                  local.get 7
                                  local.get 2
                                  local.get 2
                                  local.get 7
                                  i32.gt_u
                                  select
                                  local.tee 7
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 6
                                    local.get 7
                                    call $fn_378
                                    local.get 0
                                    local.get 6
                                    local.get 7
                                    call $fn_317
                                  end
                                  local.get 2
                                  local.get 7
                                  i32.sub
                                  local.tee 2
                                  i32.eqz
                                  local.set 7
                                  local.get 2
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  local.get 4
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  local.get 4
                                  i32.const 4
                                  i32.add
                                  local.set 6
                                  local.get 0
                                  i32.load offset=284
                                  local.set 7
                                  br 0 (;@15;)
                                end
                                unreachable
                              end
                              local.get 6
                              i32.const 1025
                              i32.lt_u
                              local.tee 7
                              br_if 0 (;@13;)
                              i32.const 280
                              i32.load
                              local.tee 4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 6
                              i32.const 1024
                              i32.sub
                              local.set 2
                              i32.const 284
                              i32.load
                              local.set 6
                              loop  ;; label = @14
                                local.get 2
                                local.get 6
                                i32.le_u
                                local.tee 7
                                br_if 1 (;@13;)
                                local.get 2
                                local.get 6
                                i32.sub
                                local.tee 8
                                i32.const 0
                                local.get 2
                                local.get 8
                                i32.ge_u
                                select
                                local.set 2
                                local.get 4
                                i32.load
                                local.tee 4
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 7
                            i32.eqz
                            br_if 6 (;@6;)
                            local.get 0
                            if  ;; label = @13
                              local.get 0
                              i32.const 130
                              i32.store offset=824
                              local.get 3
                              local.get 0
                              i32.load offset=408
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
                              i32.store offset=1128 align=1
                              local.get 0
                              local.get 3
                              i32.const 1128
                              i32.add
                              i32.const 4
                              call $fn_378
                            end
                            local.get 3
                            i32.const 1136
                            i32.add
                            global.set 0
                            br 7 (;@5;)
                          end
                          local.get 0
                          i32.const 53116
                          call $fn_284
                          unreachable
                        end
                        local.get 0
                        i32.const 29227
                        call $fn_284
                        unreachable
                      end
                      local.get 0
                      i32.const 74990
                      call $fn_284
                      unreachable
                    end
                    local.get 0
                    i32.const 110361
                    call $fn_284
                    unreachable
                  end
                  local.get 0
                  i32.const 63694
                  call $fn_284
                  unreachable
                end
                local.get 0
                local.get 0
                i32.load offset=248
                call $fn_284
                unreachable
              end
              local.get 0
              i32.const 69715
              call $fn_284
              unreachable
            end
            local.get 1
            i32.load offset=8
            local.set 2
          end
          local.get 2
          i32.const 2048
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load offset=272
            local.set 3
            global.get 0
            i32.const 16
            i32.sub
            local.tee 2
            global.set 0
            local.get 3
            i32.const 4
            i32.ge_s
            if  ;; label = @5
              local.get 0
              i32.const 66013
              call $via_image_encode_to_bytes_321
            end
            local.get 2
            local.get 3
            i32.store8 offset=15
            local.get 0
            i32.const 1934772034
            local.get 2
            i32.const 15
            i32.add
            i32.const 1
            call $fn_668
            local.get 2
            i32.const 16
            i32.add
            global.set 0
            local.get 1
            i32.load offset=8
            local.set 2
          end
          local.get 2
          i32.const 1
          i32.and
          if (result i32)  ;; label = @4
            local.get 1
            i32.load offset=268
            local.set 2
            global.get 0
            i32.const 16
            i32.sub
            local.tee 3
            global.set 0
            local.get 3
            local.get 2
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
            i32.store offset=12 align=1
            local.get 0
            i32.const 1732332865
            local.get 3
            i32.const 12
            i32.add
            i32.const 4
            call $fn_668
            local.get 3
            i32.const 16
            i32.add
            global.set 0
            local.get 1
            i32.load offset=8
          else
            local.get 2
          end
          i32.const 4
          i32.and
          if  ;; label = @4
            global.get 0
            i32.const 32
            i32.sub
            local.tee 2
            global.set 0
            local.get 2
            local.get 1
            i32.load offset=260
            call $fn_928
            local.get 2
            i32.const 4
            i32.or
            local.get 1
            i32.load offset=264
            call $fn_928
            local.get 2
            i32.const 8
            i32.or
            local.get 1
            i32.load offset=236
            call $fn_928
            local.get 2
            i32.const 12
            i32.or
            local.get 1
            i32.load offset=240
            call $fn_928
            local.get 2
            i32.const 16
            i32.add
            local.get 1
            i32.load offset=244
            call $fn_928
            local.get 2
            i32.const 20
            i32.add
            local.get 1
            i32.load offset=248
            call $fn_928
            local.get 2
            i32.const 24
            i32.add
            local.get 1
            i32.load offset=252
            call $fn_928
            local.get 2
            i32.const 28
            i32.add
            local.get 1
            i32.load offset=256
            call $fn_928
            local.get 0
            i32.const 1665684045
            local.get 2
            i32.const 32
            call $fn_668
            local.get 2
            i32.const 32
            i32.add
            global.set 0
          end
          local.get 0
          local.get 0
          i32.load offset=208
          i32.const 1024
          i32.or
          i32.store offset=208
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 2
          i32.const 8
          i32.and
          if  ;; label = @4
            local.get 1
            i32.load offset=16
            local.set 3
            local.get 1
            i32.load16_u offset=20
            local.set 4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 2
            global.set 0
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=431
                local.tee 6
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 0
                  i32.load offset=736
                  i32.const 1
                  i32.and
                  local.get 4
                  i32.or
                  if  ;; label = @8
                    local.get 4
                    i32.const 1
                    local.get 0
                    i32.load8_u offset=432
                    i32.shl
                    i32.le_u
                    br_if 2 (;@6;)
                  end
                  local.get 0
                  i32.const 58767
                  call $fn_284
                  unreachable
                end
                block  ;; label = @7
                  local.get 4
                  i32.const 256
                  i32.le_u
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=736
                    i32.const 1
                    i32.and
                    local.get 4
                    i32.or
                    br_if 1 (;@7;)
                  end
                  local.get 0
                  i32.const 58767
                  call $via_image_encode_to_bytes_321
                  br 2 (;@5;)
                end
                local.get 6
                i32.const 2
                i32.and
                br_if 0 (;@6;)
                local.get 0
                i32.const 77056
                call $via_image_encode_to_bytes_321
                br 1 (;@5;)
              end
              local.get 0
              local.get 4
              i32.store16 offset=416
              local.get 0
              i32.const 34
              i32.store offset=824
              local.get 2
              i32.const 1163152464
              i32.store offset=8 align=1
              local.get 2
              local.get 4
              i32.const 3
              i32.mul
              local.tee 6
              i32.store8 offset=7
              local.get 2
              local.get 6
              i32.const 8
              i32.shr_u
              i32.store8 offset=6
              local.get 2
              local.get 6
              i32.const 16
              i32.shr_u
              i32.store8 offset=5
              local.get 2
              local.get 6
              i32.const 24
              i32.shr_u
              i32.store8 offset=4
              local.get 0
              local.get 2
              i32.const 4
              i32.add
              i32.const 8
              call $fn_378
              local.get 0
              i32.const 1347179589
              i32.store offset=380
              local.get 0
              call $fn_831
              local.get 0
              local.get 2
              i32.const 8
              i32.add
              i32.const 4
              call $fn_317
              local.get 0
              i32.const 66
              i32.store offset=824
              local.get 4
              if  ;; label = @6
                i32.const 0
                local.set 6
                loop  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.load8_u
                  i32.store8 offset=1
                  local.get 2
                  local.get 3
                  i32.load8_u offset=1
                  i32.store8 offset=2
                  local.get 2
                  local.get 3
                  i32.load8_u offset=2
                  i32.store8 offset=3
                  local.get 0
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 7
                  i32.const 3
                  call $fn_378
                  local.get 0
                  local.get 7
                  i32.const 3
                  call $fn_317
                  local.get 3
                  i32.const 3
                  i32.add
                  local.set 3
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.const 130
              i32.store offset=824
              local.get 2
              local.get 0
              i32.load offset=408
              local.tee 3
              i32.const 24
              i32.shl
              local.get 3
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 3
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 3
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=12 align=1
              local.get 0
              local.get 2
              i32.const 12
              i32.add
              i32.const 4
              call $fn_378
              local.get 0
              local.get 0
              i32.load offset=208
              i32.const 2
              i32.or
              i32.store offset=208
            end
            local.get 2
            i32.const 16
            i32.add
            global.set 0
            local.get 1
            i32.load offset=8
            local.set 2
            br 1 (;@3;)
          end
          local.get 1
          i32.load8_u offset=25
          i32.const 3
          i32.eq
          br_if 2 (;@1;)
        end
        local.get 2
        i32.const 16
        i32.and
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=218
            i32.const 8
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=25
            i32.const 3
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load16_u offset=22
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            i32.const 256
            local.get 3
            local.get 3
            i32.const 256
            i32.ge_u
            select
            local.tee 6
            i32.const 3
            i32.and
            local.set 4
            i32.const 0
            local.set 2
            local.get 3
            i32.const 4
            i32.ge_u
            if  ;; label = @5
              local.get 6
              i32.const 508
              i32.and
              local.set 6
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 1
                i32.load offset=116
                local.get 2
                i32.add
                local.tee 7
                local.get 7
                i32.load8_u
                i32.const -1
                i32.xor
                i32.store8
                local.get 1
                i32.load offset=116
                local.get 2
                i32.add
                local.tee 7
                local.get 7
                i32.load8_u offset=1
                i32.const -1
                i32.xor
                i32.store8 offset=1
                local.get 1
                i32.load offset=116
                local.get 2
                i32.add
                local.tee 7
                local.get 7
                i32.load8_u offset=2
                i32.const -1
                i32.xor
                i32.store8 offset=2
                local.get 1
                i32.load offset=116
                local.get 2
                i32.add
                local.tee 7
                local.get 7
                i32.load8_u offset=3
                i32.const -1
                i32.xor
                i32.store8 offset=3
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
                br_if 0 (;@6;)
              end
            end
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 1
              i32.load offset=116
              local.get 2
              i32.add
              local.tee 3
              local.get 3
              i32.load8_u
              i32.const -1
              i32.xor
              i32.store8
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 4
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 1
          i32.load offset=116
          local.set 3
          local.get 1
          i32.load16_u offset=22
          local.set 5
          local.get 1
          i32.load8_u offset=25
          local.set 4
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    br_table 1 (;@7;) 3 (;@5;) 2 (;@6;) 0 (;@8;) 3 (;@5;)
                  end
                  block  ;; label = @8
                    local.get 5
                    if  ;; label = @9
                      local.get 5
                      local.get 0
                      i32.load16_u offset=416
                      i32.le_u
                      br_if 1 (;@8;)
                    end
                    local.get 0
                    i32.const 66053
                    call $fn_1546
                    br 4 (;@4;)
                  end
                  local.get 0
                  i32.const 1951551059
                  local.get 3
                  local.get 5
                  call $fn_668
                  br 3 (;@4;)
                end
                local.get 1
                i32.load16_u offset=128
                local.tee 5
                i32.const 1
                local.get 0
                i32.load8_u offset=432
                i32.shl
                i32.ge_s
                if  ;; label = @7
                  local.get 0
                  i32.const 54280
                  call $fn_1546
                  br 3 (;@4;)
                end
                local.get 2
                local.get 5
                i32.const 8
                i32.shl
                local.get 5
                i32.const 8
                i32.shr_u
                i32.or
                i32.store16 offset=10 align=1
                local.get 0
                i32.const 1951551059
                local.get 2
                i32.const 10
                i32.add
                i32.const 2
                call $fn_668
                br 2 (;@4;)
              end
              local.get 2
              local.get 1
              i32.load16_u offset=122
              local.tee 5
              i32.const 8
              i32.shl
              local.get 5
              i32.const 8
              i32.shr_u
              local.tee 5
              i32.or
              i32.store16 offset=10 align=1
              local.get 2
              local.get 1
              i32.load16_u offset=124
              local.tee 3
              i32.const 8
              i32.shl
              local.get 3
              i32.const 8
              i32.shr_u
              local.tee 3
              i32.or
              i32.store16 offset=12 align=1
              local.get 2
              local.get 1
              i32.load16_u offset=126
              local.tee 4
              i32.const 8
              i32.shl
              local.get 4
              i32.const 8
              i32.shr_u
              local.tee 4
              i32.or
              i32.store16 offset=14 align=1
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=432
                i32.const 8
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                local.get 5
                i32.or
                local.get 4
                i32.or
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.const 105165
                call $fn_1546
                br 2 (;@4;)
              end
              local.get 0
              i32.const 1951551059
              local.get 2
              i32.const 10
              i32.add
              i32.const 6
              call $fn_668
              br 1 (;@4;)
            end
            local.get 0
            i32.const 52034
            call $fn_1546
          end
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          local.get 1
          i32.load offset=8
          local.set 2
        end
        local.get 2
        i32.const 32
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=25
          local.set 5
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.const 3
              i32.eq
              if  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load16_u offset=416
                  local.tee 5
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=736
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load8_u offset=130
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 5
                local.get 1
                i32.load8_u offset=130
                local.tee 3
                i32.gt_u
                br_if 1 (;@5;)
                local.get 0
                i32.const 26033
                call $via_image_encode_to_bytes_321
                br 2 (;@4;)
              end
              local.get 5
              i32.const 2
              i32.and
              if  ;; label = @6
                local.get 2
                local.get 1
                i32.load16_u offset=132
                local.tee 5
                i32.const 8
                i32.shl
                local.get 5
                i32.const 8
                i32.shr_u
                local.tee 5
                i32.or
                i32.store16 offset=10 align=1
                local.get 2
                local.get 1
                i32.load16_u offset=134
                local.tee 3
                i32.const 8
                i32.shl
                local.get 3
                i32.const 8
                i32.shr_u
                local.tee 3
                i32.or
                i32.store16 offset=12 align=1
                local.get 2
                local.get 1
                i32.load16_u offset=136
                local.tee 4
                i32.const 8
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                local.tee 4
                i32.or
                i32.store16 offset=14 align=1
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=432
                  i32.const 8
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 5
                  i32.or
                  local.get 4
                  i32.or
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.const 105229
                  call $via_image_encode_to_bytes_321
                  br 3 (;@4;)
                end
                local.get 0
                i32.const 1649100612
                local.get 2
                i32.const 10
                i32.add
                i32.const 6
                call $fn_668
                br 2 (;@4;)
              end
              local.get 1
              i32.load16_u offset=138
              local.tee 5
              i32.const 1
              local.get 0
              i32.load8_u offset=432
              i32.shl
              i32.ge_s
              if  ;; label = @6
                local.get 0
                i32.const 54344
                call $via_image_encode_to_bytes_321
                br 2 (;@4;)
              end
              local.get 2
              local.get 5
              i32.const 8
              i32.shl
              local.get 5
              i32.const 8
              i32.shr_u
              i32.or
              i32.store16 offset=10 align=1
              local.get 0
              i32.const 1649100612
              local.get 2
              i32.const 10
              i32.add
              i32.const 2
              call $fn_668
              br 1 (;@4;)
            end
            local.get 2
            local.get 3
            i32.store8 offset=10
            local.get 0
            i32.const 1649100612
            local.get 2
            i32.const 10
            i32.add
            i32.const 1
            call $fn_668
          end
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          local.get 1
          i32.load offset=8
          local.set 2
        end
        local.get 2
        i32.const 65536
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.load offset=168
          local.get 1
          i32.load offset=164
          call $fn_5588
          local.get 0
          local.get 0
          i32.load offset=208
          i32.const 16384
          i32.or
          i32.store offset=208
          local.get 1
          i32.load offset=8
          local.set 2
        end
        local.get 2
        i32.const 64
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=172
          local.set 4
          local.get 1
          i32.load16_u offset=20
          local.set 3
          i32.const 0
          local.set 5
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          block  ;; label = @4
            local.get 0
            i32.load16_u offset=416
            local.get 3
            i32.lt_s
            if  ;; label = @5
              local.get 0
              i32.const 66100
              call $via_image_encode_to_bytes_321
              br 1 (;@4;)
            end
            local.get 0
            i32.const 34
            i32.store offset=824
            local.get 2
            i32.const 1414744424
            i32.store offset=8 align=1
            local.get 2
            local.get 3
            i32.const 1
            i32.shl
            i32.store8 offset=7
            local.get 2
            local.get 3
            i32.const 7
            i32.shr_u
            i32.store8 offset=6
            local.get 2
            local.get 3
            i32.const 15
            i32.shr_u
            i32.store8 offset=5
            local.get 2
            i32.const 0
            i32.store8 offset=4
            local.get 0
            local.get 2
            i32.const 4
            i32.add
            i32.const 8
            call $fn_378
            local.get 0
            i32.const 1749635924
            i32.store offset=380
            local.get 0
            call $fn_831
            local.get 0
            local.get 2
            i32.const 8
            i32.add
            i32.const 4
            call $fn_317
            local.get 0
            i32.const 66
            i32.store offset=824
            local.get 3
            if  ;; label = @5
              loop  ;; label = @6
                local.get 2
                local.get 4
                local.get 5
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 6
                i32.const 8
                i32.shl
                local.get 6
                i32.const 8
                i32.shr_u
                i32.or
                i32.store16 offset=1 align=1
                local.get 0
                local.get 2
                i32.const 1
                i32.add
                local.tee 6
                i32.const 2
                call $fn_378
                local.get 0
                local.get 6
                i32.const 2
                call $fn_317
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.const 130
            i32.store offset=824
            local.get 2
            local.get 0
            i32.load offset=408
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
            i32.store offset=12 align=1
            local.get 0
            local.get 2
            i32.const 12
            i32.add
            i32.const 4
            call $fn_378
          end
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          local.get 1
          i32.load offset=8
          local.set 2
        end
        local.get 2
        i32.const 256
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=140
          local.set 3
          local.get 1
          i32.load offset=144
          local.set 4
          local.get 1
          i32.load8_u offset=148
          local.set 5
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          local.get 5
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 52936
            call $via_image_encode_to_bytes_321
          end
          local.get 2
          i32.const 7
          i32.add
          local.tee 6
          local.get 3
          call $fn_928
          local.get 2
          i32.const 11
          i32.add
          local.get 4
          call $fn_928
          local.get 2
          local.get 5
          i32.store8 offset=15
          local.get 0
          i32.const 1866876531
          local.get 6
          i32.const 9
          call $fn_668
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          local.get 1
          i32.load offset=8
          local.set 2
        end
        local.get 2
        i32.const 1024
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=176
          local.set 5
          local.get 1
          i32.load offset=180
          local.set 12
          local.get 1
          i32.load offset=184
          local.set 13
          local.get 1
          i32.load8_u offset=196
          local.set 10
          local.get 1
          i32.load8_u offset=197
          local.set 4
          local.get 1
          i32.load offset=188
          local.set 7
          local.get 1
          i32.load offset=192
          local.set 9
          global.get 0
          i32.const 96
          i32.sub
          local.tee 2
          global.set 0
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 10
                i32.const 4
                i32.lt_u
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  local.get 2
                  call $fn_1780
                  local.tee 11
                  i32.eqz
                  br_if 1 (;@6;)
                  i32.const 0
                  local.set 5
                  local.get 11
                  local.get 7
                  call $fn_218
                  local.get 4
                  i32.const 0
                  i32.ne
                  i32.add
                  local.tee 8
                  i32.add
                  i32.const 11
                  i32.add
                  local.set 3
                  local.get 0
                  local.get 4
                  i32.const 2
                  i32.shl
                  call $fn_693
                  local.set 6
                  local.get 4
                  if  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.set 15
                    loop  ;; label = @9
                      local.get 6
                      local.get 5
                      i32.const 2
                      i32.shl
                      local.tee 14
                      i32.add
                      local.get 9
                      local.get 14
                      i32.add
                      i32.load
                      call $fn_218
                      local.get 5
                      local.get 15
                      i32.ne
                      i32.add
                      local.tee 14
                      i32.store
                      local.get 3
                      local.get 14
                      i32.add
                      local.set 3
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 34
                    i32.store offset=824
                    local.get 2
                    i32.const 1279345520
                    i32.store offset=86 align=1
                    local.get 2
                    local.get 3
                    i32.store8 offset=85
                    local.get 2
                    local.get 3
                    i32.const 8
                    i32.shr_u
                    i32.store8 offset=84
                    local.get 2
                    local.get 3
                    i32.const 16
                    i32.shr_u
                    i32.store8 offset=83
                    local.get 2
                    local.get 3
                    i32.const 24
                    i32.shr_u
                    i32.store8 offset=82
                    local.get 0
                    local.get 2
                    i32.const 82
                    i32.add
                    i32.const 8
                    call $fn_378
                    local.get 0
                    i32.const 1883455820
                    i32.store offset=380
                    local.get 0
                    call $fn_831
                    local.get 0
                    local.get 2
                    i32.const 86
                    i32.add
                    i32.const 4
                    call $fn_317
                    local.get 0
                    i32.const 66
                    i32.store offset=824
                    local.get 11
                    i32.const 1
                    i32.add
                    local.tee 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 2
                    local.get 5
                    call $fn_378
                    local.get 0
                    local.get 2
                    local.get 5
                    call $fn_317
                  end
                  local.get 2
                  i32.const 82
                  i32.add
                  local.tee 5
                  local.get 12
                  call $fn_928
                  local.get 2
                  i32.const 86
                  i32.add
                  local.get 13
                  call $fn_928
                  local.get 2
                  local.get 4
                  i32.store8 offset=91
                  local.get 2
                  local.get 10
                  i32.store8 offset=90
                  local.get 0
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 0
                  local.get 5
                  i32.const 10
                  call $fn_378
                  local.get 0
                  local.get 5
                  i32.const 10
                  call $fn_317
                  local.get 8
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    local.get 8
                    call $fn_378
                    local.get 0
                    local.get 7
                    local.get 8
                    call $fn_317
                  end
                  local.get 4
                  if  ;; label = @8
                    i32.const 0
                    local.set 5
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        local.get 5
                        i32.const 2
                        i32.shl
                        local.tee 7
                        i32.add
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 6
                        local.get 7
                        i32.add
                        i32.load
                        local.tee 7
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 3
                        local.get 7
                        call $fn_378
                        local.get 0
                        local.get 3
                        local.get 7
                        call $fn_317
                      end
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 0
                  local.get 6
                  call $via_image_encode_to_bytes_294
                  local.get 0
                  i32.const 130
                  i32.store offset=824
                  local.get 2
                  local.get 0
                  i32.load offset=408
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
                  i32.store offset=92 align=1
                  local.get 0
                  local.get 2
                  i32.const 92
                  i32.add
                  i32.const 4
                  call $fn_378
                  br 3 (;@4;)
                end
                local.get 0
                i32.const 53142
                call $fn_284
                unreachable
              end
              local.get 0
              i32.const 63716
              call $fn_284
              unreachable
            end
            local.get 0
            local.get 6
            call $via_image_encode_to_bytes_294
          end
          local.get 2
          i32.const 96
          i32.add
          global.set 0
          local.get 1
          i32.load offset=8
          local.set 2
        end
        local.get 2
        i32.const 16384
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=220
          local.set 7
          local.get 1
          i32.load offset=224
          local.set 5
          local.get 1
          i32.load offset=228
          local.set 3
          global.get 0
          i32.const -64
          i32.add
          local.tee 2
          global.set 0
          block  ;; label = @4
            local.get 5
            call $fn_218
            local.tee 4
            local.get 3
            call $fn_218
            local.tee 6
            i32.add
            i32.const 2
            i32.add
            local.tee 8
            i32.const 65
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 109291
              call $via_image_encode_to_bytes_321
              br 1 (;@4;)
            end
            local.get 2
            local.get 7
            i32.store8
            local.get 4
            i32.const 1
            i32.add
            local.tee 7
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.or
              local.get 5
              local.get 7
              memory.copy
            end
            local.get 6
            if  ;; label = @5
              local.get 2
              local.get 4
              i32.add
              i32.const 2
              i32.add
              local.get 3
              local.get 6
              memory.copy
            end
            local.get 0
            i32.const 1933787468
            local.get 2
            local.get 8
            call $fn_668
          end
          local.get 2
          i32.const -64
          i32.sub
          global.set 0
          local.get 1
          i32.load offset=8
          local.set 2
        end
        local.get 2
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 1
          i32.load offset=152
          local.set 5
          local.get 1
          i32.load offset=156
          local.set 3
          local.get 1
          i32.load8_u offset=160
          local.set 4
          global.get 0
          i32.const 16
          i32.sub
          local.tee 2
          global.set 0
          local.get 4
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 52898
            call $via_image_encode_to_bytes_321
          end
          local.get 2
          local.get 4
          i32.store8 offset=15
          local.get 2
          local.get 3
          i32.store8 offset=14
          local.get 2
          local.get 3
          i32.const 8
          i32.shr_u
          i32.store8 offset=13
          local.get 2
          local.get 3
          i32.const 16
          i32.shr_u
          i32.store8 offset=12
          local.get 2
          local.get 3
          i32.const 24
          i32.shr_u
          i32.store8 offset=11
          local.get 2
          local.get 5
          i32.store8 offset=10
          local.get 2
          local.get 5
          i32.const 8
          i32.shr_u
          i32.store8 offset=9
          local.get 2
          local.get 5
          i32.const 16
          i32.shr_u
          i32.store8 offset=8
          local.get 2
          local.get 5
          i32.const 24
          i32.shr_u
          i32.store8 offset=7
          local.get 0
          i32.const 1883789683
          local.get 2
          i32.const 7
          i32.add
          i32.const 9
          call $fn_668
          local.get 2
          i32.const 16
          i32.add
          global.set 0
          local.get 1
          i32.load offset=8
          local.set 2
        end
        block  ;; label = @3
          local.get 2
          i32.const 512
          i32.and
          if (result i32)  ;; label = @4
            local.get 0
            local.get 1
            i32.const 100
            i32.add
            call $fn_5583
            local.get 0
            local.get 0
            i32.load offset=208
            i32.const 512
            i32.or
            i32.store offset=208
            local.get 1
            i32.load offset=8
          else
            local.get 2
          end
          i32.const 8192
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=216
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 1
            i32.load offset=212
            local.get 2
            i32.const 4
            i32.shl
            i32.add
            local.set 4
            global.get 0
            i32.const 112
            i32.sub
            local.tee 3
            global.set 0
            local.get 4
            i32.load8_u offset=4
            local.set 5
            local.get 4
            i32.load offset=12
            local.set 10
            block  ;; label = @5
              local.get 0
              local.get 4
              i32.load
              local.get 3
              i32.const 16
              i32.add
              local.tee 6
              call $fn_1780
              local.tee 7
              if  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 34
                    i32.store offset=824
                    local.get 3
                    i32.const 1414287475
                    i32.store offset=10 align=1
                    local.get 3
                    local.get 7
                    local.get 10
                    i32.const 6
                    i32.const 10
                    local.get 5
                    i32.const 8
                    i32.eq
                    select
                    local.tee 8
                    i32.mul
                    i32.add
                    i32.const 2
                    i32.add
                    local.tee 5
                    i32.store8 offset=9
                    local.get 3
                    local.get 5
                    i32.const 8
                    i32.shr_u
                    i32.store8 offset=8
                    local.get 3
                    local.get 5
                    i32.const 16
                    i32.shr_u
                    i32.store8 offset=7
                    local.get 3
                    local.get 5
                    i32.const 24
                    i32.shr_u
                    i32.store8 offset=6
                    local.get 0
                    local.get 3
                    i32.const 6
                    i32.add
                    i32.const 8
                    call $fn_378
                    local.get 0
                    i32.const 1934642260
                    i32.store offset=380
                    local.get 0
                    call $fn_831
                    local.get 0
                    local.get 3
                    i32.const 10
                    i32.add
                    i32.const 4
                    call $fn_317
                    local.get 0
                    i32.const 66
                    i32.store offset=824
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 5
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      local.get 5
                      call $fn_378
                      local.get 0
                      local.get 6
                      local.get 5
                      call $fn_317
                    end
                    local.get 0
                    local.get 4
                    i32.const 4
                    i32.add
                    local.tee 7
                    i32.const 1
                    call $fn_378
                    local.get 0
                    local.get 7
                    i32.const 1
                    call $fn_317
                    local.get 4
                    i32.load offset=12
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 4
                      i32.load offset=8
                      local.set 5
                      loop  ;; label = @10
                        local.get 5
                        i32.load16_u
                        local.set 6
                        block  ;; label = @11
                          local.get 7
                          i32.load8_u
                          i32.const 8
                          i32.eq
                          if  ;; label = @12
                            local.get 3
                            local.get 6
                            i32.store8 offset=6
                            local.get 3
                            local.get 5
                            i32.load8_u offset=2
                            i32.store8 offset=7
                            local.get 3
                            local.get 5
                            i32.load8_u offset=4
                            i32.store8 offset=8
                            local.get 3
                            local.get 5
                            i32.load8_u offset=6
                            i32.store8 offset=9
                            local.get 3
                            local.get 5
                            i32.load16_u offset=8
                            local.tee 6
                            i32.const 8
                            i32.shl
                            local.get 6
                            i32.const 8
                            i32.shr_u
                            i32.or
                            i32.store16 offset=10 align=1
                            br 1 (;@11;)
                          end
                          local.get 3
                          local.get 6
                          i32.const 8
                          i32.shl
                          local.get 6
                          i32.const 65280
                          i32.and
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.store16 offset=6 align=1
                          local.get 3
                          local.get 5
                          i32.load16_u offset=2
                          local.tee 6
                          i32.const 8
                          i32.shl
                          local.get 6
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.store16 offset=8 align=1
                          local.get 3
                          local.get 5
                          i32.load16_u offset=4
                          local.tee 6
                          i32.const 8
                          i32.shl
                          local.get 6
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.store16 offset=10 align=1
                          local.get 3
                          local.get 5
                          i32.load16_u offset=6
                          local.tee 6
                          i32.const 8
                          i32.shl
                          local.get 6
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.store16 offset=12 align=1
                          local.get 3
                          local.get 5
                          i32.load16_u offset=8
                          local.tee 6
                          i32.const 8
                          i32.shl
                          local.get 6
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.store16 offset=14 align=1
                        end
                        local.get 0
                        local.get 3
                        i32.const 6
                        i32.add
                        local.tee 6
                        local.get 8
                        call $fn_378
                        local.get 0
                        local.get 6
                        local.get 8
                        call $fn_317
                        local.get 5
                        i32.const 10
                        i32.add
                        local.tee 5
                        local.get 4
                        i32.load offset=8
                        local.get 4
                        i32.load offset=12
                        i32.const 10
                        i32.mul
                        i32.add
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 0
                    i32.const 130
                    i32.store offset=824
                    local.get 3
                    local.get 0
                    i32.load offset=408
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
                    i32.store offset=108 align=1
                    local.get 0
                    local.get 3
                    i32.const 108
                    i32.add
                    i32.const 4
                    call $fn_378
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.load offset=12
                  drop
                end
                local.get 3
                i32.const 112
                i32.add
                global.set 0
                br 1 (;@5;)
              end
              local.get 0
              i32.const 63672
              call $fn_284
              unreachable
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 1
            i32.load offset=216
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.load offset=88
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 1
          i32.load offset=96
          local.set 3
          i32.const 0
          local.set 5
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.get 5
              i32.const 28
              i32.mul
              local.tee 4
              i32.add
              local.tee 2
              i32.load
              local.tee 6
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 0
                local.get 6
                local.get 2
                i32.load offset=4
                local.get 2
                i32.load offset=20
                local.get 2
                i32.load offset=24
                local.get 2
                i32.load offset=8
                call $fn_5584
                local.get 1
                i32.load offset=96
                local.tee 3
                local.get 4
                i32.add
                local.tee 2
                i32.load
                i32.const -1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  i32.const -3
                  i32.store
                  br 2 (;@5;)
                end
                local.get 2
                i32.const -2
                i32.store
                br 1 (;@5;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.add
                  br_table 1 (;@6;) 0 (;@7;) 2 (;@5;)
                end
                local.get 0
                local.get 2
                i32.load offset=4
                local.get 2
                i32.load offset=8
                call $fn_5585
                local.get 1
                i32.load offset=96
                local.tee 3
                local.get 4
                i32.add
                i32.const -2
                i32.store
                br 1 (;@5;)
              end
              local.get 0
              local.get 2
              i32.load offset=4
              local.get 2
              i32.load offset=8
              call $fn_5587
              local.get 1
              i32.load offset=96
              local.tee 3
              local.get 4
              i32.add
              i32.const -3
              i32.store
            end
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 1
            i32.load offset=88
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.load offset=208
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=204
        local.tee 1
        local.get 2
        i32.const 20
        i32.mul
        i32.add
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=16
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            call $fn_3474
            local.tee 2
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.const 3
              i32.eq
              br_if 0 (;@5;)
              local.get 1
              i32.load8_u offset=3
              i32.const 32
              i32.and
              br_if 0 (;@5;)
              local.get 2
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=712
              i32.const 3
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 1
            i32.load offset=12
            local.tee 5
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 52994
              call $via_image_encode_to_bytes_321
              local.get 1
              i32.load offset=12
              local.set 5
            end
            local.get 0
            local.get 1
            local.get 1
            i32.load offset=8
            local.get 5
            call $fn_3480
          end
          local.get 1
          i32.const 20
          i32.add
          local.tee 1
          local.get 3
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      return
    end
    local.get 0
    i32.const 36655
    call $fn_284
    unreachable)
  ;; Function 10415
  ;; Public source: png_get_bit_depth | third_party/externals/libpng/pngget.c | match: exact
  ;; Initial table slot: 4907
  (func $fn_10415 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load8_u offset=24
      local.set 2
    end
    local.get 2)
  ;; Function 10416
  ;; Initial table slot: 1806
  (func $fn_10416 (type 4) (param i32 i32 i32)
    local.get 0
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=209
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store16 offset=442
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=431
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 1 (;@4;)
            end
            local.get 0
            i32.load8_u offset=432
            i32.const 8
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 2
              i32.store8 offset=436
              br 3 (;@2;)
            end
            local.get 0
            i32.const 28466
            call $fn_868
            return
          end
          local.get 0
          i32.const 59729
          call $fn_868
          return
        end
        local.get 0
        i32.const 4
        i32.store8 offset=436
      end
      local.get 0
      local.get 0
      i32.load offset=216
      i32.const 32768
      i32.or
      i32.store offset=216
      local.get 0
      i32.load offset=212
      local.set 1
      local.get 2
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 128
        i32.or
        i32.store offset=212
        return
      end
      local.get 0
      local.get 1
      i32.const -129
      i32.and
      i32.store offset=212
    end)
  ;; Function 10417
  ;; Public source: png_set_interlace_handling | third_party/externals/libpng/pngtrans.c | match: exact
  ;; Initial table slot: 1805
  (func $fn_10417 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 1
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=428
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=216
      i32.const 2
      i32.or
      i32.store offset=216
      i32.const 7
      local.set 1
    end
    local.get 1)
  ;; Function 10418
  ;; Public source: png_set_packing | third_party/externals/libpng/pngtrans.c | match: exact
  ;; Initial table slot: 1803
  (func $fn_10418 (type 0) (param i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=432
      i32.const 7
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.store8 offset=433
      local.get 0
      local.get 0
      i32.load offset=216
      i32.const 4
      i32.or
      i32.store offset=216
    end)
  ;; Function 10419
  ;; Public source: png_set_swap | third_party/externals/libpng/pngtrans.c | match: exact
  ;; Initial table slot: 4908
  (func $fn_10419 (type 0) (param i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=432
      i32.const 16
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=216
      i32.const 16
      i32.or
      i32.store offset=216
    end)
  ;; Function 10420
  ;; Initial table slot: 5459
  (func $fn_10420 (type 4) (param i32 i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=704
      local.get 0
      local.get 2
      i32.store offset=708
    end)
  ;; Function 10421
  ;; Public source: png_set_keep_unknown_chunks | third_party/externals/libpng/pngset.c | match: exact
  ;; Initial table slot: 4888
  (func $fn_10421 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 45516
        call $fn_868
        return
      end
      block  ;; label = @2
        local.get 3
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=712
          local.get 3
          i32.eqz
          br_if 2 (;@1;)
          i32.const 310624
          local.set 2
          i32.const 21
          local.set 3
          br 1 (;@2;)
        end
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        i32.const 28843
        call $fn_868
        return
      end
      local.get 0
      i32.load offset=716
      i32.const 0
      local.get 0
      i32.load offset=720
      local.tee 8
      select
      local.tee 4
      local.get 3
      i32.add
      local.tee 6
      i32.const 858993460
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 35287
        call $fn_868
        return
      end
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  i32.const 5
                  i32.mul
                  call $fn_693
                  local.set 8
                  block  ;; label = @8
                    local.get 4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const 5
                    i32.mul
                    local.tee 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 0
                    i32.load offset=720
                    local.get 6
                    memory.copy
                  end
                  local.get 8
                  i32.eqz
                  br_if 2 (;@5;)
                  loop  ;; label = @8
                    local.get 2
                    local.get 9
                    i32.const 5
                    i32.mul
                    i32.add
                    local.set 10
                    local.get 8
                    local.set 6
                    block  ;; label = @9
                      local.get 4
                      if  ;; label = @10
                        local.get 8
                        local.get 4
                        i32.const 5
                        i32.mul
                        i32.add
                        local.set 6
                        i32.const 0
                        local.set 7
                        local.get 8
                        local.set 5
                        loop  ;; label = @11
                          local.get 5
                          i32.load align=1
                          local.get 10
                          i32.load align=1
                          i32.eq
                          if  ;; label = @12
                            local.get 5
                            local.set 6
                            br 3 (;@9;)
                          end
                          local.get 5
                          i32.const 5
                          i32.add
                          local.set 5
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 7
                          local.get 4
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 6
                      local.get 10
                      i32.load align=1
                      i32.store align=1
                      local.get 4
                      i32.const 1
                      i32.add
                      local.set 4
                    end
                    local.get 6
                    local.get 1
                    i32.store8 offset=4
                    local.get 9
                    i32.const 1
                    i32.add
                    local.tee 9
                    local.get 3
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 1 (;@6;)
                end
                i32.const 0
                local.tee 6
                local.get 4
                i32.eqz
                br_if 2 (;@4;)
                drop
                loop  ;; label = @7
                  local.get 2
                  local.get 6
                  i32.const 5
                  i32.mul
                  i32.add
                  i32.load align=1
                  local.set 1
                  i32.const 0
                  local.set 7
                  local.get 8
                  local.set 5
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 1
                      local.get 5
                      i32.load align=1
                      i32.ne
                      if  ;; label = @10
                        local.get 5
                        i32.const 5
                        i32.add
                        local.set 5
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 7
                        local.get 4
                        i32.ne
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                    end
                    local.get 5
                    i32.const 0
                    i32.store8 offset=4
                  end
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 3
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              block  ;; label = @6
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const 1
                i32.and
                local.set 2
                block  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    i32.const 0
                    local.set 7
                    local.get 8
                    local.tee 4
                    local.set 5
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.const -2
                  i32.and
                  local.set 1
                  i32.const 0
                  local.set 7
                  local.get 8
                  local.tee 4
                  local.set 5
                  i32.const 0
                  local.set 6
                  loop  ;; label = @8
                    local.get 5
                    i32.load8_u offset=4
                    if  ;; label = @9
                      local.get 4
                      local.get 5
                      i32.ne
                      if  ;; label = @10
                        local.get 4
                        local.get 5
                        i32.load align=1
                        i32.store align=1
                        local.get 4
                        local.get 5
                        i32.load8_u offset=4
                        i32.store8 offset=4
                      end
                      local.get 7
                      i32.const 1
                      i32.add
                      local.set 7
                      local.get 4
                      i32.const 5
                      i32.add
                      local.set 4
                    end
                    local.get 5
                    i32.load8_u offset=9
                    if  ;; label = @9
                      local.get 5
                      i32.const 5
                      i32.add
                      local.tee 3
                      local.get 4
                      i32.ne
                      if  ;; label = @10
                        local.get 4
                        local.get 3
                        i32.load align=1
                        i32.store align=1
                        local.get 4
                        local.get 3
                        i32.load8_u offset=4
                        i32.store8 offset=4
                      end
                      local.get 7
                      i32.const 1
                      i32.add
                      local.set 7
                      local.get 4
                      i32.const 5
                      i32.add
                      local.set 4
                    end
                    local.get 5
                    i32.const 10
                    i32.add
                    local.set 5
                    local.get 6
                    i32.const 2
                    i32.add
                    local.tee 6
                    local.get 1
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  i32.load8_u offset=4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 5
                  i32.ne
                  if  ;; label = @8
                    local.get 4
                    local.get 5
                    i32.load align=1
                    i32.store align=1
                    local.get 4
                    local.get 5
                    i32.load8_u offset=4
                    i32.store8 offset=4
                  end
                  local.get 7
                  i32.const 1
                  i32.add
                  local.set 7
                end
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                local.set 6
                br 3 (;@3;)
              end
              local.get 8
              local.get 0
              i32.load offset=720
              local.tee 5
              i32.eq
              if  ;; label = @6
                i32.const 0
                local.set 6
                i32.const 0
                local.set 7
                br 4 (;@2;)
              end
              local.get 0
              local.get 8
              call $via_image_encode_to_bytes_294
            end
            i32.const 0
          end
          local.set 6
          i32.const 0
          local.set 7
        end
        local.get 0
        i32.load offset=720
        local.set 5
      end
      local.get 0
      local.get 7
      i32.store offset=716
      local.get 5
      local.get 6
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      if  ;; label = @2
        local.get 0
        local.get 5
        call $via_image_encode_to_bytes_294
      end
      local.get 0
      local.get 6
      i32.store offset=720
    end)
  ;; Function 10422
  ;; Public source: png_set_text | third_party/externals/libpng/pngset.c | match: exact
  ;; Initial table slot: 4878
  (func $fn_10422 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_2594
    if  ;; label = @1
      local.get 0
      i32.const 28375
      call $fn_284
      unreachable
    end)
  ;; Function 10423
  ;; Initial table slot: 4885
  (func $fn_10423 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      if  ;; label = @2
        local.get 0
        i32.const 64051
        call $fn_868
      end
      local.get 0
      local.get 2
      call $fn_218
      i32.const 1
      i32.add
      local.tee 6
      call $fn_759
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 53074
        call $fn_1377
        return
      end
      local.get 6
      if  ;; label = @2
        local.get 3
        local.get 2
        local.get 6
        memory.copy
      end
      local.get 0
      local.get 5
      call $fn_759
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        call $via_image_encode_to_bytes_294
        local.get 0
        i32.const 60879
        call $fn_1377
        return
      end
      local.get 5
      if  ;; label = @2
        local.get 2
        local.get 4
        local.get 5
        memory.copy
      end
      local.get 0
      local.get 1
      i32.const 16
      i32.const 0
      call $via_image_encode_to_bytes_1544
      local.get 1
      local.get 2
      i32.store offset=48
      local.get 1
      local.get 3
      i32.store offset=44
      local.get 1
      local.get 5
      i32.store offset=52
      local.get 1
      local.get 1
      i32.load offset=200
      i32.const 16
      i32.or
      i32.store offset=200
      local.get 1
      local.get 1
      i32.load offset=8
      i32.const 4096
      i32.or
      i32.store offset=8
    end)
  ;; Function 10424
  ;; Public source: png_set_sRGB | third_party/externals/libpng/pngset.c | match: exact
  ;; Initial table slot: 4883
  (func $fn_10424 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.store offset=272
      local.get 1
      local.get 1
      i32.load offset=8
      i32.const 2048
      i32.or
      i32.store offset=8
    end)
  ;; Function 10425
  ;; Initial table slot: 1743
  (func $fn_10425 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 2520
    i32.add
    local.set 9
    local.get 0
    i32.const 228
    i32.add
    local.set 7
    loop (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=196
          i32.const 262
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.load offset=192
            local.set 4
            local.get 0
            i32.load offset=176
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          call $fn_2595
          local.get 0
          i32.load offset=196
          local.set 3
          block  ;; label = @4
            local.get 1
            br_if 0 (;@4;)
            local.get 3
            i32.const 262
            i32.ge_u
            br_if 0 (;@4;)
            i32.const 0
            return
          end
          local.get 3
          if  ;; label = @4
            local.get 0
            i32.load offset=192
            local.set 4
            local.get 0
            i32.load offset=176
            local.set 2
            local.get 3
            i32.const 2
            i32.gt_u
            br_if 1 (;@3;)
            local.get 0
            local.get 4
            i32.store offset=180
            local.get 0
            local.get 2
            i32.store offset=200
            i32.const 2
            local.set 4
            local.get 0
            i32.const 2
            i32.store offset=176
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=184
          if  ;; label = @4
            local.get 0
            i32.load offset=136
            local.get 0
            i32.load offset=188
            i32.add
            i32.const 1
            i32.sub
            i32.load8_u
            local.set 2
            local.get 0
            i32.load offset=5864
            local.get 0
            i32.load offset=5876
            local.tee 3
            i32.const 1
            i32.shl
            i32.add
            i32.const 0
            i32.store16
            local.get 0
            local.get 3
            i32.const 1
            i32.add
            i32.store offset=5876
            local.get 3
            local.get 0
            i32.load offset=5868
            i32.add
            local.get 2
            i32.store8
            local.get 7
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            local.tee 2
            local.get 2
            i32.load16_u
            i32.const 1
            i32.add
            i32.store16
            local.get 0
            i32.const 0
            i32.store offset=184
          end
          local.get 0
          i32.const 2
          local.get 0
          i32.load offset=188
          local.tee 2
          local.get 2
          i32.const 2
          i32.ge_u
          select
          i32.store offset=5896
          local.get 1
          i32.const 4
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 4
            local.get 0
            local.get 0
            i32.load offset=172
            local.tee 1
            i32.const 0
            i32.ge_s
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=136
              local.get 1
              i32.add
            else
              i32.const 0
            end
            local.get 2
            local.get 1
            i32.sub
            i32.const 1
            call $fn_929
            local.get 0
            local.get 0
            i32.load offset=188
            i32.store offset=172
            local.get 0
            i32.load
            local.tee 1
            i32.load offset=28
            local.tee 2
            call $fn_649
            block  ;; label = @5
              local.get 2
              i32.load offset=20
              local.tee 3
              local.get 1
              i32.load offset=16
              local.tee 4
              local.get 3
              local.get 4
              i32.lt_u
              select
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                local.get 2
                i32.load offset=16
                local.get 3
                memory.copy
              end
              local.get 1
              local.get 1
              i32.load offset=12
              local.get 3
              i32.add
              i32.store offset=12
              local.get 2
              local.get 2
              i32.load offset=16
              local.get 3
              i32.add
              i32.store offset=16
              local.get 1
              local.get 1
              i32.load offset=20
              local.get 3
              i32.add
              i32.store offset=20
              local.get 1
              local.get 1
              i32.load offset=16
              local.get 3
              i32.sub
              i32.store offset=16
              local.get 2
              local.get 2
              i32.load offset=20
              local.tee 1
              local.get 3
              i32.sub
              i32.store offset=20
              local.get 1
              local.get 3
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load offset=8
              i32.store offset=16
            end
            i32.const 3
            i32.const 2
            local.get 0
            i32.load
            i32.load offset=16
            select
            return
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=5876
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 4
            local.get 0
            local.get 0
            i32.load offset=172
            local.tee 1
            i32.const 0
            i32.ge_s
            if (result i32)  ;; label = @5
              local.get 0
              i32.load offset=136
              local.get 1
              i32.add
            else
              i32.const 0
            end
            local.get 2
            local.get 1
            i32.sub
            i32.const 0
            call $fn_929
            local.get 0
            local.get 0
            i32.load offset=188
            i32.store offset=172
            local.get 0
            i32.load
            local.tee 1
            i32.load offset=28
            local.tee 2
            call $fn_649
            block  ;; label = @5
              local.get 2
              i32.load offset=20
              local.tee 3
              local.get 1
              i32.load offset=16
              local.tee 4
              local.get 3
              local.get 4
              i32.lt_u
              select
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                local.get 2
                i32.load offset=16
                local.get 3
                memory.copy
              end
              local.get 1
              local.get 1
              i32.load offset=12
              local.get 3
              i32.add
              i32.store offset=12
              local.get 2
              local.get 2
              i32.load offset=16
              local.get 3
              i32.add
              i32.store offset=16
              local.get 1
              local.get 1
              i32.load offset=20
              local.get 3
              i32.add
              i32.store offset=20
              local.get 1
              local.get 1
              i32.load offset=16
              local.get 3
              i32.sub
              i32.store offset=16
              local.get 2
              local.get 2
              i32.load offset=20
              local.tee 1
              local.get 3
              i32.sub
              i32.store offset=20
              local.get 1
              local.get 3
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              local.get 2
              i32.load offset=8
              i32.store offset=16
            end
            local.get 0
            i32.load
            i32.load offset=16
            br_if 0 (;@4;)
            i32.const 0
            return
          end
          i32.const 1
          return
        end
        local.get 0
        local.get 0
        i32.load offset=164
        local.get 0
        i32.load offset=188
        local.tee 5
        i32.const 65535
        i32.and
        local.tee 3
        local.get 0
        i32.load offset=136
        i32.add
        i32.load align=1
        i32.const 66521
        i32.mul
        i32.const 66521
        i32.add
        i32.const 16
        i32.shr_u
        i32.and
        local.tee 6
        i32.store offset=152
        local.get 0
        i32.load offset=144
        local.get 0
        i32.load offset=132
        local.get 3
        i32.and
        i32.const 1
        i32.shl
        i32.add
        local.get 0
        i32.load offset=148
        local.get 6
        i32.const 1
        i32.shl
        i32.add
        local.tee 6
        i32.load16_u
        local.tee 3
        i32.store16
        local.get 6
        local.get 5
        i32.store16
        local.get 0
        local.get 4
        i32.store offset=180
        local.get 0
        local.get 2
        i32.store offset=200
        i32.const 2
        local.set 4
        local.get 0
        i32.const 2
        i32.store offset=176
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=208
          i32.ge_u
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=124
          i32.const 262
          i32.sub
          local.get 5
          local.get 3
          i32.sub
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          local.get 3
          call $fn_5601
          local.tee 4
          i32.store offset=176
          local.get 4
          i32.const 5
          i32.gt_u
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=216
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 4
            i32.const 3
            i32.ne
            br_if 1 (;@3;)
            i32.const 3
            local.set 4
            local.get 0
            i32.load offset=188
            local.get 0
            i32.load offset=192
            i32.sub
            i32.const 4097
            i32.lt_u
            br_if 1 (;@3;)
          end
          i32.const 2
          local.set 4
          local.get 0
          i32.const 2
          i32.store offset=176
        end
        local.get 0
        i32.load offset=200
        local.set 2
      end
      block  ;; label = @2
        local.get 2
        i32.const 3
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=196
        local.get 0
        i32.load offset=5864
        local.get 0
        i32.load offset=5876
        local.tee 3
        i32.const 1
        i32.shl
        i32.add
        local.get 0
        i32.load offset=188
        local.tee 6
        local.get 0
        i32.load offset=180
        i32.const -1
        i32.xor
        i32.add
        local.tee 4
        i32.store16
        local.get 0
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=5876
        local.get 3
        local.get 0
        i32.load offset=5868
        i32.add
        local.get 2
        i32.const 3
        i32.sub
        local.tee 2
        i32.store8
        local.get 2
        i32.const 255
        i32.and
        i32.const 308464
        i32.add
        i32.load8_u
        i32.const 2
        i32.shl
        local.get 7
        i32.add
        i32.const 1028
        i32.add
        local.tee 2
        local.get 2
        i32.load16_u
        i32.const 1
        i32.add
        i32.store16
        local.get 9
        local.get 4
        i32.const 1
        i32.sub
        i32.const 65535
        i32.and
        local.tee 2
        local.get 2
        i32.const 7
        i32.shr_u
        i32.const 256
        i32.add
        local.get 2
        i32.const 256
        i32.lt_u
        select
        i32.const 307952
        i32.add
        i32.load8_u
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        local.get 2
        i32.load16_u
        i32.const 1
        i32.add
        i32.store16
        local.get 0
        local.get 0
        i32.load offset=200
        local.tee 2
        i32.const 2
        i32.sub
        local.tee 4
        i32.store offset=200
        local.get 0
        local.get 0
        i32.load offset=196
        local.get 2
        i32.sub
        i32.const 1
        i32.add
        i32.store offset=196
        local.get 6
        i32.add
        i32.const 3
        i32.sub
        local.set 5
        local.get 0
        i32.load offset=188
        local.set 2
        local.get 0
        i32.load offset=5880
        local.get 0
        i32.load offset=5876
        loop  ;; label = @3
          local.get 0
          local.get 2
          local.tee 3
          i32.const 1
          i32.add
          local.tee 2
          i32.store offset=188
          local.get 2
          local.get 5
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=164
            local.get 2
            i32.const 65535
            i32.and
            local.tee 8
            local.get 0
            i32.load offset=136
            i32.add
            i32.load align=1
            i32.const 66521
            i32.mul
            i32.const 66521
            i32.add
            i32.const 16
            i32.shr_u
            i32.and
            local.tee 11
            i32.store offset=152
            local.get 0
            i32.load offset=144
            local.get 0
            i32.load offset=132
            local.get 8
            i32.and
            i32.const 1
            i32.shl
            i32.add
            local.get 0
            i32.load offset=148
            local.get 11
            i32.const 1
            i32.shl
            i32.add
            local.tee 8
            i32.load16_u
            i32.store16
            local.get 8
            local.get 2
            i32.store16
          end
          local.get 0
          local.get 4
          i32.const 1
          i32.sub
          local.tee 4
          i32.store offset=200
          local.get 4
          br_if 0 (;@3;)
        end
        local.get 0
        i32.const 2
        i32.store offset=176
        local.get 0
        i32.const 0
        i32.store offset=184
        local.get 0
        local.get 3
        i32.const 2
        i32.add
        local.tee 3
        i32.store offset=188
        i32.ne
        br_if 1 (;@1;)
        i32.const 0
        local.set 4
        local.get 0
        local.get 0
        i32.load offset=172
        local.tee 2
        i32.const 0
        i32.ge_s
        if (result i32)  ;; label = @3
          local.get 0
          i32.load offset=136
          local.get 2
          i32.add
        else
          i32.const 0
        end
        local.get 3
        local.get 2
        i32.sub
        i32.const 0
        call $fn_929
        local.get 0
        local.get 0
        i32.load offset=188
        i32.store offset=172
        local.get 0
        i32.load
        local.tee 2
        i32.load offset=28
        local.tee 3
        call $fn_649
        block  ;; label = @3
          local.get 3
          i32.load offset=20
          local.tee 4
          local.get 2
          i32.load offset=16
          local.tee 5
          local.get 4
          local.get 5
          i32.lt_u
          select
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          if  ;; label = @4
            local.get 2
            i32.load offset=12
            local.get 3
            i32.load offset=16
            local.get 4
            memory.copy
          end
          local.get 2
          local.get 2
          i32.load offset=12
          local.get 4
          i32.add
          i32.store offset=12
          local.get 3
          local.get 3
          i32.load offset=16
          local.get 4
          i32.add
          i32.store offset=16
          local.get 2
          local.get 2
          i32.load offset=20
          local.get 4
          i32.add
          i32.store offset=20
          local.get 2
          local.get 2
          i32.load offset=16
          local.get 4
          i32.sub
          i32.store offset=16
          local.get 3
          local.get 3
          i32.load offset=20
          local.tee 2
          local.get 4
          i32.sub
          i32.store offset=20
          local.get 2
          local.get 4
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load offset=8
          i32.store offset=16
        end
        local.get 0
        i32.load
        i32.load offset=16
        br_if 1 (;@1;)
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=184
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=136
        local.get 0
        i32.load offset=188
        i32.add
        i32.const 1
        i32.sub
        i32.load8_u
        local.set 2
        local.get 0
        i32.load offset=5864
        local.get 0
        i32.load offset=5876
        local.tee 3
        i32.const 1
        i32.shl
        i32.add
        i32.const 0
        i32.store16
        local.get 0
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=5876
        local.get 3
        local.get 0
        i32.load offset=5868
        i32.add
        local.get 2
        i32.store8
        local.get 7
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        local.get 2
        i32.load16_u
        i32.const 1
        i32.add
        i32.store16
        block  ;; label = @3
          local.get 0
          i32.load offset=5876
          local.get 0
          i32.load offset=5880
          i32.ne
          br_if 0 (;@3;)
          i32.const 0
          local.set 2
          local.get 0
          local.get 0
          i32.load offset=172
          local.tee 3
          i32.const 0
          i32.ge_s
          if (result i32)  ;; label = @4
            local.get 0
            i32.load offset=136
            local.get 3
            i32.add
          else
            i32.const 0
          end
          local.get 0
          i32.load offset=188
          local.get 3
          i32.sub
          i32.const 0
          call $fn_929
          local.get 0
          local.get 0
          i32.load offset=188
          i32.store offset=172
          local.get 0
          i32.load
          local.tee 2
          i32.load offset=28
          local.tee 3
          call $fn_649
          local.get 3
          i32.load offset=20
          local.tee 4
          local.get 2
          i32.load offset=16
          local.tee 5
          local.get 4
          local.get 5
          i32.lt_u
          select
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          if  ;; label = @4
            local.get 2
            i32.load offset=12
            local.get 3
            i32.load offset=16
            local.get 4
            memory.copy
          end
          local.get 2
          local.get 2
          i32.load offset=12
          local.get 4
          i32.add
          i32.store offset=12
          local.get 3
          local.get 3
          i32.load offset=16
          local.get 4
          i32.add
          i32.store offset=16
          local.get 2
          local.get 2
          i32.load offset=20
          local.get 4
          i32.add
          i32.store offset=20
          local.get 2
          local.get 2
          i32.load offset=16
          local.get 4
          i32.sub
          i32.store offset=16
          local.get 3
          local.get 3
          i32.load offset=20
          local.tee 2
          local.get 4
          i32.sub
          i32.store offset=20
          local.get 2
          local.get 4
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 3
          i32.load offset=8
          i32.store offset=16
        end
        local.get 0
        local.get 0
        i32.load offset=188
        i32.const 1
        i32.add
        i32.store offset=188
        local.get 0
        local.get 0
        i32.load offset=196
        i32.const 1
        i32.sub
        i32.store offset=196
        local.get 0
        i32.load
        i32.load offset=16
        br_if 1 (;@1;)
        i32.const 0
      else
        local.get 0
        i32.const 1
        i32.store offset=184
        local.get 0
        local.get 0
        i32.load offset=188
        i32.const 1
        i32.add
        i32.store offset=188
        local.get 0
        local.get 0
        i32.load offset=196
        i32.const 1
        i32.sub
        i32.store offset=196
        br 1 (;@1;)
      end
    end)
  ;; Function 10426
  ;; Initial table slot: 1742
  (func $fn_10426 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 2520
    i32.add
    local.set 10
    local.get 0
    i32.const 228
    i32.add
    local.set 9
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=196
            i32.const 261
            i32.le_u
            if  ;; label = @5
              local.get 0
              call $fn_2595
              local.get 0
              i32.load offset=196
              local.set 2
              block  ;; label = @6
                local.get 1
                br_if 0 (;@6;)
                local.get 2
                i32.const 262
                i32.ge_u
                br_if 0 (;@6;)
                i32.const 0
                return
              end
              local.get 2
              i32.eqz
              br_if 4 (;@1;)
              local.get 2
              i32.const 3
              i32.lt_u
              br_if 1 (;@4;)
            end
            local.get 0
            local.get 0
            i32.load offset=164
            local.get 0
            i32.load offset=188
            local.tee 4
            i32.const 65535
            i32.and
            local.tee 3
            local.get 0
            i32.load offset=136
            i32.add
            i32.load align=1
            i32.const 66521
            i32.mul
            i32.const 66521
            i32.add
            i32.const 16
            i32.shr_u
            i32.and
            local.tee 2
            i32.store offset=152
            local.get 0
            i32.load offset=144
            local.get 0
            i32.load offset=132
            local.get 3
            i32.and
            i32.const 1
            i32.shl
            i32.add
            local.get 0
            i32.load offset=148
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.tee 2
            i32.load16_u
            local.tee 3
            i32.store16
            local.get 2
            local.get 4
            i32.store16
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=124
            i32.const 262
            i32.sub
            local.get 4
            local.get 3
            i32.sub
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            local.get 3
            call $fn_5601
            local.tee 3
            i32.store offset=176
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=176
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 3
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.load offset=5864
              local.get 0
              i32.load offset=5876
              local.tee 2
              i32.const 1
              i32.shl
              i32.add
              local.get 0
              i32.load offset=188
              local.get 0
              i32.load offset=192
              i32.sub
              local.tee 4
              i32.store16
              local.get 0
              local.get 2
              i32.const 1
              i32.add
              i32.store offset=5876
              local.get 2
              local.get 0
              i32.load offset=5868
              i32.add
              local.get 3
              i32.const 3
              i32.sub
              local.tee 2
              i32.store8
              local.get 2
              i32.const 255
              i32.and
              i32.const 308464
              i32.add
              i32.load8_u
              i32.const 2
              i32.shl
              local.get 9
              i32.add
              i32.const 1028
              i32.add
              local.tee 2
              local.get 2
              i32.load16_u
              i32.const 1
              i32.add
              i32.store16
              local.get 10
              local.get 4
              i32.const 1
              i32.sub
              i32.const 65535
              i32.and
              local.tee 2
              local.get 2
              i32.const 7
              i32.shr_u
              i32.const 256
              i32.add
              local.get 2
              i32.const 256
              i32.lt_u
              select
              i32.const 307952
              i32.add
              i32.load8_u
              i32.const 2
              i32.shl
              i32.add
              local.tee 2
              local.get 2
              i32.load16_u
              i32.const 1
              i32.add
              i32.store16
              local.get 0
              local.get 0
              i32.load offset=196
              local.get 0
              i32.load offset=176
              local.tee 3
              i32.sub
              local.tee 2
              i32.store offset=196
              local.get 0
              i32.load offset=5880
              local.set 7
              local.get 0
              i32.load offset=5876
              local.set 8
              block  ;; label = @6
                local.get 3
                local.get 0
                i32.load offset=208
                i32.gt_u
                br_if 0 (;@6;)
                local.get 2
                i32.const 3
                i32.lt_u
                br_if 0 (;@6;)
                local.get 0
                local.get 3
                i32.const 1
                i32.sub
                local.tee 6
                i32.store offset=176
                local.get 0
                i32.load offset=188
                local.set 3
                local.get 0
                i32.load16_u offset=132
                local.set 11
                local.get 0
                i32.load offset=144
                local.set 12
                local.get 0
                i32.load offset=148
                local.set 13
                local.get 0
                i32.load offset=164
                local.set 14
                local.get 0
                i32.load offset=136
                local.set 5
                loop  ;; label = @7
                  local.get 0
                  local.get 3
                  local.tee 2
                  i32.const 1
                  i32.add
                  local.tee 3
                  i32.store offset=188
                  local.get 0
                  local.get 5
                  local.get 3
                  i32.const 65535
                  i32.and
                  i32.add
                  i32.load align=1
                  i32.const 66521
                  i32.mul
                  i32.const 66521
                  i32.add
                  i32.const 16
                  i32.shr_u
                  local.get 14
                  i32.and
                  local.tee 4
                  i32.store offset=152
                  local.get 12
                  local.get 3
                  local.get 11
                  i32.and
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 13
                  local.get 4
                  i32.const 1
                  i32.shl
                  i32.add
                  local.tee 4
                  i32.load16_u
                  i32.store16
                  local.get 4
                  local.get 3
                  i32.store16
                  local.get 0
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.tee 6
                  i32.store offset=176
                  local.get 6
                  br_if 0 (;@7;)
                end
                local.get 0
                local.get 2
                i32.const 2
                i32.add
                local.tee 3
                i32.store offset=188
                local.get 7
                local.get 8
                i32.ne
                br_if 4 (;@2;)
                br 3 (;@3;)
              end
              local.get 0
              i32.const 0
              i32.store offset=176
              local.get 0
              local.get 0
              i32.load offset=188
              local.get 3
              i32.add
              local.tee 3
              i32.store offset=188
              local.get 0
              i32.load offset=5912
              br_if 1 (;@4;)
              local.get 0
              local.get 0
              i32.load offset=136
              local.get 3
              i32.add
              local.tee 4
              i32.load8_u
              local.tee 2
              i32.store offset=152
              local.get 0
              local.get 0
              i32.load offset=164
              local.get 4
              i32.load8_u offset=1
              local.get 2
              local.get 0
              i32.load offset=168
              i32.shl
              i32.xor
              i32.and
              i32.store offset=152
              local.get 7
              local.get 8
              i32.ne
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
            local.get 0
            i32.load offset=136
            local.get 0
            i32.load offset=188
            i32.add
            i32.load8_u
            local.set 3
            local.get 0
            i32.load offset=5864
            local.get 0
            i32.load offset=5876
            local.tee 2
            i32.const 1
            i32.shl
            i32.add
            i32.const 0
            i32.store16
            local.get 0
            local.get 2
            i32.const 1
            i32.add
            i32.store offset=5876
            local.get 2
            local.get 0
            i32.load offset=5868
            i32.add
            local.get 3
            i32.store8
            local.get 9
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.tee 2
            local.get 2
            i32.load16_u
            i32.const 1
            i32.add
            i32.store16
            local.get 0
            local.get 0
            i32.load offset=196
            i32.const 1
            i32.sub
            i32.store offset=196
            local.get 0
            local.get 0
            i32.load offset=188
            i32.const 1
            i32.add
            local.tee 3
            i32.store offset=188
            local.get 0
            i32.load offset=5876
            local.get 0
            i32.load offset=5880
            i32.ne
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 7
          local.get 8
          i32.ne
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 4
        local.get 0
        local.get 0
        i32.load offset=172
        local.tee 2
        i32.const 0
        i32.ge_s
        if (result i32)  ;; label = @3
          local.get 0
          i32.load offset=136
          local.get 2
          i32.add
        else
          i32.const 0
        end
        local.get 3
        local.get 2
        i32.sub
        i32.const 0
        call $fn_929
        local.get 0
        local.get 0
        i32.load offset=188
        i32.store offset=172
        local.get 0
        i32.load
        local.tee 5
        i32.load offset=28
        local.tee 4
        call $fn_649
        block  ;; label = @3
          local.get 4
          i32.load offset=20
          local.tee 3
          local.get 5
          i32.load offset=16
          local.tee 2
          local.get 2
          local.get 3
          i32.gt_u
          select
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          if  ;; label = @4
            local.get 5
            i32.load offset=12
            local.get 4
            i32.load offset=16
            local.get 3
            memory.copy
          end
          local.get 5
          local.get 5
          i32.load offset=12
          local.get 3
          i32.add
          i32.store offset=12
          local.get 4
          local.get 4
          i32.load offset=16
          local.get 3
          i32.add
          i32.store offset=16
          local.get 5
          local.get 5
          i32.load offset=20
          local.get 3
          i32.add
          i32.store offset=20
          local.get 5
          local.get 5
          i32.load offset=16
          local.get 3
          i32.sub
          i32.store offset=16
          local.get 4
          local.get 4
          i32.load offset=20
          local.tee 2
          local.get 3
          i32.sub
          i32.store offset=20
          local.get 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 4
          i32.load offset=8
          i32.store offset=16
        end
        local.get 0
        i32.load
        i32.load offset=16
        br_if 0 (;@2;)
      end
      i32.const 0
      return
    end
    local.get 0
    i32.const 2
    local.get 0
    i32.load offset=188
    local.tee 2
    local.get 2
    i32.const 2
    i32.ge_u
    select
    i32.store offset=5896
    local.get 1
    i32.const 4
    i32.eq
    if  ;; label = @1
      i32.const 0
      local.set 6
      local.get 0
      local.get 0
      i32.load offset=172
      local.tee 1
      i32.const 0
      i32.ge_s
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=136
        local.get 1
        i32.add
      else
        i32.const 0
      end
      local.get 2
      local.get 1
      i32.sub
      i32.const 1
      call $fn_929
      local.get 0
      local.get 0
      i32.load offset=188
      i32.store offset=172
      local.get 0
      i32.load
      local.tee 4
      i32.load offset=28
      local.tee 3
      call $fn_649
      block  ;; label = @2
        local.get 3
        i32.load offset=20
        local.tee 2
        local.get 4
        i32.load offset=16
        local.tee 1
        local.get 1
        local.get 2
        i32.gt_u
        select
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        if  ;; label = @3
          local.get 4
          i32.load offset=12
          local.get 3
          i32.load offset=16
          local.get 2
          memory.copy
        end
        local.get 4
        local.get 4
        i32.load offset=12
        local.get 2
        i32.add
        i32.store offset=12
        local.get 3
        local.get 3
        i32.load offset=16
        local.get 2
        i32.add
        i32.store offset=16
        local.get 4
        local.get 4
        i32.load offset=20
        local.get 2
        i32.add
        i32.store offset=20
        local.get 4
        local.get 4
        i32.load offset=16
        local.get 2
        i32.sub
        i32.store offset=16
        local.get 3
        local.get 3
        i32.load offset=20
        local.tee 1
        local.get 2
        i32.sub
        i32.store offset=20
        local.get 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load offset=8
        i32.store offset=16
      end
      i32.const 3
      i32.const 2
      local.get 0
      i32.load
      i32.load offset=16
      select
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=5876
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 6
      local.get 0
      local.get 0
      i32.load offset=172
      local.tee 1
      i32.const 0
      i32.ge_s
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=136
        local.get 1
        i32.add
      else
        i32.const 0
      end
      local.get 2
      local.get 1
      i32.sub
      i32.const 0
      call $fn_929
      local.get 0
      local.get 0
      i32.load offset=188
      i32.store offset=172
      local.get 0
      i32.load
      local.tee 4
      i32.load offset=28
      local.tee 3
      call $fn_649
      block  ;; label = @2
        local.get 3
        i32.load offset=20
        local.tee 2
        local.get 4
        i32.load offset=16
        local.tee 1
        local.get 1
        local.get 2
        i32.gt_u
        select
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        if  ;; label = @3
          local.get 4
          i32.load offset=12
          local.get 3
          i32.load offset=16
          local.get 2
          memory.copy
        end
        local.get 4
        local.get 4
        i32.load offset=12
        local.get 2
        i32.add
        i32.store offset=12
        local.get 3
        local.get 3
        i32.load offset=16
        local.get 2
        i32.add
        i32.store offset=16
        local.get 4
        local.get 4
        i32.load offset=20
        local.get 2
        i32.add
        i32.store offset=20
        local.get 4
        local.get 4
        i32.load offset=16
        local.get 2
        i32.sub
        i32.store offset=16
        local.get 3
        local.get 3
        i32.load offset=20
        local.tee 1
        local.get 2
        i32.sub
        i32.store offset=20
        local.get 1
        local.get 2
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load offset=8
        i32.store offset=16
      end
      local.get 0
      i32.load
      i32.load offset=16
      br_if 0 (;@1;)
      i32.const 0
      return
    end
    i32.const 1)
  ;; Function 10427
  ;; Initial table slot: 1739
  (func $fn_10427 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    i32.mul
    call $malloc)
  ;; Function 10428
  ;; Public source: png_default_flush | third_party/externals/libpng/pngwio.c | match: exact
  ;; Initial table slot: 1737
  (func $fn_10428 (type 0) (param i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load offset=188
      call $fn_2149
      drop
    end)
  ;; Function 10429
  ;; Public source: png_default_write_data | third_party/externals/libpng/pngwio.c | match: exact
  ;; Initial table slot: 1738
  (func $fn_10429 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      local.get 2
      local.get 0
      i32.load offset=188
      call $fn_6036
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 39111
      call $fn_284
      unreachable
    end)
  ;; Function 10430
  ;; Initial table slot: 1745
  (func $fn_10430 (type 6) (param i32 i32 i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 3
      i32.store offset=172
      local.get 0
      local.get 2
      i32.store offset=168
      local.get 0
      local.get 1
      i32.store offset=176
    end)
  ;; Function 10431
  ;; Initial table slot: 1744
  (func $fn_10431 (type 6) (param i32 i32 i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      local.get 3
      i32.store offset=752
      local.get 0
      local.get 2
      i32.store offset=748
      local.get 0
      local.get 1
      i32.store offset=744
    end)
  ;; Function 10432
  ;; Initial table slot: 1734
  (func $fn_10432 (type 3) (param i32 i32) (result i32)
    local.get 1
    call $malloc)
  ;; Function 10433
  ;; Public source: ft_gzip_alloc | third_party/externals/freetype/src/gzip/ftgzip.c | match: exact
  ;; Initial table slot: 1732
  (func $fn_10433 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 1
    local.get 2
    i32.mul
    local.get 3
    i32.const 12
    i32.add
    call $fn_610
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10434
  ;; Initial table slot: 1728
  (func $fn_10434 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 140
    i32.add)
  ;; Function 10435
  ;; Initial table slot: 1727
  (func $fn_10435 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 112
    i32.add)
  ;; Function 10436
  ;; Initial table slot: 1726
  (func $fn_10436 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 100
    i32.add)
  ;; Function 10437
  ;; Public source: ps_hinter_done | third_party/externals/freetype/src/pshinter/pshinter.c | match: exact
  ;; Initial table slot: 1730
  (func $fn_10437 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 0
    i32.store offset=140
    local.get 0
    i32.const 0
    i32.store offset=112
    local.get 0
    i32.const 28
    i32.add
    local.get 0
    i32.load offset=12
    local.tee 1
    call $fn_5623
    local.get 0
    i32.const -64
    i32.sub
    local.get 1
    call $fn_5623
    local.get 0
    i64.const 0
    i64.store offset=12 align=4)
  ;; Function 10438
  ;; Public source: t2_hints_open | third_party/externals/freetype/src/pshinter/pshinter.c | match: exact
  ;; Initial table slot: 1725
  (func $fn_10438 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.store offset=76
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 0
    i32.const 0
    i32.store offset=52
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i64.const 2
    i64.store offset=12 align=4
    local.get 0
    i32.const 0
    i32.store offset=4)
  ;; Function 10439
  ;; Initial table slot: 1723
  (func $fn_10439 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 6
    global.set 0
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 0
      i32.ne
      i32.const 36
      i32.mul
      i32.add
      i32.const 16
      i32.add
      local.set 8
      loop  ;; label = @2
        i32.const 16
        local.get 2
        local.get 2
        i32.const 16
        i32.ge_u
        select
        local.tee 7
        i32.const 1
        i32.shl
        local.set 5
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.const 2
          i32.shl
          local.tee 4
          i32.add
          local.get 3
          local.get 4
          i32.add
          i32.load
          local.get 9
          i32.add
          local.tee 9
          local.tee 4
          i32.const 31
          i32.shr_s
          local.get 4
          i32.add
          i32.const 32768
          i32.add
          i32.const -65536
          i32.and
          i32.const 16
          i32.shr_s
          i32.store
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.tee 4
          local.get 4
          i32.load offset=4
          local.get 4
          i32.load
          i32.sub
          i32.store offset=4
          local.get 1
          i32.const 2
          i32.add
          local.tee 1
          local.get 5
          i32.lt_u
          br_if 0 (;@3;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          br_if 0 (;@3;)
          local.get 6
          local.set 1
          local.get 7
          local.set 5
          loop  ;; label = @4
            local.get 8
            local.get 1
            i32.load
            local.get 1
            i32.load offset=4
            local.get 0
            i32.load
            i32.const 0
            call $fn_2079
            local.tee 4
            if  ;; label = @5
              local.get 0
              local.get 4
              i32.store offset=4
              br 2 (;@3;)
            end
            local.get 1
            i32.const 8
            i32.add
            local.set 1
            local.get 5
            i32.const 1
            i32.gt_s
            local.get 5
            i32.const 1
            i32.sub
            local.set 5
            br_if 0 (;@4;)
          end
        end
        local.get 2
        local.get 7
        i32.sub
        local.tee 2
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 10440
  ;; Public source: ps_hints_t2mask | third_party/externals/freetype/src/pshinter/pshinter.c | match: exact
  ;; Initial table slot: 1722
  (func $fn_10440 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=52
      local.tee 5
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.add
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 16
      i32.add
      local.get 3
      local.get 5
      local.get 4
      local.get 1
      local.get 0
      i32.load
      local.tee 4
      call $fn_2599
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 52
        i32.add
        local.get 3
        i32.const 0
        local.get 5
        local.get 1
        local.get 4
        call $fn_2599
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store offset=4
    end)
  ;; Function 10441
  ;; Public source: ps_hints_t2counter | third_party/externals/freetype/src/pshinter/pshinter.c | match: exact
  ;; Initial table slot: 1721
  (func $fn_10441 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=52
      local.tee 4
      local.get 0
      i32.load offset=16
      local.tee 3
      i32.add
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 16
      i32.add
      local.get 2
      i32.const 0
      local.get 3
      i32.const 0
      local.get 0
      i32.load
      local.tee 5
      call $fn_2599
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 52
        i32.add
        local.get 2
        local.get 3
        local.get 4
        i32.const 0
        local.get 5
        call $fn_2599
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.store offset=4
    end)
  ;; Function 10442
  ;; Initial table slot: 1719
  (func $fn_10442 (type 5) (param i32 i32 i32) (result i32)
    (local v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 16
    global.set 0
    local.get 0
    i32.const 2496
    local.get 16
    i32.const 12
    i32.add
    call $fn_565
    local.set 11
    local.get 16
    i32.load offset=12
    local.tee 7
    i32.eqz
    if  ;; label = @1
      local.get 11
      local.get 0
      i32.store
      local.get 11
      local.get 1
      i32.load16_u offset=120
      i32.store offset=212
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=124
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 11
        i32.const 224
        i32.add
        local.set 9
        local.get 1
        i32.const 128
        i32.add
        local.set 12
        block  ;; label = @3
          local.get 6
          i32.const 4
          i32.lt_u
          if  ;; label = @4
            local.get 9
            local.set 0
            local.get 6
            local.set 14
            local.get 12
            local.set 7
            br 1 (;@3;)
          end
          local.get 9
          i32.const 36
          i32.add
          local.set 15
          local.get 9
          i32.const 24
          i32.add
          local.set 17
          local.get 9
          i32.const 12
          i32.add
          local.set 18
          local.get 6
          i32.const 3
          i32.and
          local.set 14
          local.get 12
          local.get 6
          i32.const 252
          i32.and
          local.tee 10
          i32.const 1
          i32.shl
          i32.add
          local.set 7
          local.get 9
          local.get 10
          i32.const 12
          i32.mul
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 9
            local.get 8
            i32.const 12
            i32.mul
            local.tee 13
            i32.add
            local.get 12
            local.get 8
            i32.const 1
            i32.shl
            i32.add
            v128.load16x4_s align=2
            local.tee 3
            v128.store32_lane 0
            local.get 13
            local.get 18
            i32.add
            local.get 3
            v128.store32_lane 1
            local.get 13
            local.get 17
            i32.add
            local.get 3
            v128.store32_lane 2
            local.get 13
            local.get 15
            i32.add
            local.get 3
            v128.store32_lane 3
            local.get 8
            i32.const 4
            i32.add
            local.tee 8
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 10
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 0
          local.get 7
          i32.load16_s
          i32.store
          local.get 7
          i32.const 2
          i32.add
          local.set 7
          local.get 0
          i32.const 12
          i32.add
          local.set 0
          local.get 14
          i32.const 1
          i32.sub
          local.tee 14
          br_if 0 (;@3;)
        end
      end
      i32.const 1
      local.set 0
      local.get 11
      local.get 6
      i32.const 1
      i32.add
      i32.store offset=208
      local.get 11
      local.get 1
      i32.load16_u offset=122
      i32.store offset=8
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=125
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 11
        i32.const 20
        i32.add
        local.set 9
        local.get 1
        i32.const 154
        i32.add
        local.set 12
        block  ;; label = @3
          local.get 6
          i32.const 4
          i32.lt_u
          if  ;; label = @4
            local.get 9
            local.set 7
            local.get 6
            local.set 14
            local.get 12
            local.set 8
            br 1 (;@3;)
          end
          local.get 9
          i32.const 36
          i32.add
          local.set 17
          local.get 9
          i32.const 24
          i32.add
          local.set 18
          local.get 9
          i32.const 12
          i32.add
          local.set 19
          local.get 6
          i32.const 3
          i32.and
          local.set 14
          local.get 12
          local.get 6
          i32.const 252
          i32.and
          local.tee 13
          i32.const 1
          i32.shl
          i32.add
          local.set 8
          local.get 9
          local.get 13
          i32.const 12
          i32.mul
          i32.add
          local.set 7
          i32.const 0
          local.set 10
          loop  ;; label = @4
            local.get 9
            local.get 10
            i32.const 12
            i32.mul
            local.tee 15
            i32.add
            local.get 12
            local.get 10
            i32.const 1
            i32.shl
            i32.add
            v128.load16x4_s align=2
            local.tee 3
            v128.store32_lane 0
            local.get 15
            local.get 19
            i32.add
            local.get 3
            v128.store32_lane 1
            local.get 15
            local.get 18
            i32.add
            local.get 3
            v128.store32_lane 2
            local.get 15
            local.get 17
            i32.add
            local.get 3
            v128.store32_lane 3
            local.get 10
            i32.const 4
            i32.add
            local.tee 10
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 13
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 7
          local.get 8
          i32.load16_s
          i32.store
          local.get 8
          i32.const 2
          i32.add
          local.set 8
          local.get 7
          i32.const 12
          i32.add
          local.set 7
          local.get 14
          i32.const 1
          i32.sub
          local.tee 14
          br_if 0 (;@3;)
        end
      end
      local.get 11
      local.get 6
      i32.const 1
      i32.add
      i32.store offset=4
      i32.const 0
      local.set 7
      local.get 11
      i32.const 412
      i32.add
      local.tee 8
      local.get 1
      i32.load8_u offset=8
      local.get 1
      i32.const 12
      i32.add
      local.tee 6
      local.get 1
      i32.load8_u offset=9
      local.get 1
      i32.const 40
      i32.add
      local.tee 9
      local.get 1
      i32.load offset=116
      i32.const 0
      call $fn_5622
      local.get 8
      local.get 1
      i32.load8_u offset=10
      local.get 1
      i32.const 60
      i32.add
      local.tee 12
      local.get 1
      i32.load8_u offset=11
      local.get 1
      i32.const 88
      i32.add
      local.tee 14
      local.get 1
      i32.load offset=116
      i32.const 1
      call $fn_5622
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=8
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        i32.const 15
        i32.ge_u
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.sub
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.add
          local.tee 13
          i32.const -8
          i32.and
          local.tee 10
          i32.const 1
          i32.shl
          local.set 7
          v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
          local.set 3
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 6
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            local.tee 15
            v128.load align=2
            local.tee 4
            local.get 15
            v128.load offset=16 align=2
            local.tee 5
            i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
            local.get 4
            local.get 5
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            i16x8.sub
            local.get 3
            i16x8.max_s
            local.set 3
            local.get 0
            i32.const 8
            i32.add
            local.tee 0
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 3
          local.get 3
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 0 1 0 1 0 1
          i16x8.max_s
          local.tee 3
          local.get 3
          local.get 3
          i8x16.shuffle 4 5 6 7 0 1 0 1 0 1 0 1 0 1 0 1
          i16x8.max_s
          local.tee 3
          local.get 3
          local.get 3
          i8x16.shuffle 2 3 0 1 0 1 0 1 0 1 0 1 0 1 0 1
          i16x8.max_s
          i16x8.extract_lane_u 0
          local.set 0
          local.get 10
          local.get 13
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 6
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          local.tee 10
          i32.load16_u offset=2
          local.get 10
          i32.load16_u
          i32.sub
          i32.extend16_s
          local.tee 10
          local.get 0
          i32.extend16_s
          local.tee 0
          local.get 0
          local.get 10
          i32.lt_s
          select
          local.set 0
          local.get 7
          i32.const 2
          i32.add
          local.tee 7
          local.get 8
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=9
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 7
        local.get 8
        i32.const 15
        i32.ge_u
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.sub
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.add
          local.tee 10
          i32.const -8
          i32.and
          local.tee 6
          i32.const 1
          i32.shl
          local.set 7
          local.get 0
          i16x8.splat
          local.set 3
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 9
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            local.tee 13
            v128.load align=2
            local.tee 4
            local.get 13
            v128.load offset=16 align=2
            local.tee 5
            i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
            local.get 4
            local.get 5
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            i16x8.sub
            local.get 3
            i16x8.max_s
            local.set 3
            local.get 0
            i32.const 8
            i32.add
            local.tee 0
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 3
          local.get 3
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 0 1 0 1 0 1
          i16x8.max_s
          local.tee 3
          local.get 3
          local.get 3
          i8x16.shuffle 4 5 6 7 0 1 0 1 0 1 0 1 0 1 0 1
          i16x8.max_s
          local.tee 3
          local.get 3
          local.get 3
          i8x16.shuffle 2 3 0 1 0 1 0 1 0 1 0 1 0 1 0 1
          i16x8.max_s
          i16x8.extract_lane_u 0
          local.set 0
          local.get 6
          local.get 10
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 9
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          local.tee 6
          i32.load16_u offset=2
          local.get 6
          i32.load16_u
          i32.sub
          i32.extend16_s
          local.tee 6
          local.get 0
          i32.extend16_s
          local.tee 0
          local.get 0
          local.get 6
          i32.lt_s
          select
          local.set 0
          local.get 7
          i32.const 2
          i32.add
          local.tee 7
          local.get 8
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=10
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 7
        local.get 8
        i32.const 15
        i32.ge_u
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.sub
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.add
          local.tee 9
          i32.const -8
          i32.and
          local.tee 6
          i32.const 1
          i32.shl
          local.set 7
          local.get 0
          i16x8.splat
          local.set 3
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 12
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            local.tee 10
            v128.load align=2
            local.tee 4
            local.get 10
            v128.load offset=16 align=2
            local.tee 5
            i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
            local.get 4
            local.get 5
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            i16x8.sub
            local.get 3
            i16x8.max_s
            local.set 3
            local.get 0
            i32.const 8
            i32.add
            local.tee 0
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 3
          local.get 3
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 0 1 0 1 0 1
          i16x8.max_s
          local.tee 3
          local.get 3
          local.get 3
          i8x16.shuffle 4 5 6 7 0 1 0 1 0 1 0 1 0 1 0 1
          i16x8.max_s
          local.tee 3
          local.get 3
          local.get 3
          i8x16.shuffle 2 3 0 1 0 1 0 1 0 1 0 1 0 1 0 1
          i16x8.max_s
          i16x8.extract_lane_u 0
          local.set 0
          local.get 6
          local.get 9
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 12
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          local.tee 6
          i32.load16_u offset=2
          local.get 6
          i32.load16_u
          i32.sub
          i32.extend16_s
          local.tee 6
          local.get 0
          i32.extend16_s
          local.tee 0
          local.get 0
          local.get 6
          i32.lt_s
          select
          local.set 0
          local.get 7
          i32.const 2
          i32.add
          local.tee 7
          local.get 8
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=11
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 7
        local.get 8
        i32.const 15
        i32.ge_u
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.sub
          i32.const 1
          i32.shr_u
          i32.const 1
          i32.add
          local.tee 9
          i32.const -8
          i32.and
          local.tee 6
          i32.const 1
          i32.shl
          local.set 7
          local.get 0
          i16x8.splat
          local.set 3
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 14
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            local.tee 12
            v128.load align=2
            local.tee 4
            local.get 12
            v128.load offset=16 align=2
            local.tee 5
            i8x16.shuffle 2 3 6 7 10 11 14 15 18 19 22 23 26 27 30 31
            local.get 4
            local.get 5
            i8x16.shuffle 0 1 4 5 8 9 12 13 16 17 20 21 24 25 28 29
            i16x8.sub
            local.get 3
            i16x8.max_s
            local.set 3
            local.get 0
            i32.const 8
            i32.add
            local.tee 0
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 3
          local.get 3
          i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 0 1 0 1 0 1
          i16x8.max_s
          local.tee 3
          local.get 3
          local.get 3
          i8x16.shuffle 4 5 6 7 0 1 0 1 0 1 0 1 0 1 0 1
          i16x8.max_s
          local.tee 3
          local.get 3
          local.get 3
          i8x16.shuffle 2 3 0 1 0 1 0 1 0 1 0 1 0 1 0 1
          i16x8.max_s
          i16x8.extract_lane_u 0
          local.set 0
          local.get 6
          local.get 9
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 14
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          local.tee 6
          i32.load16_u offset=2
          local.get 6
          i32.load16_u
          i32.sub
          i32.extend16_s
          local.tee 6
          local.get 0
          i32.extend16_s
          local.tee 0
          local.get 0
          local.get 6
          i32.lt_s
          select
          local.set 0
          local.get 7
          i32.const 2
          i32.add
          local.tee 7
          local.get 8
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 11
      block (result i32)  ;; label = @2
        local.get 1
        i32.load offset=108
        local.tee 7
        i64.extend_i32_s
        local.get 0
        i64.extend_i32_u
        i64.const 65535
        i64.and
        i64.mul
        local.tee 20
        local.get 20
        i64.const 63
        i64.shr_s
        i64.add
        i64.const 32768
        i64.add
        i64.const 16
        i64.shr_u
        i32.wrap_i64
        i32.const 999
        i32.le_s
        if  ;; label = @3
          local.get 7
          i32.const 3
          i32.shl
          i32.const 125
          i32.div_s
          br 1 (;@2;)
        end
        i32.const 4194304
        local.get 0
        i32.const 65535
        i32.and
        i32.div_u
      end
      i32.store offset=2476
      local.get 11
      local.get 1
      i32.load offset=112
      i32.store offset=2480
      local.get 1
      i32.load offset=116
      local.set 0
      local.get 11
      i64.const 0
      i64.store offset=404 align=4
      local.get 11
      i64.const 0
      i64.store offset=200 align=4
      local.get 11
      local.get 0
      i32.store offset=2488
      local.get 16
      i32.load offset=12
      local.set 7
    end
    local.get 2
    local.get 11
    i32.store
    local.get 16
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 10443
  ;; Public source: psh_globals_destroy | third_party/externals/freetype/src/pshinter/pshinter.c | match: exact
  ;; Initial table slot: 1717
  (func $fn_10443 (type 0) (param i32)
    (local i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=1960
      local.get 0
      i32.const 0
      i32.store offset=1444
      local.get 0
      i32.const 0
      i32.store offset=928
      local.get 0
      i32.const 0
      i32.store offset=412
      local.get 0
      i32.const 0
      i32.store offset=208
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load
      local.set 1
      local.get 0
      if  ;; label = @2
        local.get 1
        local.get 0
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
      end
    end)
  ;; Function 10444
  ;; Public source: t1_hints_open | third_party/externals/freetype/src/pshinter/pshinter.c | match: exact
  ;; Initial table slot: 1716
  (func $fn_10444 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.store offset=76
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 0
    i32.const 0
    i32.store offset=52
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i64.const 1
    i64.store offset=12 align=4
    local.get 0
    i32.const 0
    i32.store offset=4)
  ;; Function 10445
  ;; Initial table slot: 1714
  (func $fn_10445 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 2
    i32.load
    local.tee 3
    i32.const 31
    i32.shr_s
    local.get 3
    i32.add
    i32.const 32768
    i32.add
    i32.const -65536
    i32.and
    local.set 3
    local.get 2
    i32.load offset=4
    local.tee 2
    i32.const 31
    i32.shr_s
    local.get 2
    i32.add
    i32.const 32768
    i32.add
    i32.const -65536
    i32.and
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.const 0
      i32.ne
      i32.const 36
      i32.mul
      i32.add
      i32.const 16
      i32.add
      local.get 3
      i32.const 16
      i32.shr_s
      local.get 2
      i32.const 16
      i32.shr_s
      local.get 0
      i32.load
      i32.const 0
      call $fn_2079
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store offset=4
    end)
  ;; Function 10446
  ;; Initial table slot: 1713
  (func $fn_10446 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      br_if 0 (;@1;)
      i32.const 6
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 0
        i32.ne
        i32.const 36
        i32.mul
        i32.add
        i32.const 16
        i32.add
        local.tee 6
        local.get 2
        i32.load
        local.tee 1
        i32.const 31
        i32.shr_s
        local.get 1
        i32.add
        i32.const 32768
        i32.add
        i32.const -65536
        i32.and
        i32.const 16
        i32.shr_s
        local.get 2
        i32.load offset=4
        local.tee 1
        i32.const 31
        i32.shr_s
        local.get 1
        i32.add
        i32.const 32768
        i32.add
        i32.const -65536
        i32.and
        i32.const 16
        i32.shr_s
        local.get 0
        i32.load
        local.tee 10
        local.get 3
        call $fn_2079
        local.tee 4
        br_if 0 (;@2;)
        local.get 6
        local.get 2
        i32.load offset=8
        local.tee 1
        i32.const 31
        i32.shr_s
        local.get 1
        i32.add
        i32.const 32768
        i32.add
        i32.const -65536
        i32.and
        i32.const 16
        i32.shr_s
        local.get 2
        i32.load offset=12
        local.tee 1
        i32.const 31
        i32.shr_s
        local.get 1
        i32.add
        i32.const 32768
        i32.add
        i32.const -65536
        i32.and
        i32.const 16
        i32.shr_s
        local.get 10
        local.get 3
        i32.const 4
        i32.add
        call $fn_2079
        local.tee 4
        br_if 0 (;@2;)
        local.get 6
        local.get 2
        i32.load offset=16
        local.tee 1
        i32.const 31
        i32.shr_s
        local.get 1
        i32.add
        i32.const 32768
        i32.add
        i32.const -65536
        i32.and
        i32.const 16
        i32.shr_s
        local.get 2
        i32.load offset=20
        local.tee 1
        i32.const 31
        i32.shr_s
        local.get 1
        i32.add
        i32.const 32768
        i32.add
        i32.const -65536
        i32.and
        i32.const 16
        i32.shr_s
        local.get 10
        local.get 3
        i32.const 8
        i32.add
        call $fn_2079
        local.tee 4
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=8
        local.set 7
        local.get 3
        i32.load offset=4
        local.set 8
        local.get 3
        i32.load
        local.set 9
        block  ;; label = @3
          local.get 6
          i32.load offset=24
          local.tee 1
          if  ;; label = @4
            local.get 7
            i32.const 3
            i32.shr_u
            local.set 11
            local.get 8
            i32.const 3
            i32.shr_u
            local.set 12
            local.get 9
            i32.const 3
            i32.shr_u
            local.set 13
            i32.const 128
            local.get 7
            i32.const 7
            i32.and
            i32.shr_u
            local.set 14
            i32.const 128
            local.get 8
            i32.const 7
            i32.and
            i32.shr_u
            local.set 15
            i32.const 128
            local.get 9
            i32.const 7
            i32.and
            i32.shr_u
            local.set 16
            local.get 6
            i32.load offset=32
            local.set 2
            local.get 1
            local.set 5
            loop  ;; label = @5
              local.get 2
              i32.load
              local.tee 4
              local.get 9
              i32.gt_u
              if  ;; label = @6
                local.get 16
                local.get 2
                i32.load offset=8
                local.get 13
                i32.add
                i32.load8_u
                i32.and
                br_if 3 (;@3;)
              end
              local.get 4
              local.get 8
              i32.gt_u
              if  ;; label = @6
                local.get 15
                local.get 2
                i32.load offset=8
                local.get 12
                i32.add
                i32.load8_u
                i32.and
                br_if 3 (;@3;)
              end
              local.get 4
              local.get 7
              i32.gt_u
              if  ;; label = @6
                local.get 14
                local.get 2
                i32.load offset=8
                local.get 11
                i32.add
                i32.load8_u
                i32.and
                br_if 3 (;@3;)
              end
              local.get 2
              i32.const 16
              i32.add
              local.set 2
              local.get 5
              i32.const 1
              i32.sub
              local.tee 5
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 1
            i32.const 1
            i32.add
            local.tee 5
            local.get 6
            i32.load offset=28
            local.tee 2
            i32.le_u
            if  ;; label = @5
              local.get 6
              i32.load offset=32
              local.set 2
              br 1 (;@4;)
            end
            local.get 3
            i32.const 0
            i32.store offset=12
            local.get 6
            local.get 10
            i32.const 16
            local.get 2
            local.get 1
            i32.const -8
            i32.and
            i32.const 8
            i32.add
            local.tee 1
            local.get 6
            i32.load offset=32
            local.get 3
            i32.const 12
            i32.add
            call $fn_365
            local.tee 2
            i32.store offset=32
            local.get 3
            i32.load offset=12
            local.tee 4
            br_if 2 (;@2;)
            local.get 6
            local.get 1
            i32.store offset=28
          end
          i32.const 0
          local.set 4
          local.get 2
          local.get 5
          i32.const 4
          i32.shl
          i32.add
          local.tee 1
          i32.const 4
          i32.sub
          i32.const 0
          i32.store
          local.get 1
          i32.const 16
          i32.sub
          local.tee 2
          i32.const 0
          i32.store
          local.get 1
          i32.const 12
          i32.sub
          i32.load
          local.tee 11
          if  ;; label = @4
            local.get 11
            i32.const 3
            i32.shr_u
            local.tee 4
            if  ;; label = @5
              local.get 1
              i32.const 8
              i32.sub
              i32.load
              i32.const 0
              local.get 4
              memory.fill
            end
            local.get 2
            i32.load
            local.set 4
          end
          local.get 6
          local.get 5
          i32.store offset=24
        end
        local.get 4
        local.get 9
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.set 1
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 9
          i32.const 8
          i32.add
          i32.const 3
          i32.shr_u
          local.tee 5
          local.get 1
          i32.const 3
          i32.shr_u
          local.tee 1
          i32.gt_u
          if  ;; label = @4
            local.get 2
            local.get 10
            i32.const 1
            local.get 1
            local.get 5
            i32.const 7
            i32.add
            i32.const 1073741816
            i32.and
            local.tee 1
            local.get 2
            i32.load offset=8
            local.get 3
            i32.const 12
            i32.add
            call $fn_365
            i32.store offset=8
            local.get 3
            i32.load offset=12
            local.tee 4
            br_if 2 (;@2;)
            local.get 2
            local.get 1
            i32.const 3
            i32.shl
            i32.store offset=4
          end
          local.get 2
          local.get 9
          i32.const 1
          i32.add
          i32.store
        end
        local.get 2
        i32.load offset=8
        local.get 9
        i32.const 3
        i32.shr_u
        i32.add
        local.tee 1
        local.get 1
        i32.load8_u
        i32.const 128
        local.get 9
        i32.const 7
        i32.and
        i32.shr_u
        i32.or
        i32.store8
        local.get 2
        i32.load
        local.get 8
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.set 1
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 8
          i32.const 8
          i32.add
          i32.const 3
          i32.shr_u
          local.tee 5
          local.get 1
          i32.const 3
          i32.shr_u
          local.tee 1
          i32.gt_u
          if  ;; label = @4
            local.get 2
            local.get 10
            i32.const 1
            local.get 1
            local.get 5
            i32.const 7
            i32.add
            i32.const 1073741816
            i32.and
            local.tee 1
            local.get 2
            i32.load offset=8
            local.get 3
            i32.const 12
            i32.add
            call $fn_365
            i32.store offset=8
            local.get 3
            i32.load offset=12
            local.tee 4
            br_if 2 (;@2;)
            local.get 2
            local.get 1
            i32.const 3
            i32.shl
            i32.store offset=4
          end
          local.get 2
          local.get 8
          i32.const 1
          i32.add
          i32.store
        end
        local.get 2
        i32.load offset=8
        local.get 8
        i32.const 3
        i32.shr_u
        i32.add
        local.tee 1
        local.get 1
        i32.load8_u
        i32.const 128
        local.get 8
        i32.const 7
        i32.and
        i32.shr_u
        i32.or
        i32.store8
        local.get 2
        i32.load
        local.get 7
        i32.le_u
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.set 1
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 7
          i32.const 8
          i32.add
          i32.const 3
          i32.shr_u
          local.tee 5
          local.get 1
          i32.const 3
          i32.shr_u
          local.tee 1
          i32.gt_u
          if  ;; label = @4
            local.get 2
            local.get 10
            i32.const 1
            local.get 1
            local.get 5
            i32.const 7
            i32.add
            i32.const 1073741816
            i32.and
            local.tee 1
            local.get 2
            i32.load offset=8
            local.get 3
            i32.const 12
            i32.add
            call $fn_365
            i32.store offset=8
            local.get 3
            i32.load offset=12
            local.tee 4
            br_if 2 (;@2;)
            local.get 2
            local.get 1
            i32.const 3
            i32.shl
            i32.store offset=4
          end
          local.get 2
          local.get 7
          i32.const 1
          i32.add
          i32.store
        end
        local.get 2
        i32.load offset=8
        local.get 7
        i32.const 3
        i32.shr_u
        i32.add
        local.tee 0
        local.get 0
        i32.load8_u
        i32.const 128
        local.get 7
        i32.const 7
        i32.and
        i32.shr_u
        i32.or
        i32.store8
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      i32.store offset=4
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10447
  ;; Public source: ps_hints_t1reset | third_party/externals/freetype/src/pshinter/pshinter.c | match: exact
  ;; Initial table slot: 1712
  (func $fn_10447 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      br_if 0 (;@1;)
      i32.const 6
      local.set 2
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.set 6
        local.get 0
        i32.load offset=28
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=36
          local.get 2
          i32.const 4
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.get 1
          i32.store
        end
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.add
          local.tee 5
          local.get 0
          i32.load offset=32
          local.tee 3
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load offset=36
            local.set 3
            br 1 (;@3;)
          end
          local.get 4
          i32.const 0
          i32.store offset=8
          local.get 0
          local.get 6
          i32.const 16
          local.get 3
          local.get 2
          i32.const -8
          i32.and
          i32.const 8
          i32.add
          local.tee 7
          local.get 0
          i32.load offset=36
          local.get 4
          i32.const 8
          i32.add
          call $fn_365
          local.tee 3
          i32.store offset=36
          local.get 4
          i32.load offset=8
          local.tee 2
          br_if 1 (;@2;)
          local.get 0
          local.get 7
          i32.store offset=32
        end
        local.get 3
        local.get 5
        i32.const 4
        i32.shl
        i32.add
        local.tee 2
        i32.const 4
        i32.sub
        i32.const 0
        i32.store
        local.get 2
        i32.const 16
        i32.sub
        i32.const 0
        i32.store
        block  ;; label = @3
          local.get 2
          i32.const 12
          i32.sub
          i32.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 3
          i32.shr_u
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 8
          i32.sub
          i32.load
          i32.const 0
          local.get 3
          memory.fill
        end
        local.get 0
        local.get 5
        i32.store offset=28
        local.get 0
        i32.load offset=64
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          local.get 2
          i32.const 4
          i32.shl
          i32.add
          i32.const 4
          i32.sub
          local.get 1
          i32.store
        end
        block  ;; label = @3
          local.get 2
          i32.const 1
          i32.add
          local.tee 5
          local.get 0
          i32.load offset=68
          local.tee 1
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.load offset=72
            local.set 1
            br 1 (;@3;)
          end
          local.get 4
          i32.const 0
          i32.store offset=12
          local.get 0
          local.get 6
          i32.const 16
          local.get 1
          local.get 2
          i32.const -8
          i32.and
          i32.const 8
          i32.add
          local.tee 6
          local.get 0
          i32.load offset=72
          local.get 4
          i32.const 12
          i32.add
          call $fn_365
          local.tee 1
          i32.store offset=72
          local.get 4
          i32.load offset=12
          local.tee 2
          br_if 1 (;@2;)
          local.get 0
          local.get 6
          i32.store offset=68
        end
        local.get 1
        local.get 5
        i32.const 4
        i32.shl
        i32.add
        local.tee 1
        i32.const 4
        i32.sub
        i32.const 0
        i32.store
        local.get 1
        i32.const 16
        i32.sub
        i32.const 0
        i32.store
        block  ;; label = @3
          local.get 1
          i32.const 12
          i32.sub
          i32.load
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 3
          i32.shr_u
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 8
          i32.sub
          i32.load
          i32.const 0
          local.get 2
          memory.fill
        end
        local.get 0
        local.get 5
        i32.store offset=64
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store offset=4
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10448
  ;; Initial table slot: 1729
  (func $fn_10448 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.set 1
    local.get 0
    i32.const 16
    i32.add
    i32.const 0
    i32.const 84
    memory.fill
    local.get 0
    i32.const 1711
    i32.store offset=136
    local.get 0
    i32.const 1712
    i32.store offset=132
    local.get 0
    i32.const 1713
    i32.store offset=128
    local.get 0
    i32.const 1714
    i32.store offset=124
    local.get 0
    i32.const 1715
    i32.store offset=120
    local.get 0
    i32.const 1716
    i32.store offset=116
    local.get 0
    i32.const 1717
    i32.store offset=108
    local.get 0
    i32.const 1718
    i32.store offset=104
    local.get 0
    i32.const 1719
    i32.store offset=100
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0
    i32.const 1720
    i32.store offset=164
    local.get 0
    i32.const 1721
    i32.store offset=160
    local.get 0
    i32.const 1722
    i32.store offset=156
    local.get 0
    i32.const 1723
    i32.store offset=152
    local.get 0
    i32.const 1724
    i32.store offset=148
    local.get 0
    i32.const 1725
    i32.store offset=144
    local.get 0
    local.get 0
    i32.const 12
    i32.add
    local.tee 1
    i32.store offset=112
    local.get 0
    local.get 1
    i32.store offset=140
    i32.const 0)
  ;; Function 10449
  ;; Public source: ps_get_standard_strings | third_party/externals/freetype/src/psnames/psnames.c | match: exact
  ;; Initial table slot: 1709
  (func $fn_10449 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 390
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 1
      i32.shl
      i32.const 165696
      i32.add
      i32.load16_s
      i32.const 161472
      i32.add
    else
      i32.const 0
    end)
  ;; Function 10450
  ;; Public source: ps_get_macintosh_name | third_party/externals/freetype/src/psnames/psnames.c | match: exact
  ;; Initial table slot: 1708
  (func $fn_10450 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 0
    local.get 0
    i32.const 257
    i32.le_u
    select
    i32.const 1
    i32.shl
    i32.const 165168
    i32.add
    i32.load16_s
    i32.const 161472
    i32.add)
  ;; Function 10451
  ;; Initial table slot: 1710
  (func $fn_10451 (type 3) (param i32 i32) (result i32)
    i32.const 922496
    local.get 1
    call $fn_2096)
  ;; Function 10452
  ;; Public source: t1_make_subfont | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1707
  (func $fn_10452 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 0
    i32.const 648
    memory.fill
    global.get 0
    i32.const 16
    i32.sub
    local.set 8
    local.get 2
    local.get 1
    i32.load8_u offset=8
    local.tee 4
    i32.store8 offset=184
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 188
      i32.add
      local.set 6
      local.get 1
      i32.const 12
      i32.add
      local.set 7
      local.get 4
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 252
        i32.and
        local.set 3
        loop  ;; label = @3
          local.get 6
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          v128.load16x4_u align=2
          i32.const 16
          i32x4.shl
          v128.store align=4
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 6
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.const 16
        i32.shl
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    local.get 1
    i32.load8_u offset=9
    local.tee 4
    i32.store8 offset=185
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 244
      i32.add
      local.set 6
      local.get 1
      i32.const 40
      i32.add
      local.set 7
      i32.const 0
      local.set 3
      local.get 4
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 252
        i32.and
        local.set 3
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 6
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          v128.load16x4_u align=2
          i32.const 16
          i32x4.shl
          v128.store align=4
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 6
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.const 16
        i32.shl
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    local.get 1
    i32.load8_u offset=10
    local.tee 4
    i32.store8 offset=186
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 284
      i32.add
      local.set 6
      local.get 1
      i32.const 60
      i32.add
      local.set 7
      i32.const 0
      local.set 3
      local.get 4
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 252
        i32.and
        local.set 3
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 6
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          v128.load16x4_u align=2
          i32.const 16
          i32x4.shl
          v128.store align=4
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 6
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.const 16
        i32.shl
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    local.get 1
    i32.load8_u offset=11
    local.tee 4
    i32.store8 offset=187
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 340
      i32.add
      local.set 6
      local.get 1
      i32.const 88
      i32.add
      local.set 7
      i32.const 0
      local.set 3
      local.get 4
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 252
        i32.and
        local.set 3
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 6
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          v128.load16x4_u align=2
          i32.const 16
          i32x4.shl
          v128.store align=4
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 6
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.const 16
        i32.shl
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    local.get 1
    i32.load offset=108
    i32.store offset=380
    local.get 2
    local.get 1
    i32.load offset=112
    i32.store offset=384
    local.get 2
    local.get 1
    i32.load offset=116
    i32.store offset=388
    local.get 2
    local.get 1
    i32.load16_u offset=120
    i32.store offset=392
    local.get 2
    local.get 1
    i32.load16_u offset=122
    i32.store offset=396
    local.get 2
    local.get 1
    i32.load8_u offset=124
    local.tee 4
    i32.store8 offset=400
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 404
      i32.add
      local.set 6
      local.get 1
      i32.const 128
      i32.add
      local.set 7
      i32.const 0
      local.set 3
      local.get 4
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 252
        i32.and
        local.set 3
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 6
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          v128.load16x4_s align=2
          v128.store align=4
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 6
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.load16_s
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    local.get 1
    i32.load8_u offset=125
    local.tee 4
    i32.store8 offset=401
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 456
      i32.add
      local.set 6
      local.get 1
      i32.const 154
      i32.add
      local.set 7
      i32.const 0
      local.set 3
      local.get 4
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 252
        i32.and
        local.set 3
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 6
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          v128.load16x4_s align=2
          v128.store align=4
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 4
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 6
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 7
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        i32.load16_s
        i32.store
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    local.get 1
    i32.load8_u offset=126
    i32.store8 offset=508
    local.get 2
    local.get 1
    i32.load offset=4
    i32.store offset=516
    local.get 2
    local.get 1
    i32.load offset=184
    i32.store offset=520
    local.get 2
    local.get 1
    i32.load offset=180
    i32.store offset=524
    local.get 2
    local.get 2
    i32.store offset=548
    block  ;; label = @1
      local.get 0
      i32.load offset=128
      local.tee 0
      i32.load offset=60
      local.tee 3
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.store offset=644
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        i32.const 13
        i32.shl
        local.get 3
        i32.xor
        local.tee 1
        i32.const 17
        i32.shr_u
        local.get 1
        i32.xor
        local.tee 1
        i32.const 5
        i32.shl
        local.get 1
        i32.xor
        local.tee 3
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 3
      i32.store offset=60
      return
    end
    local.get 2
    i32.const 29572
    local.get 8
    i32.const 4
    i32.add
    local.get 8
    i32.const 8
    i32.add
    local.get 8
    i32.const 12
    i32.add
    i32.xor
    i32.xor
    local.tee 0
    i32.const 10
    i32.shr_u
    local.get 0
    i32.const 20
    i32.shr_u
    i32.xor
    local.tee 1
    local.get 0
    i32.xor
    local.get 0
    local.get 1
    i32.eq
    select
    i32.store offset=644)
  ;; Function 10453
  ;; Initial table slot: 1706
  (func $fn_10453 (type 4) (param i32 i32 i32)
    (local i32 i32 v128)
    local.get 0
    i32.const 0
    i32.const 656
    memory.fill
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 0
    i64.const 0
    i64.store offset=48 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    local.get 1
    i32.load
    i32.store
    local.get 0
    local.get 1
    i32.load offset=4
    i32.store offset=4
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=8
    local.get 0
    local.get 1
    i32.load offset=12
    i32.store offset=12
    local.get 0
    local.get 1
    i32.load offset=16
    i32.store offset=16
    local.get 1
    i32.load offset=20
    local.set 3
    local.get 0
    local.get 1
    i32.const 48
    i32.add
    i32.store offset=40
    local.get 0
    local.get 1
    i32.const 40
    i32.add
    i32.store offset=36
    local.get 0
    local.get 1
    i32.const 32
    i32.add
    i32.store offset=32
    local.get 0
    local.get 1
    i32.const 28
    i32.add
    i32.store offset=28
    local.get 0
    local.get 1
    i32.const 24
    i32.add
    i32.store offset=24
    local.get 0
    local.get 3
    i32.store offset=20
    local.get 2
    if  ;; label = @1
      local.get 1
      i32.load16_u offset=68 align=1
      local.set 3
      local.get 1
      i32.load8_u offset=70
      local.set 4
      local.get 0
      local.get 1
      i32.const 1508
      i32.add
      i32.store offset=540
      local.get 0
      local.get 2
      i32.store8 offset=48
      local.get 0
      local.get 4
      i32.store8 offset=47
      local.get 0
      local.get 3
      i32.store16 offset=45 align=1
      local.get 0
      i32.const 921760
      i64.load
      i64.store offset=52 align=4
      local.get 0
      local.get 1
      i32.load offset=1348
      i32.store offset=604
      local.get 0
      local.get 1
      i32.load offset=1352
      i32.store offset=584
      local.get 0
      local.get 1
      i32.load offset=1356
      i32.store offset=580
      local.get 0
      local.get 1
      i32.load offset=1472
      i32.store offset=588
      local.get 0
      local.get 1
      i32.load offset=1468
      i32.store offset=644
      local.get 0
      local.get 1
      i32.load offset=1364
      i32.store offset=556
      local.get 0
      local.get 1
      i32.load offset=1368
      i32.store offset=572
      local.get 0
      local.get 1
      i32.load offset=1372
      i32.store offset=612
      local.get 0
      local.get 1
      i32.load offset=1376
      i32.store offset=616
      local.get 0
      local.get 1
      i32.load offset=1496
      i32.store offset=648
      local.get 0
      local.get 1
      i32.load offset=1500
      i32.store offset=652
      local.get 0
      local.get 1
      i32.load offset=1360
      i32.store offset=608
      return
    end
    local.get 1
    i32.load offset=64
    local.set 2
    local.get 0
    i32.const 0
    i32.store8 offset=48
    local.get 0
    local.get 2
    i32.store offset=44
    local.get 0
    i32.const 921760
    i64.load
    i64.store offset=52 align=4
    local.get 0
    local.get 1
    i32.load offset=108
    local.tee 2
    i32.store offset=532
    local.get 0
    local.get 2
    i32.const 3100
    i32.add
    i32.store offset=540
    local.get 0
    local.get 1
    i32.load offset=768
    i32.store offset=536
    local.get 0
    local.get 1
    i32.load offset=748
    i32.store offset=576
    local.get 0
    local.get 1
    i32.load offset=744
    i32.store offset=572
    local.get 1
    v128.load offset=728 align=4
    local.set 5
    local.get 0
    local.get 1
    i32.const 584
    i32.add
    i32.store offset=544
    local.get 0
    local.get 5
    v128.store offset=556 align=4
    local.get 0
    local.get 1
    i32.load8_u offset=593
    i32.store8 offset=548
    local.get 0
    local.get 1
    i32.load offset=760
    i32.store offset=588
    local.get 0
    local.get 1
    i32.load offset=772
    i32.store offset=596
    local.get 0
    local.get 1
    i32.load offset=776
    i32.store offset=600)
  ;; Function 10454
  ;; Public source: cff_random | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1705
  (func $fn_10454 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 13
    i32.shl
    local.get 0
    i32.xor
    local.tee 0
    i32.const 17
    i32.shr_u
    local.get 0
    i32.xor
    local.tee 0
    i32.const 5
    i32.shl
    local.get 0
    i32.xor)
  ;; Function 10455
  ;; Initial table slot: 1704
  (func $fn_10455 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 0
      local.get 1
      i32.add
      i32.const 0
      local.get 0
      select
      local.tee 3
      i32.ge_u
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      local.get 0
      i32.sub
      local.tee 3
      local.get 1
      local.get 3
      i32.lt_u
      select
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 1
      local.get 3
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.add
        local.set 7
        local.get 3
        i32.const -2
        i32.and
        local.set 8
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.add
          local.tee 4
          local.get 4
          i32.load8_u
          local.tee 4
          local.get 2
          i32.const 8
          i32.shr_u
          i32.xor
          i32.store8
          local.get 1
          local.get 7
          i32.add
          local.tee 5
          local.get 5
          i32.load8_u
          local.tee 5
          local.get 2
          local.get 4
          i32.add
          i32.const 52845
          i32.mul
          i32.const 22719
          i32.add
          local.tee 2
          i32.const 8
          i32.shr_u
          i32.xor
          i32.store8
          local.get 2
          local.get 5
          i32.add
          i32.const 52845
          i32.mul
          i32.const 22719
          i32.add
          local.set 2
          local.get 1
          i32.const 2
          i32.add
          local.set 1
          local.get 6
          i32.const 2
          i32.add
          local.tee 6
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.add
      local.tee 0
      local.get 0
      i32.load8_u
      local.get 2
      i32.const 8
      i32.shr_u
      i32.xor
      i32.store8
    end)
  ;; Function 10456
  ;; Initial table slot: 1693
  (func $fn_10456 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=488
    i32.load offset=12
    call_indirect (type 3))
  ;; Function 10457
  ;; Initial table slot: 1692
  (func $fn_10457 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=488
    i32.load offset=8
    call_indirect (type 3))
  ;; Function 10458
  ;; Initial table slot: 1646
  (func $fn_10458 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=424
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    i32.load)
  ;; Function 10459
  ;; Initial table slot: 1690
  (func $fn_10459 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 1
    i32.load offset=488
    i32.load offset=4
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const 7
      return
    end
    local.get 1
    i32.load offset=100
    local.get 0
    local.get 1
    i32.load offset=420
    i32.const 1646
    i32.const 0
    local.get 1
    local.get 2
    call_indirect (type 12))
  ;; Function 10460
  ;; Public source: t1_cmap_custom_char_next | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1689
  (func $fn_10460 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load
      i32.const 1
      i32.add
      local.tee 2
      local.get 0
      i32.load offset=16
      local.tee 3
      local.get 2
      local.get 3
      i32.gt_u
      select
      local.tee 2
      local.get 0
      i32.load offset=20
      local.get 3
      i32.add
      local.tee 3
      i32.lt_u
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        local.set 4
        loop  ;; label = @3
          local.get 4
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.tee 0
          br_if 2 (;@1;)
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 0
      i32.const 0
      local.set 2
    end
    local.get 1
    local.get 2
    i32.store
    local.get 0)
  ;; Function 10461
  ;; Public source: t1_cmap_custom_char_index | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1688
  (func $fn_10461 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=16
      local.tee 3
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=20
      local.get 3
      i32.add
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.set 2
    end
    local.get 2)
  ;; Function 10462
  ;; Initial table slot: 1687
  (func $fn_10462 (type 0) (param i32)
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    local.get 0
    i32.const 0
    i32.store offset=24)
  ;; Function 10463
  ;; Public source: t1_cmap_custom_init | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1686
  (func $fn_10463 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load
    local.tee 1
    i32.load offset=376
    local.tee 2
    i32.store offset=16
    local.get 0
    local.get 1
    i32.load offset=380
    local.get 2
    i32.sub
    i32.store offset=20
    local.get 0
    local.get 1
    i32.load offset=384
    i32.store offset=24
    i32.const 0)
  ;; Function 10464
  ;; Public source: t1_cmap_expert_init | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1685
  (func $fn_10464 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 1
    i32.load offset=488
    local.set 2
    local.get 0
    local.get 1
    i32.load offset=420
    i32.store offset=24
    local.get 0
    local.get 1
    i32.load offset=424
    i32.store offset=28
    local.get 0
    local.get 2
    i32.load offset=20
    i32.store offset=20
    local.get 0
    local.get 2
    i32.load offset=28
    i32.store offset=16
    i32.const 0)
  ;; Function 10465
  ;; Public source: t1_cmap_std_char_next | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1684
  (func $fn_10465 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.set 3
    loop  ;; label = @1
      local.get 3
      i32.const 1
      i32.add
      local.tee 3
      i32.const 255
      i32.gt_u
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=16
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.get 0
      i32.load offset=20
      call_indirect (type 1)
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 6
        if  ;; label = @3
          local.get 0
          i32.load offset=28
          local.set 7
          i32.const 0
          local.set 2
          loop  ;; label = @4
            block  ;; label = @5
              local.get 7
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load8_u
              local.get 4
              i32.load8_u
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              local.get 4
              call $fn_235
              i32.eqz
              br_if 3 (;@2;)
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 2
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
    end
    local.get 1
    local.get 3
    i32.store
    local.get 2)
  ;; Function 10466
  ;; Public source: t1_cmap_std_char_index | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1683
  (func $fn_10466 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 255
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.get 0
      i32.load offset=20
      call_indirect (type 1)
      local.set 1
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u
          local.get 1
          i32.load8_u
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          call $fn_235
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 10467
  ;; Initial table slot: 1682
  (func $fn_10467 (type 0) (param i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4)
  ;; Function 10468
  ;; Public source: t1_cmap_standard_init | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1681
  (func $fn_10468 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 1
    i32.load offset=488
    local.set 2
    local.get 0
    local.get 1
    i32.load offset=420
    i32.store offset=24
    local.get 0
    local.get 1
    i32.load offset=424
    i32.store offset=28
    local.get 0
    local.get 2
    i32.load offset=20
    i32.store offset=20
    local.get 0
    local.get 2
    i32.load offset=24
    i32.store offset=16
    i32.const 0)
  ;; Function 10469
  ;; Public source: cff_decoder_prepare | third_party/externals/freetype/src/psaux/psaux.c | match: likely
  ;; Initial table slot: 1703
  (func $fn_10469 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.load offset=752
        local.tee 3
        i32.load offset=2020
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 1372
          i32.add
          local.set 3
          br 1 (;@2;)
        end
        local.get 3
        i32.const 3048
        i32.add
        local.get 2
        local.get 3
        i32.load offset=3084
        i32.load offset=8
        call_indirect (type 3)
        local.set 4
        i32.const 3
        local.set 2
        local.get 3
        i32.load offset=2020
        local.get 4
        i32.le_u
        br_if 1 (;@1;)
        local.get 3
        local.get 4
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        i32.load offset=2024
        local.set 3
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        local.get 1
        i32.load offset=40
        i32.load
        i32.add
        i32.load offset=4
        i32.store offset=72
      end
      local.get 0
      local.get 3
      i32.load offset=616
      local.tee 4
      i32.store offset=728
      local.get 0
      local.get 3
      i32.load offset=640
      i32.store offset=744
      i32.const 0
      local.set 2
      local.get 0
      block (result i32)  ;; label = @2
        i32.const 0
        local.get 0
        i32.load offset=108
        i32.load offset=1412
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        drop
        i32.const 107
        local.get 4
        i32.const 1240
        i32.lt_u
        br_if 0 (;@2;)
        drop
        i32.const 1131
        i32.const 32768
        local.get 4
        i32.const 33900
        i32.lt_u
        select
      end
      i32.store offset=736
      local.get 0
      local.get 3
      i32.load offset=536
      i32.store offset=584
      local.get 3
      i32.load offset=540
      local.set 1
      local.get 0
      local.get 3
      i32.store offset=768
      local.get 0
      local.get 1
      i32.store offset=588
    end
    local.get 2)
  ;; Function 10470
  ;; Public source: cff_decoder_init | third_party/externals/freetype/src/psaux/psaux.c | match: close
  ;; Initial table slot: 1702
  (func $fn_10470 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32)
    local.get 1
    i32.load offset=752
    local.set 8
    local.get 0
    i32.const 0
    i32.const 780
    memory.fill
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 1
    i32.store8 offset=65
    local.get 0
    local.get 1
    i32.load offset=100
    i32.store
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.load offset=156
      i32.load
      local.tee 1
      i32.store offset=12
      local.get 0
      local.get 1
      i32.const 56
      i32.add
      i32.store offset=20
      local.get 0
      local.get 1
      i32.const 20
      i32.add
      i32.store offset=16
      local.get 1
      call $fn_1555
      local.get 0
      i64.const 0
      i64.store offset=68 align=4
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=40
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load
      i32.store offset=72
      local.get 0
      local.get 3
      i32.load offset=156
      i32.load offset=36
      i32.store offset=68
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 0
    local.get 8
    i32.store offset=108
    local.get 0
    i64.const 0
    i64.store offset=40 align=4
    local.get 0
    i32.const 922004
    v128.load align=4
    v128.store offset=76 align=4
    local.get 0
    i32.const 922020
    v128.load align=4
    v128.store offset=92 align=4
    local.get 0
    local.get 8
    i32.load offset=120
    local.tee 1
    i32.store offset=732
    local.get 0
    local.get 8
    i32.load offset=1352
    i32.store offset=748
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 8
      i32.load offset=1412
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      drop
      i32.const 107
      local.get 1
      i32.const 1240
      i32.lt_u
      br_if 0 (;@1;)
      drop
      i32.const 1131
      i32.const 32768
      local.get 1
      i32.const 33900
      i32.lt_u
      select
    end
    local.set 1
    local.get 0
    local.get 7
    i32.store offset=776
    local.get 0
    local.get 6
    i32.store offset=772
    local.get 0
    local.get 5
    i32.store offset=760
    local.get 0
    local.get 1
    i32.store offset=740)
  ;; Function 10471
  ;; Public source: cff_builder_start_point | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1700
  (func $fn_10471 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=64
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=64
      local.get 0
      i32.load offset=20
      local.tee 4
      block (result i32)  ;; label = @2
        local.get 0
        i32.load8_u offset=65
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 3
          i32.load16_u offset=56
          local.get 3
          i32.load16_u offset=20
          i32.add
          local.get 3
          i32.load offset=8
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.const 1
            call $fn_727
            local.tee 3
            br_if 3 (;@1;)
          end
          i32.const 1
          local.get 4
          i32.load16_u
          local.tee 3
          i32.eqz
          br_if 1 (;@2;)
          drop
          local.get 4
          i32.load offset=12
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.const 2
          i32.sub
          local.get 4
          i32.load16_u offset=2
          i32.const 1
          i32.sub
          i32.store16
        end
        local.get 4
        i32.load16_u
        i32.const 1
        i32.add
      end
      i32.store16
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.load16_u offset=22
      local.get 3
      i32.load16_u offset=58
      i32.add
      i32.const 1
      i32.add
      local.get 3
      i32.load offset=4
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.const 0
        call $fn_727
        local.tee 3
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
      local.set 3
      local.get 0
      i32.load8_u offset=65
      if  ;; label = @2
        local.get 3
        i32.load offset=8
        local.get 3
        i32.load offset=4
        local.get 3
        i32.load16_u offset=2
        local.tee 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 5
        local.get 2
        i32.const 10
        i32.shr_s
        i32.store offset=4
        local.get 5
        local.get 1
        i32.const 10
        i32.shr_s
        i32.store
        local.get 4
        i32.add
        i32.const 1
        i32.store8
      end
      local.get 3
      local.get 3
      i32.load16_u offset=2
      i32.const 1
      i32.add
      i32.store16 offset=2
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 10472
  ;; Public source: cff_builder_add_contour | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1699
  (func $fn_10472 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load8_u offset=65
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 0
          i32.load16_u offset=56
          local.get 0
          i32.load16_u offset=20
          i32.add
          local.get 0
          i32.load offset=8
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.const 1
            call $fn_727
            local.tee 0
            br_if 3 (;@1;)
          end
          i32.const 1
          local.get 1
          i32.load16_u
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          drop
          local.get 1
          i32.load offset=12
          local.get 0
          i32.const 1
          i32.shl
          i32.add
          i32.const 2
          i32.sub
          local.get 1
          i32.load16_u offset=2
          i32.const 1
          i32.sub
          i32.store16
        end
        local.get 1
        i32.load16_u
        i32.const 1
        i32.add
      end
      i32.store16
      i32.const 0
      local.set 0
    end
    local.get 0)
  ;; Function 10473
  ;; Public source: cff_builder_add_point1 | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1698
  (func $fn_10473 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.load16_u offset=22
      local.get 3
      i32.load16_u offset=58
      i32.add
      i32.const 1
      i32.add
      local.get 3
      i32.load offset=4
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.const 0
        call $fn_727
        local.tee 3
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
      local.set 3
      local.get 0
      i32.load8_u offset=65
      if  ;; label = @2
        local.get 3
        i32.load offset=8
        local.get 3
        i32.load offset=4
        local.get 3
        i32.load16_u offset=2
        local.tee 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 5
        local.get 2
        i32.const 10
        i32.shr_s
        i32.store offset=4
        local.get 5
        local.get 1
        i32.const 10
        i32.shr_s
        i32.store
        local.get 4
        i32.add
        i32.const 1
        i32.store8
      end
      local.get 3
      local.get 3
      i32.load16_u offset=2
      i32.const 1
      i32.add
      i32.store16 offset=2
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 10474
  ;; Public source: cff_builder_add_point | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1697
  (func $fn_10474 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=20
    local.set 4
    local.get 0
    i32.load8_u offset=65
    if  ;; label = @1
      local.get 4
      i32.load offset=8
      local.get 4
      i32.load offset=4
      local.get 4
      i32.load16_u offset=2
      local.tee 5
      i32.const 3
      i32.shl
      i32.add
      local.tee 6
      local.get 2
      i32.const 10
      i32.shr_s
      i32.store offset=4
      local.get 6
      local.get 1
      i32.const 10
      i32.shr_s
      i32.store
      local.get 5
      i32.add
      i32.const 1
      i32.const 2
      local.get 3
      select
      i32.store8
    end
    local.get 4
    local.get 4
    i32.load16_u offset=2
    i32.const 1
    i32.add
    i32.store16 offset=2)
  ;; Function 10475
  ;; Public source: cff_builder_init | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1694
  (func $fn_10475 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 256
    i32.store16 offset=64
    local.get 0
    local.get 1
    i32.load offset=100
    i32.store
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.load offset=156
      i32.load
      local.tee 1
      i32.store offset=12
      local.get 0
      local.get 1
      i32.const 56
      i32.add
      i32.store offset=20
      local.get 0
      local.get 1
      i32.const 20
      i32.add
      i32.store offset=16
      local.get 1
      call $fn_1555
      local.get 0
      i64.const 0
      i64.store offset=68 align=4
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=40
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load
      i32.store offset=72
      local.get 0
      local.get 3
      i32.load offset=156
      i32.load offset=36
      i32.store offset=68
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 0
    i64.const 0
    i64.store offset=40 align=4
    local.get 0
    i32.const 922004
    v128.load align=4
    v128.store offset=76 align=4
    local.get 0
    i32.const 922020
    v128.load align=4
    v128.store offset=92 align=4)
  ;; Function 10476
  ;; Public source: afm_compare_kern_pairs | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1645
  (func $fn_10476 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load
    i32.const 16
    i32.shl
    i32.or
    local.tee 0
    local.get 1
    i32.load offset=4
    local.get 1
    i32.load
    i32.const 16
    i32.shl
    i32.or
    local.tee 1
    i32.gt_u
    local.get 0
    local.get 1
    i32.lt_u
    i32.sub)
  ;; Function 10477
  ;; Public source: afm_parser_parse | third_party/externals/freetype/src/psaux/psaux.c | match: close
  ;; Initial table slot: 1680
  (func $fn_10477 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 8
      i32.eqz
      if  ;; label = @2
        i32.const 6
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.set 11
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.load offset=12
        i32.const 1
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        call $fn_1233
        local.get 2
        i32.load offset=12
        i32.const 1
        i32.gt_s
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=8
        local.set 6
        local.get 2
        i32.load
        local.set 1
        loop  ;; label = @3
          local.get 1
          local.get 6
          i32.ge_u
          br_if 1 (;@2;)
          local.get 2
          local.get 1
          i32.const 1
          i32.add
          local.tee 3
          i32.store
          local.get 1
          i32.load8_u
          local.set 7
          local.get 3
          local.set 1
          local.get 7
          i32.const 26
          i32.gt_u
          br_if 0 (;@3;)
          i32.const 1
          local.get 7
          i32.shl
          i32.const 67118080
          i32.and
          i32.eqz
          br_if 0 (;@3;)
        end
      end
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.store offset=12
          local.get 2
          call $fn_2083
          local.tee 3
          br_if 0 (;@3;)
          i32.const 2
          local.set 1
          local.get 2
          i32.load offset=12
          i32.const 2
          i32.eq
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      i32.const 2
      local.set 1
      local.get 3
      local.get 2
      i32.load
      i32.sub
      i32.const -17
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.const 37193
      i32.const 16
      call $fn_273
      br_if 0 (;@1;)
      i32.const 160
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=4
                local.tee 2
                i32.load offset=12
                i32.const 1
                i32.gt_s
                br_if 0 (;@6;)
                local.get 2
                call $fn_1233
                local.get 2
                i32.load offset=12
                i32.const 1
                i32.gt_s
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=8
                local.set 4
                local.get 2
                i32.load
                local.set 1
                loop  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.ge_u
                  br_if 1 (;@6;)
                  local.get 2
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 3
                  i32.store
                  local.get 1
                  i32.load8_u
                  local.set 6
                  local.get 3
                  local.set 1
                  local.get 6
                  i32.const 26
                  i32.gt_u
                  br_if 0 (;@7;)
                  i32.const 1
                  local.get 6
                  i32.shl
                  i32.const 67118080
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.store offset=12
                  local.get 2
                  call $fn_2083
                  local.tee 1
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=12
                  i32.const 2
                  i32.eq
                  br_if 1 (;@6;)
                  br 5 (;@2;)
                end
              end
              local.get 2
              i32.load
              local.get 1
              i32.const -1
              i32.xor
              i32.add
              local.set 4
              i32.const 0
              local.set 3
              local.get 1
              i32.load8_u
              local.set 6
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.const 922128
                  i32.add
                  i32.load
                  i32.load8_u
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 1
                  i32.or
                  local.tee 2
                  i32.const 2
                  i32.shl
                  i32.const 922128
                  i32.add
                  i32.load
                  i32.load8_u
                  local.get 6
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 2
                  i32.add
                  local.tee 3
                  i32.const 74
                  i32.ne
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              loop  ;; label = @6
                local.get 2
                i32.const 2
                i32.shl
                i32.const 922128
                i32.add
                i32.load
                local.tee 3
                i32.load8_u
                local.get 6
                i32.ne
                br_if 1 (;@5;)
                local.get 3
                local.get 1
                local.get 4
                call $fn_273
                if  ;; label = @7
                  local.get 2
                  i32.const 73
                  i32.eq
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
              end
              i32.const 0
              local.set 1
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 2
                              br_table 3 (;@10;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 4 (;@9;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 12 (;@1;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 2 (;@11;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 1 (;@12;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 0 (;@13;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 5 (;@8;) 8 (;@5;) 8 (;@5;) 8 (;@5;) 6 (;@7;) 8 (;@5;)
                            end
                            local.get 5
                            i32.const 3
                            i32.store offset=32
                            local.get 0
                            local.get 5
                            i32.const 32
                            i32.add
                            i32.const 1
                            call $fn_1132
                            i32.const 1
                            i32.ne
                            br_if 10 (;@2;)
                            local.get 5
                            i32.load offset=36
                            i32.const -3
                            i32.and
                            i32.eqz
                            br_if 7 (;@5;)
                            i32.const 7
                            local.set 7
                            br 10 (;@2;)
                          end
                          local.get 5
                          i32.const 4
                          i32.store
                          local.get 0
                          local.get 5
                          i32.const 1
                          call $fn_1132
                          i32.const 1
                          i32.ne
                          br_if 9 (;@2;)
                          local.get 8
                          local.get 5
                          i32.load8_u offset=4
                          i32.store8
                          br 6 (;@5;)
                        end
                        local.get 5
                        i32.const 2
                        i32.store offset=24
                        local.get 5
                        i32.const 2
                        i32.store offset=16
                        local.get 5
                        i32.const 2
                        i32.store offset=8
                        local.get 5
                        i32.const 2
                        i32.store
                        local.get 0
                        local.get 5
                        i32.const 4
                        call $fn_1132
                        i32.const 4
                        i32.ne
                        br_if 8 (;@2;)
                        local.get 8
                        local.get 5
                        i32.load offset=4
                        i32.store offset=4
                        local.get 8
                        local.get 5
                        i32.load offset=12
                        i32.store offset=8
                        local.get 8
                        local.get 5
                        i32.load offset=20
                        i32.store offset=12
                        local.get 8
                        local.get 5
                        i32.load offset=28
                        i32.store offset=16
                        br 5 (;@5;)
                      end
                      local.get 5
                      i32.const 2
                      i32.store
                      local.get 0
                      local.get 5
                      i32.const 1
                      call $fn_1132
                      i32.const 1
                      i32.ne
                      br_if 7 (;@2;)
                      local.get 8
                      local.get 5
                      i32.load offset=4
                      i32.store offset=20
                      br 4 (;@5;)
                    end
                    local.get 5
                    i32.const 2
                    i32.store
                    local.get 0
                    local.get 5
                    i32.const 1
                    call $fn_1132
                    i32.const 1
                    i32.ne
                    br_if 6 (;@2;)
                    local.get 8
                    local.get 5
                    i32.load offset=4
                    i32.store offset=24
                    br 3 (;@5;)
                  end
                  local.get 5
                  i32.const 3
                  i32.store offset=32
                  local.get 0
                  local.get 5
                  i32.const 32
                  i32.add
                  i32.const 1
                  call $fn_1132
                  i32.const 1
                  i32.ne
                  br_if 5 (;@2;)
                  local.get 5
                  i32.load offset=36
                  local.tee 7
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=4
                      local.tee 4
                      i32.load offset=12
                      i32.const 2
                      i32.ge_s
                      if  ;; label = @10
                        local.get 4
                        i32.load
                        local.set 3
                        local.get 4
                        i32.load offset=8
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 4
                      call $fn_1233
                      local.get 4
                      i32.load
                      local.set 3
                      local.get 4
                      i32.load offset=8
                      local.set 6
                      local.get 4
                      i32.load offset=12
                      i32.const 1
                      i32.gt_s
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 3
                        local.get 6
                        i32.ge_u
                        br_if 1 (;@9;)
                        local.get 4
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 1
                        i32.store
                        local.get 3
                        i32.load8_u
                        local.set 2
                        local.get 1
                        local.set 3
                        local.get 2
                        i32.const 26
                        i32.gt_u
                        br_if 0 (;@10;)
                        i32.const 1
                        local.get 2
                        i32.shl
                        i32.const 67118080
                        i32.and
                        i32.eqz
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 4
                    i32.const 0
                    i32.store offset=12
                    local.get 3
                    local.get 6
                    i32.ge_u
                    br_if 4 (;@4;)
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 2
                    loop  ;; label = @9
                      local.get 4
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 1
                      i32.store
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 3
                              i32.load8_u
                              i32.const 9
                              i32.sub
                              br_table 0 (;@13;) 3 (;@10;) 1 (;@12;) 1 (;@12;) 3 (;@10;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 9 (;@4;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 0 (;@13;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 1 (;@12;) 2 (;@11;) 1 (;@12;)
                            end
                            local.get 6
                            local.get 1
                            local.tee 3
                            i32.ne
                            br_if 3 (;@9;)
                            br 8 (;@4;)
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                loop  ;; label = @15
                                  i32.const 3
                                  local.set 9
                                  local.get 1
                                  local.tee 3
                                  local.get 6
                                  i32.ge_u
                                  br_if 2 (;@13;)
                                  local.get 4
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                  local.tee 1
                                  i32.store
                                  block  ;; label = @16
                                    local.get 3
                                    i32.load8_u
                                    i32.const 9
                                    i32.sub
                                    br_table 4 (;@12;) 0 (;@16;) 1 (;@15;) 1 (;@15;) 0 (;@16;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 3 (;@13;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 4 (;@12;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 2 (;@14;) 1 (;@15;)
                                  end
                                end
                                i32.const 2
                                local.set 9
                                br 1 (;@13;)
                              end
                              i32.const 1
                              local.set 9
                            end
                            local.get 4
                            local.get 9
                            i32.store offset=12
                          end
                          local.get 7
                          i32.const 1
                          i32.gt_s
                          local.get 2
                          local.set 7
                          br_if 3 (;@8;)
                          br 5 (;@6;)
                        end
                        local.get 4
                        i32.const 1
                        i32.store offset=12
                        br 7 (;@3;)
                      end
                      local.get 4
                      i32.const 0
                      i32.store offset=12
                      local.get 6
                      local.get 1
                      local.tee 3
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                  end
                  br 3 (;@4;)
                end
                i32.const 0
                local.set 9
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=4
                    local.tee 4
                    i32.load offset=12
                    i32.const 2
                    i32.ge_s
                    if  ;; label = @9
                      local.get 4
                      i32.load
                      local.set 3
                      local.get 4
                      i32.load offset=8
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 4
                    call $fn_1233
                    local.get 4
                    i32.load
                    local.set 3
                    local.get 4
                    i32.load offset=8
                    local.set 6
                    local.get 4
                    i32.load offset=12
                    i32.const 1
                    i32.gt_s
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 3
                      local.get 6
                      i32.ge_u
                      br_if 1 (;@8;)
                      local.get 4
                      local.get 3
                      i32.const 1
                      i32.add
                      local.tee 1
                      i32.store
                      local.get 3
                      i32.load8_u
                      local.set 2
                      local.get 1
                      local.set 3
                      local.get 2
                      i32.const 26
                      i32.gt_u
                      br_if 0 (;@9;)
                      i32.const 1
                      local.get 2
                      i32.shl
                      i32.const 67118080
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 4
                  i32.const 0
                  i32.store offset=12
                  block  ;; label = @8
                    local.get 3
                    local.get 6
                    i32.ge_u
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 1
                        i32.store
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 3
                                i32.load8_u
                                i32.const 9
                                i32.sub
                                br_table 0 (;@14;) 3 (;@11;) 1 (;@13;) 1 (;@13;) 3 (;@11;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 6 (;@8;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 0 (;@14;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 1 (;@13;) 2 (;@12;) 1 (;@13;)
                              end
                              local.get 6
                              local.get 1
                              local.tee 3
                              i32.ne
                              br_if 4 (;@9;)
                              br 5 (;@8;)
                            end
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  loop  ;; label = @16
                                    i32.const 3
                                    local.set 7
                                    local.get 6
                                    local.get 1
                                    local.tee 2
                                    i32.le_u
                                    br_if 2 (;@14;)
                                    local.get 4
                                    local.get 1
                                    i32.const 1
                                    i32.add
                                    local.tee 1
                                    i32.store
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load8_u
                                      i32.const 9
                                      i32.sub
                                      br_table 4 (;@13;) 0 (;@17;) 1 (;@16;) 1 (;@16;) 0 (;@17;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 3 (;@14;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 4 (;@13;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 1 (;@16;) 2 (;@15;) 1 (;@16;)
                                    end
                                  end
                                  i32.const 2
                                  local.set 7
                                  br 1 (;@14;)
                                end
                                i32.const 1
                                local.set 7
                              end
                              local.get 4
                              local.get 7
                              i32.store offset=12
                            end
                            local.get 1
                            local.get 3
                            i32.const -1
                            i32.xor
                            i32.add
                            local.set 6
                            i32.const 0
                            local.set 1
                            local.get 3
                            i32.load8_u
                            local.set 7
                            loop  ;; label = @13
                              local.get 7
                              local.get 1
                              i32.const 2
                              i32.shl
                              i32.const 922128
                              i32.add
                              i32.load
                              i32.load8_u
                              i32.eq
                              if  ;; label = @14
                                local.get 1
                                local.set 2
                                br 4 (;@10;)
                              end
                              local.get 1
                              i32.const 1
                              i32.or
                              local.tee 2
                              i32.const 2
                              i32.shl
                              i32.const 922128
                              i32.add
                              i32.load
                              i32.load8_u
                              local.get 7
                              i32.eq
                              br_if 3 (;@10;)
                              local.get 1
                              i32.const 2
                              i32.add
                              local.tee 1
                              i32.const 74
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            br 5 (;@7;)
                          end
                          local.get 4
                          i32.const 1
                          i32.store offset=12
                          i32.const 160
                          local.set 7
                          br 9 (;@2;)
                        end
                        local.get 4
                        i32.const 0
                        i32.store offset=12
                        local.get 6
                        local.get 1
                        local.tee 3
                        i32.gt_u
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                    end
                    loop  ;; label = @9
                      local.get 2
                      i32.const 2
                      i32.shl
                      i32.const 922128
                      i32.add
                      i32.load
                      local.tee 1
                      i32.load8_u
                      local.get 7
                      i32.ne
                      br_if 2 (;@7;)
                      local.get 1
                      local.get 3
                      local.get 6
                      call $fn_273
                      if  ;; label = @10
                        local.get 2
                        i32.const 73
                        i32.eq
                        local.get 2
                        i32.const 1
                        i32.add
                        local.set 2
                        br_if 3 (;@7;)
                        br 1 (;@9;)
                      end
                    end
                    i32.const 0
                    local.set 1
                    i32.const 160
                    local.set 7
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        i32.const 20
                        i32.sub
                        br_table 9 (;@1;) 9 (;@1;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 1 (;@9;) 1 (;@9;) 8 (;@2;) 0 (;@10;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 8 (;@2;) 3 (;@7;) 8 (;@2;)
                      end
                      local.get 10
                      br_if 7 (;@2;)
                      local.get 0
                      i32.load offset=4
                      local.set 3
                      local.get 0
                      i32.load offset=8
                      local.set 6
                      local.get 5
                      i32.const 3
                      i32.store offset=32
                      local.get 0
                      local.get 5
                      i32.const 32
                      i32.add
                      local.tee 2
                      i32.const 1
                      call $fn_1132
                      i32.const 1
                      i32.ne
                      br_if 7 (;@2;)
                      local.get 5
                      i32.load offset=36
                      local.tee 1
                      i32.const 0
                      i32.lt_s
                      br_if 7 (;@2;)
                      local.get 6
                      local.get 1
                      i32.store offset=32
                      local.get 1
                      local.get 3
                      i32.load offset=8
                      local.get 3
                      i32.load
                      i32.sub
                      i32.const 20
                      i32.div_u
                      i32.gt_u
                      br_if 7 (;@2;)
                      local.get 1
                      if  ;; label = @10
                        local.get 6
                        local.get 0
                        i32.load
                        i32.const 20
                        i32.const 0
                        local.get 1
                        i32.const 0
                        local.get 2
                        call $fn_276
                        i32.store offset=28
                        local.get 5
                        i32.load offset=32
                        local.tee 7
                        br_if 8 (;@2;)
                      end
                      i32.const -1
                      local.set 7
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=4
                          local.tee 2
                          i32.load offset=12
                          i32.const 1
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 2
                          call $fn_1233
                          local.get 2
                          i32.load offset=12
                          i32.const 1
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          local.set 10
                          local.get 2
                          i32.load
                          local.set 1
                          loop  ;; label = @12
                            local.get 1
                            local.get 10
                            i32.ge_u
                            br_if 1 (;@11;)
                            local.get 2
                            local.get 1
                            i32.const 1
                            i32.add
                            local.tee 3
                            i32.store
                            local.get 1
                            i32.load8_u
                            local.set 4
                            local.get 3
                            local.set 1
                            local.get 4
                            i32.const 26
                            i32.gt_u
                            br_if 0 (;@12;)
                            i32.const 1
                            local.get 4
                            i32.shl
                            i32.const 67118080
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                          end
                        end
                        block  ;; label = @11
                          loop  ;; label = @12
                            local.get 2
                            i32.const 0
                            i32.store offset=12
                            local.get 2
                            call $fn_2083
                            local.tee 1
                            br_if 1 (;@11;)
                            local.get 2
                            i32.load offset=12
                            i32.const 2
                            i32.eq
                            br_if 0 (;@12;)
                          end
                          i32.const 160
                          local.set 7
                          br 9 (;@2;)
                        end
                        local.get 2
                        i32.load
                        local.get 1
                        i32.const -1
                        i32.xor
                        i32.add
                        local.set 10
                        local.get 1
                        i32.load8_u
                        local.set 4
                        i32.const 0
                        local.set 3
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.const 2
                            i32.shl
                            i32.const 922128
                            i32.add
                            i32.load
                            i32.load8_u
                            local.get 4
                            i32.eq
                            if  ;; label = @13
                              local.get 3
                              local.set 2
                              br 1 (;@12;)
                            end
                            local.get 3
                            i32.const 1
                            i32.or
                            local.tee 2
                            i32.const 2
                            i32.shl
                            i32.const 922128
                            i32.add
                            i32.load
                            i32.load8_u
                            local.get 4
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 3
                            i32.const 2
                            i32.add
                            local.tee 3
                            i32.const 74
                            i32.ne
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        loop  ;; label = @11
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.const 922128
                          i32.add
                          i32.load
                          local.tee 3
                          i32.load8_u
                          local.get 4
                          i32.ne
                          br_if 1 (;@10;)
                          local.get 3
                          local.get 1
                          local.get 10
                          call $fn_273
                          if  ;; label = @12
                            local.get 2
                            i32.const 73
                            i32.eq
                            local.get 2
                            i32.const 1
                            i32.add
                            local.set 2
                            br_if 2 (;@10;)
                            br 1 (;@11;)
                          end
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 2
                                i32.const 20
                                i32.sub
                                br_table 1 (;@13;) 1 (;@13;) 3 (;@11;) 1 (;@13;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 3 (;@11;) 0 (;@14;) 2 (;@12;)
                              end
                              local.get 7
                              i32.const 1
                              i32.add
                              local.tee 7
                              local.get 6
                              i32.load offset=32
                              i32.ge_s
                              br_if 2 (;@11;)
                              local.get 6
                              i32.load offset=28
                              local.get 5
                              i32.const 2
                              i32.store offset=64
                              local.get 5
                              i32.const 2
                              i32.store offset=56
                              local.get 5
                              i32.const 2
                              i32.store offset=48
                              local.get 5
                              i32.const 2
                              i32.store offset=40
                              local.get 5
                              i32.const 3
                              i32.store offset=32
                              local.get 0
                              local.get 5
                              i32.const 32
                              i32.add
                              i32.const 5
                              call $fn_1132
                              i32.const 5
                              i32.ne
                              br_if 2 (;@11;)
                              local.get 7
                              i32.const 20
                              i32.mul
                              i32.add
                              local.tee 1
                              local.get 5
                              i32.load offset=36
                              i32.store
                              local.get 1
                              local.get 5
                              i32.load offset=44
                              i32.store offset=4
                              local.get 1
                              local.get 5
                              i32.load offset=52
                              i32.store offset=8
                              local.get 1
                              local.get 5
                              i32.load offset=60
                              i32.store offset=12
                              local.get 1
                              local.get 5
                              i32.load offset=68
                              i32.store offset=16
                              br 3 (;@10;)
                            end
                            local.get 7
                            i32.const 1
                            i32.add
                            local.tee 1
                            local.get 6
                            i32.load offset=32
                            i32.ne
                            if  ;; label = @13
                              local.get 6
                              local.get 1
                              i32.store offset=32
                            end
                            i32.const 1
                            local.set 10
                            br 5 (;@7;)
                          end
                          local.get 2
                          i32.const 75
                          i32.eq
                          br_if 1 (;@10;)
                        end
                      end
                      i32.const 160
                      local.set 7
                      br 7 (;@2;)
                    end
                    local.get 9
                    br_if 6 (;@2;)
                    local.get 0
                    i32.load offset=4
                    local.set 3
                    local.get 0
                    i32.load offset=8
                    local.set 6
                    local.get 5
                    i32.const 3
                    i32.store offset=32
                    local.get 0
                    local.get 5
                    i32.const 32
                    i32.add
                    local.tee 2
                    i32.const 1
                    call $fn_1132
                    i32.const 1
                    i32.ne
                    br_if 6 (;@2;)
                    local.get 5
                    i32.load offset=36
                    local.tee 1
                    i32.const 0
                    i32.lt_s
                    br_if 6 (;@2;)
                    local.get 6
                    local.get 1
                    i32.store offset=40
                    local.get 1
                    local.get 3
                    i32.load offset=8
                    local.get 3
                    i32.load
                    i32.sub
                    i32.const 10
                    i32.div_u
                    i32.gt_u
                    br_if 6 (;@2;)
                    local.get 1
                    if  ;; label = @9
                      local.get 6
                      local.get 0
                      i32.load
                      i32.const 16
                      i32.const 0
                      local.get 1
                      i32.const 0
                      local.get 2
                      call $fn_276
                      i32.store offset=36
                      local.get 5
                      i32.load offset=32
                      local.tee 7
                      br_if 7 (;@2;)
                    end
                    i32.const -1
                    local.set 7
                    block  ;; label = @9
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=4
                          local.tee 2
                          i32.load offset=12
                          i32.const 1
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 2
                          call $fn_1233
                          local.get 2
                          i32.load offset=12
                          i32.const 1
                          i32.gt_s
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load offset=8
                          local.set 9
                          local.get 2
                          i32.load
                          local.set 1
                          loop  ;; label = @12
                            local.get 1
                            local.get 9
                            i32.ge_u
                            br_if 1 (;@11;)
                            local.get 2
                            local.get 1
                            i32.const 1
                            i32.add
                            local.tee 3
                            i32.store
                            local.get 1
                            i32.load8_u
                            local.set 4
                            local.get 3
                            local.set 1
                            local.get 4
                            i32.const 26
                            i32.gt_u
                            br_if 0 (;@12;)
                            i32.const 1
                            local.get 4
                            i32.shl
                            i32.const 67118080
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                          end
                        end
                        block  ;; label = @11
                          loop  ;; label = @12
                            local.get 2
                            i32.const 0
                            i32.store offset=12
                            local.get 2
                            call $fn_2083
                            local.tee 1
                            br_if 1 (;@11;)
                            local.get 2
                            i32.load offset=12
                            i32.const 2
                            i32.eq
                            br_if 0 (;@12;)
                          end
                          i32.const 160
                          local.set 7
                          br 9 (;@2;)
                        end
                        local.get 2
                        i32.load
                        local.get 1
                        i32.const -1
                        i32.xor
                        i32.add
                        local.set 9
                        local.get 1
                        i32.load8_u
                        local.set 4
                        i32.const 0
                        local.set 3
                        loop  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.const 2
                            i32.shl
                            i32.const 922128
                            i32.add
                            i32.load
                            i32.load8_u
                            local.get 4
                            i32.eq
                            if  ;; label = @13
                              local.get 3
                              local.set 2
                              br 1 (;@12;)
                            end
                            local.get 3
                            i32.const 1
                            i32.or
                            local.tee 2
                            i32.const 2
                            i32.shl
                            i32.const 922128
                            i32.add
                            i32.load
                            i32.load8_u
                            local.get 4
                            i32.eq
                            br_if 0 (;@12;)
                            local.get 3
                            i32.const 2
                            i32.add
                            local.tee 3
                            i32.const 74
                            i32.ne
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        loop  ;; label = @11
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.const 922128
                          i32.add
                          i32.load
                          local.tee 3
                          i32.load8_u
                          local.get 4
                          i32.ne
                          br_if 1 (;@10;)
                          local.get 3
                          local.get 1
                          local.get 9
                          call $fn_273
                          if  ;; label = @12
                            local.get 2
                            i32.const 73
                            i32.eq
                            local.get 2
                            i32.const 1
                            i32.add
                            local.set 2
                            br_if 2 (;@10;)
                            br 1 (;@11;)
                          end
                        end
                        local.get 2
                        i32.const 75
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 20
                        i32.sub
                        local.tee 1
                        i32.const 17
                        i32.gt_u
                        if  ;; label = @11
                          i32.const 160
                          local.set 7
                          br 9 (;@2;)
                        end
                        i32.const 1
                        local.get 1
                        i32.shl
                        local.tee 1
                        i32.const 7
                        i32.and
                        br_if 1 (;@9;)
                        local.get 1
                        i32.const 212992
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          i32.const 160
                          local.set 7
                          br 9 (;@2;)
                        end
                        block  ;; label = @11
                          local.get 7
                          i32.const 1
                          i32.add
                          local.tee 7
                          local.get 6
                          i32.load offset=40
                          i32.ge_s
                          br_if 0 (;@11;)
                          local.get 6
                          i32.load offset=36
                          local.get 5
                          i32.const 3
                          i32.store offset=56
                          local.get 5
                          i32.const 3
                          i32.store offset=48
                          local.get 5
                          i32.const 5
                          i32.store offset=40
                          local.get 5
                          i32.const 5
                          i32.store offset=32
                          local.get 0
                          local.get 5
                          i32.const 32
                          i32.add
                          i32.const 4
                          call $fn_1132
                          local.tee 9
                          i32.const 3
                          i32.lt_s
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 4
                          i32.shl
                          i32.add
                          local.tee 4
                          local.get 5
                          i32.load offset=36
                          i32.store
                          local.get 4
                          local.get 5
                          i32.load offset=44
                          i32.store offset=4
                          i32.const 0
                          local.set 1
                          local.get 5
                          i32.load offset=52
                          local.set 3
                          local.get 4
                          local.get 2
                          i32.const 37
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 3
                          else
                            local.get 3
                            local.set 1
                            local.get 5
                            i32.load offset=60
                            i32.const 0
                            local.get 9
                            i32.const 4
                            i32.eq
                            select
                            i32.const 0
                            local.get 2
                            i32.const 34
                            i32.eq
                            select
                          end
                          i32.store offset=12
                          local.get 4
                          local.get 1
                          i32.store offset=8
                          br 1 (;@10;)
                        end
                      end
                      i32.const 160
                      local.set 7
                      br 7 (;@2;)
                    end
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 6
                    i32.load offset=40
                    i32.ne
                    if  ;; label = @9
                      local.get 6
                      local.get 1
                      i32.store offset=40
                    end
                    local.get 6
                    i32.load offset=36
                    local.get 1
                    i32.const 16
                    i32.const 1645
                    call $via_image_encode_to_bytes_1058
                    i32.const 1
                    local.set 9
                    br 1 (;@7;)
                  end
                end
                local.get 4
                i32.const 3
                i32.store offset=12
                i32.const 160
                local.set 7
                br 4 (;@2;)
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=4
                  local.tee 4
                  i32.load offset=12
                  i32.const 2
                  i32.ge_s
                  if  ;; label = @8
                    local.get 4
                    i32.load
                    local.set 3
                    local.get 4
                    i32.load offset=8
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 4
                  call $fn_1233
                  local.get 4
                  i32.load
                  local.set 3
                  local.get 4
                  i32.load offset=8
                  local.set 6
                  local.get 4
                  i32.load offset=12
                  i32.const 1
                  i32.gt_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 3
                    local.get 6
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 1
                    i32.store
                    local.get 3
                    i32.load8_u
                    local.set 2
                    local.get 1
                    local.set 3
                    local.get 2
                    i32.const 26
                    i32.gt_u
                    br_if 0 (;@8;)
                    i32.const 1
                    local.get 2
                    i32.shl
                    i32.const 67118080
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                i32.const 0
                i32.store offset=12
                block  ;; label = @7
                  local.get 3
                  local.get 6
                  i32.ge_u
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 1
                        i32.store
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 3
                                i32.load8_u
                                i32.const 9
                                i32.sub
                                br_table 1 (;@13;) 3 (;@11;) 2 (;@12;) 2 (;@12;) 3 (;@11;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 7 (;@7;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 1 (;@13;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 0 (;@14;) 2 (;@12;)
                              end
                              local.get 4
                              i32.const 1
                              i32.store offset=12
                              br 10 (;@3;)
                            end
                            local.get 6
                            local.get 1
                            local.tee 3
                            i32.ne
                            br_if 3 (;@9;)
                            br 5 (;@7;)
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                loop  ;; label = @15
                                  i32.const 3
                                  local.set 7
                                  local.get 6
                                  local.get 1
                                  local.tee 2
                                  i32.le_u
                                  br_if 2 (;@13;)
                                  local.get 4
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                  local.tee 1
                                  i32.store
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load8_u
                                    i32.const 9
                                    i32.sub
                                    br_table 4 (;@12;) 0 (;@16;) 1 (;@15;) 1 (;@15;) 0 (;@16;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 3 (;@13;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 4 (;@12;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 1 (;@15;) 2 (;@14;) 1 (;@15;)
                                  end
                                end
                                i32.const 2
                                local.set 7
                                br 1 (;@13;)
                              end
                              i32.const 1
                              local.set 7
                            end
                            local.get 4
                            local.get 7
                            i32.store offset=12
                          end
                          local.get 1
                          local.get 3
                          i32.const -1
                          i32.xor
                          i32.add
                          local.set 6
                          local.get 3
                          i32.load8_u
                          local.set 7
                          i32.const 0
                          local.set 1
                          loop  ;; label = @12
                            local.get 1
                            i32.const 2
                            i32.shl
                            i32.const 922128
                            i32.add
                            i32.load
                            i32.load8_u
                            local.get 7
                            i32.eq
                            if  ;; label = @13
                              local.get 1
                              local.set 2
                              br 3 (;@10;)
                            end
                            local.get 1
                            i32.const 1
                            i32.or
                            local.tee 2
                            i32.const 2
                            i32.shl
                            i32.const 922128
                            i32.add
                            i32.load
                            i32.load8_u
                            local.get 7
                            i32.eq
                            br_if 2 (;@10;)
                            local.get 1
                            i32.const 2
                            i32.add
                            local.tee 1
                            i32.const 74
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          i32.const 75
                          local.set 1
                          br 3 (;@8;)
                        end
                        local.get 4
                        i32.const 0
                        i32.store offset=12
                        local.get 6
                        local.get 1
                        local.tee 3
                        i32.gt_u
                        br_if 1 (;@9;)
                        br 3 (;@7;)
                      end
                    end
                    loop  ;; label = @9
                      i32.const 75
                      local.set 1
                      local.get 2
                      i32.const 2
                      i32.shl
                      i32.const 922128
                      i32.add
                      i32.load
                      local.tee 4
                      i32.load8_u
                      local.get 7
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 4
                      local.get 3
                      local.get 6
                      call $fn_273
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        local.set 1
                        br 2 (;@8;)
                      end
                      local.get 2
                      i32.const 73
                      i32.eq
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      i32.eqz
                      br_if 0 (;@9;)
                    end
                  end
                  i32.const 0
                  local.set 7
                  local.get 1
                  i32.const 17
                  i32.sub
                  br_table 2 (;@5;) 1 (;@6;) 1 (;@6;) 2 (;@5;) 1 (;@6;)
                end
              end
            end
            local.get 4
            i32.const 3
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 4
          i32.const 3
          i32.store offset=12
        end
        i32.const 160
        local.set 1
        br 1 (;@1;)
      end
      local.get 8
      i32.load offset=28
      local.tee 0
      if  ;; label = @2
        local.get 11
        local.get 0
        local.get 11
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 8
      i64.const 0
      i64.store offset=28 align=4
      local.get 8
      i32.load offset=36
      local.tee 0
      if  ;; label = @2
        local.get 11
        local.get 0
        local.get 11
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 8
      i32.const 0
      i32.store8
      local.get 8
      i64.const 0
      i64.store offset=36 align=4
      local.get 7
      local.set 1
    end
    local.get 5
    i32.const 80
    i32.add
    global.set 0
    local.get 1)
  ;; Function 10478
  ;; Public source: afm_parser_done | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1679
  (func $fn_10478 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.set 1
    local.get 0
    i32.load offset=4
    local.tee 2
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 1
      i32.load offset=8
      call_indirect (type 2)
    end
    local.get 0
    i32.const 0
    i32.store offset=4)
  ;; Function 10479
  ;; Public source: afm_parser_init | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1678
  (func $fn_10479 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.const 16
    local.get 5
    i32.const 12
    i32.add
    call $fn_610
    local.set 4
    local.get 5
    i32.load offset=12
    local.tee 6
    i32.eqz
    if  ;; label = @1
      local.get 4
      i32.const 2
      i32.store offset=12
      local.get 4
      local.get 3
      i32.store offset=8
      local.get 4
      local.get 2
      i32.store
      local.get 4
      local.get 2
      i32.store offset=4
      local.get 0
      i64.const 0
      i64.store offset=8 align=4
      local.get 0
      local.get 4
      i32.store offset=4
      local.get 0
      local.get 1
      i32.store
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 10480
  ;; Public source: cf2_builder_moveTo | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1644
  (func $fn_10480 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=28
      local.tee 7
      i32.load offset=20
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load16_u
          local.tee 3
          i32.const 2
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            i32.load16_u
            i32.const 1
            i32.add
            local.set 2
            br 1 (;@3;)
          end
          local.get 3
          br_if 0 (;@3;)
          local.get 0
          i32.load16_u offset=2
          local.set 1
          i32.const 1
          local.set 5
          br 1 (;@2;)
        end
        local.get 2
        local.get 0
        i32.load16_u offset=2
        local.tee 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.const 1
        i32.sub
        i32.store16
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.const 65535
        i32.and
        local.tee 6
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.tee 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 8
        i32.load
        local.get 4
        local.get 6
        i32.const 3
        i32.shl
        i32.add
        local.tee 4
        i32.const 8
        i32.sub
        i32.load
        i32.ne
        br_if 0 (;@2;)
        local.get 8
        i32.load offset=4
        local.get 4
        i32.const 4
        i32.sub
        i32.load
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.get 6
        i32.add
        i32.const 1
        i32.sub
        i32.load8_u
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        local.tee 1
        i32.store16 offset=2
      end
      local.get 5
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.const 65535
      i32.and
      i32.const 1
      i32.sub
      local.tee 2
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        i32.sub
        i32.store16 offset=2
        local.get 0
        local.get 3
        i32.const 1
        i32.sub
        i32.store16
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      i32.const 2
      i32.sub
      local.get 2
      i32.store16
    end
    local.get 7
    i32.const 0
    i32.store8 offset=44)
  ;; Function 10481
  ;; Public source: cf2_builder_lineTo | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1643
  (func $fn_10481 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=28
        local.tee 2
        i32.load8_u offset=44
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        i32.load
        local.get 1
        i32.load offset=4
        call $fn_5637
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        local.tee 0
        i32.load
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.store
        return
      end
      local.get 1
      i32.load offset=12
      local.set 3
      local.get 1
      i32.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 2
        i32.load offset=12
        local.tee 1
        i32.load16_u offset=22
        local.get 1
        i32.load16_u offset=58
        i32.add
        i32.const 1
        i32.add
        local.get 1
        i32.load offset=4
        i32.gt_u
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.const 0
          call $fn_727
          local.tee 1
          br_if 1 (;@2;)
        end
        local.get 2
        i32.load offset=20
        local.set 0
        local.get 2
        i32.load8_u offset=45
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load offset=4
          local.get 0
          i32.load16_u offset=2
          local.tee 2
          i32.const 3
          i32.shl
          i32.add
          local.tee 5
          local.get 3
          i32.const 10
          i32.shr_s
          i32.store offset=4
          local.get 5
          local.get 4
          i32.const 10
          i32.shr_s
          i32.store
          local.get 2
          i32.add
          i32.const 1
          i32.store8
        end
        local.get 0
        local.get 0
        i32.load16_u offset=2
        i32.const 1
        i32.add
        i32.store16 offset=2
        return
      end
      local.get 0
      i32.load offset=24
      local.tee 0
      i32.load
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store
    end)
  ;; Function 10482
  ;; Public source: cf2_builder_cubeTo | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1642
  (func $fn_10482 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=28
        local.tee 3
        i32.load8_u offset=44
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.load
        local.get 1
        i32.load offset=4
        call $fn_5637
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        local.tee 0
        i32.load
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.store
        return
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=12
        local.tee 2
        i32.load16_u offset=22
        local.get 2
        i32.load16_u offset=58
        i32.add
        i32.const 3
        i32.add
        local.get 2
        i32.load offset=4
        i32.le_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 3
        i32.const 0
        call $fn_727
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        local.tee 0
        i32.load
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.store
        return
      end
      local.get 3
      i32.load offset=20
      local.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load8_u offset=45
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load16_u offset=2
              i32.const 1
              i32.add
              i32.store16 offset=2
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
            local.get 1
            i32.load offset=8
            local.set 4
            local.get 0
            i32.load offset=4
            local.get 0
            i32.load16_u offset=2
            local.tee 5
            i32.const 3
            i32.shl
            i32.add
            local.tee 6
            local.get 1
            i32.load offset=12
            i32.const 10
            i32.shr_s
            i32.store offset=4
            local.get 6
            local.get 4
            i32.const 10
            i32.shr_s
            i32.store
            local.get 5
            i32.add
            i32.const 2
            i32.store8
            local.get 3
            i32.load8_u offset=45
            local.get 3
            i32.load offset=20
            local.set 2
            local.get 0
            local.get 0
            i32.load16_u offset=2
            i32.const 1
            i32.add
            i32.store16 offset=2
            br_if 1 (;@3;)
            local.get 2
            local.set 0
          end
          local.get 0
          local.get 0
          i32.load16_u offset=2
          i32.const 1
          i32.add
          i32.store16 offset=2
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=8
        local.get 1
        i32.load offset=16
        local.set 4
        local.get 2
        i32.load offset=4
        local.get 2
        i32.load16_u offset=2
        local.tee 5
        i32.const 3
        i32.shl
        i32.add
        local.tee 6
        local.get 1
        i32.load offset=20
        i32.const 10
        i32.shr_s
        i32.store offset=4
        local.get 6
        local.get 4
        i32.const 10
        i32.shr_s
        i32.store
        local.get 5
        i32.add
        i32.const 2
        i32.store8
        local.get 3
        i32.load8_u offset=45
        local.get 3
        i32.load offset=20
        local.set 0
        local.get 2
        local.get 2
        i32.load16_u offset=2
        i32.const 1
        i32.add
        i32.store16 offset=2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.get 1
        i32.load offset=24
        local.set 3
        local.get 0
        i32.load offset=4
        local.get 0
        i32.load16_u offset=2
        local.tee 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 5
        local.get 1
        i32.load offset=28
        i32.const 10
        i32.shr_s
        i32.store offset=4
        local.get 5
        local.get 3
        i32.const 10
        i32.shr_s
        i32.store
        local.get 4
        i32.add
        i32.const 1
        i32.store8
      end
      local.get 0
      local.get 0
      i32.load16_u offset=2
      i32.const 1
      i32.add
      i32.store16 offset=2
    end)
  ;; Function 10483
  ;; Public source: cf2_free_instance | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1641
  (func $fn_10483 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load
      local.set 1
      local.get 0
      i32.load offset=108
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=108
      local.get 0
      i32.load offset=116
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=116
    end)
  ;; Function 10484
  ;; Public source: cf2_decoder_parse_charstrings | third_party/externals/freetype/src/psaux/psaux.c | match: close
  ;; Initial table slot: 1677
  (func $fn_10484 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 7
    global.set 0
    local.get 7
    i32.const 0
    i32.store offset=48
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=48
        local.tee 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=536
        br_if 0 (;@2;)
        i32.const 8
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=540
      local.tee 4
      i32.load
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 5
        local.get 4
        i32.const 1641
        i32.store offset=4
        local.get 5
        i32.const 552
        local.get 7
        i32.const 48
        i32.add
        call $fn_610
        local.set 3
        local.get 0
        i32.load offset=540
        local.get 3
        i32.store
        local.get 7
        i32.load offset=48
        if  ;; label = @3
          i32.const 64
          local.set 0
          br 2 (;@1;)
        end
        local.get 3
        local.get 5
        i32.store
        local.get 6
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.load offset=532
          i32.load offset=3084
          i32.store offset=548
        end
        local.get 3
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=152 align=4
        local.get 3
        i32.const 168
        i32.add
        i64.const 0
        i64.store align=4
        local.get 3
        local.get 5
        i32.store offset=164
        local.get 3
        i32.const 1642
        i32.store offset=156
        local.get 3
        i32.const 1643
        i32.store offset=148
        local.get 3
        i32.const 1644
        i32.store offset=144
        local.get 3
        local.get 3
        i32.const 4
        i32.add
        i32.store offset=168
      end
      local.get 3
      local.get 0
      i32.store offset=176
      local.get 3
      local.get 0
      i32.store offset=172
      local.get 0
      i32.load offset=4
      local.tee 9
      i32.load offset=128
      i32.load8_s offset=56
      local.set 8
      local.get 9
      i32.load offset=96
      local.tee 4
      i32.load8_u offset=32
      local.set 12
      local.get 7
      i32.const 0
      i32.store offset=28
      local.get 7
      local.get 1
      i32.store offset=44
      local.get 7
      i32.const 0
      i32.store offset=32
      local.get 7
      local.get 1
      local.get 2
      i32.add
      i32.const 0
      local.get 1
      select
      i32.store offset=40
      local.get 7
      local.get 1
      i32.store offset=36
      local.get 7
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=12 align=4
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.load8_u offset=161
      local.set 5
      block (result i32)  ;; label = @2
        local.get 1
        i32.load8_u offset=160
        local.tee 14
        i32.eqz
        if  ;; label = @3
          i32.const 1024
          local.set 2
          i32.const 1024
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=168
        i32.const 32
        i32.add
        i32.const 64
        i32.div_s
        local.set 2
        local.get 1
        i32.load offset=164
        i32.const 32
        i32.add
        i32.const 64
        i32.div_s
      end
      local.set 1
      local.get 7
      local.get 2
      i32.store offset=20
      local.get 7
      local.get 1
      i32.store offset=8
      local.get 6
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.load8_u offset=772
        local.set 11
      end
      local.get 3
      local.get 6
      i32.store8 offset=8
      local.get 3
      local.get 11
      i32.store8 offset=9
      local.get 3
      local.get 14
      i32.const 0
      i32.ne
      local.tee 6
      i32.store offset=12
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        if  ;; label = @3
          local.get 8
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
          local.get 12
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 6
        i32.const 2
        i32.or
        i32.store offset=12
      end
      local.get 3
      local.get 4
      i32.load offset=36
      i32.store offset=188
      local.get 3
      local.get 4
      i32.load offset=40
      i32.store offset=192
      local.get 3
      local.get 4
      i32.load offset=44
      i32.store offset=196
      local.get 3
      local.get 4
      i32.load offset=48
      i32.store offset=200
      local.get 3
      local.get 4
      i32.load offset=52
      i32.store offset=204
      local.get 3
      local.get 4
      i32.load offset=56
      i32.store offset=208
      local.get 3
      local.get 4
      i32.load offset=60
      i32.store offset=212
      local.get 3
      local.get 4
      i32.load offset=64
      i32.store offset=216
      local.get 3
      local.get 0
      i32.load offset=4
      i32.load16_u offset=68
      local.tee 4
      i32.store offset=132
      local.get 5
      if  ;; label = @2
        i32.const 36
        local.set 0
        local.get 1
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        i32.const 164
        local.set 0
        local.get 4
        i32.extend16_s
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 1
        i32.const 131072000
        local.get 4
        i32.const 16
        i32.shl
        call $fn_295
        local.tee 5
        i32.gt_s
        br_if 1 (;@1;)
        local.get 2
        local.get 5
        i32.gt_u
        br_if 1 (;@1;)
        local.get 3
        i32.load offset=176
        local.set 0
      end
      i32.const 0
      local.set 4
      local.get 7
      i32.const 0
      i32.store offset=52
      local.get 3
      i32.load offset=140
      local.set 8
      local.get 3
      i32.load offset=136
      local.set 1
      local.get 7
      i32.const 0
      i32.store offset=60
      local.get 7
      i32.const 0
      i32.store offset=56
      local.get 3
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load offset=536
      local.tee 2
      local.get 3
      i32.load offset=180
      i32.ne
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.store offset=180
        i32.const 1
        local.set 4
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load8_u offset=8
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=532
                i32.load offset=3108
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=548
                local.set 5
                local.get 3
                local.get 0
                i32.load offset=4
                local.tee 6
                local.get 7
                i32.const 60
                i32.add
                i32.const 0
                local.get 7
                i32.const 56
                i32.add
                i32.const 0
                local.get 6
                i32.load offset=588
                i32.load offset=68
                call_indirect (type 10)
                local.tee 6
                i32.store offset=4
                local.get 6
                br_if 1 (;@5;)
                local.get 2
                i32.const 552
                i32.add
                local.get 2
                i32.load offset=544
                local.get 7
                i32.load offset=60
                local.get 7
                i32.load offset=56
                local.get 5
                i32.load offset=12
                call_indirect (type 8)
                if  ;; label = @7
                  local.get 0
                  i32.load offset=532
                  local.get 2
                  local.get 7
                  i32.load offset=60
                  local.get 7
                  i32.load offset=56
                  local.get 5
                  i32.load offset=4
                  call_indirect (type 8)
                  drop
                  i32.const 1
                  local.set 4
                end
                local.get 2
                i32.load offset=556
                local.set 5
                local.get 3
                i32.const 0
                i32.store8 offset=93
                local.get 3
                local.get 5
                i32.store offset=96
                local.get 3
                local.get 2
                i32.load offset=544
                i32.store offset=120
                local.get 3
                local.get 7
                i32.load offset=60
                i32.store offset=124
                local.get 3
                local.get 7
                i32.load offset=56
                i32.store offset=128
              end
              local.get 0
              i32.load offset=4
              i32.load offset=88
              i32.load16_u offset=14
              i32.const 16
              i32.shl
              local.tee 6
              local.get 3
              i32.load offset=88
              i32.ne
              if  ;; label = @6
                local.get 3
                local.get 6
                i32.store offset=88
                i32.const 1
                local.set 4
              end
              local.get 3
              local.get 3
              i32.load offset=12
              local.tee 2
              i32.const 1
              i32.and
              i32.store8 offset=184
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    i32.const 8
                    i32.add
                    local.get 3
                    i32.const 16
                    i32.add
                    i32.const 16
                    call $fn_219
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 186
                      i32.add
                      local.set 11
                      local.get 2
                      i32.const 2
                      i32.and
                      local.tee 2
                      local.get 3
                      i32.load8_u offset=186
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 4
                      br_if 2 (;@7;)
                      br 3 (;@6;)
                    end
                    local.get 3
                    local.get 7
                    v128.load offset=8 align=4
                    v128.store offset=16 align=4
                    local.get 3
                    i64.const 0
                    i64.store offset=32 align=4
                    local.get 3
                    local.get 7
                    i64.load offset=8 align=4
                    i64.store offset=40 align=4
                    local.get 3
                    local.get 7
                    v128.load offset=16 align=4
                    v128.store offset=48 align=4
                    local.get 3
                    v128.const i32x4 0x00010000 0x00000000 0x00000000 0x00010000
                    v128.store offset=64 align=4
                    local.get 3
                    i32.const 186
                    i32.add
                    local.set 11
                    local.get 2
                    i32.const 2
                    i32.and
                    local.tee 2
                    local.get 3
                    i32.load8_u offset=186
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 11
                  local.get 2
                  i32.const 1
                  i32.shr_u
                  i32.store8
                end
                local.get 3
                local.get 0
                i32.load offset=536
                i32.load offset=396
                i32.const 16
                i32.shl
                local.tee 2
                i32.store offset=220
                i32.const 65536000
                local.get 3
                i32.load offset=132
                local.tee 5
                i32.const 1000
                local.get 5
                select
                local.tee 12
                i32.div_s
                local.set 5
                local.get 2
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 3
                  i32.const 4915200
                  local.get 5
                  call $fn_295
                  local.tee 2
                  i32.store offset=220
                end
                local.get 3
                i32.const 188
                i32.add
                local.set 9
                i32.const 262144
                local.get 6
                local.get 6
                i32.const 262144
                i32.le_s
                select
                local.set 4
                block  ;; label = @7
                  local.get 1
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 12
                    i32.const 16
                    i32.shl
                    local.tee 2
                    local.get 4
                    call $fn_295
                    local.get 1
                    i32.ge_s
                    if  ;; label = @9
                      local.get 2
                      local.get 4
                      call $fn_295
                      local.set 1
                    end
                    local.get 3
                    i32.const 0
                    i32.store offset=228
                    local.get 5
                    i32.const 655
                    i32.lt_s
                    br_if 1 (;@7;)
                    local.get 1
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 3
                    local.get 1
                    i32.const 2
                    i32.div_s
                    i32.store offset=228
                    br 1 (;@7;)
                  end
                  local.get 5
                  local.get 4
                  local.get 2
                  local.get 3
                  i32.const 228
                  i32.add
                  i32.const 0
                  local.get 3
                  i32.load8_u offset=186
                  local.get 9
                  call $fn_5639
                end
                local.get 3
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=536
                  i32.load offset=392
                  local.tee 1
                  i32.extend16_s
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    i32.const 4915200
                    local.get 3
                    i32.load offset=220
                    local.get 1
                    i32.const 17
                    i32.shl
                    i32.gt_s
                    br_if 1 (;@7;)
                    drop
                  end
                  i32.const 7208960
                end
                local.get 5
                call $fn_295
                local.tee 0
                i32.store offset=224
                local.get 5
                local.get 4
                local.get 0
                local.get 3
                i32.const 232
                i32.add
                local.get 8
                local.get 3
                i32.load8_u offset=186
                local.get 9
                call $fn_5639
                i32.const 1
                local.set 0
                local.get 3
                i32.load offset=228
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.load offset=232
                  i32.const 0
                  i32.ne
                  local.set 0
                end
                local.get 3
                i32.const 0
                i32.store8 offset=236
                local.get 3
                local.get 0
                i32.store8 offset=185
                local.get 3
                i32.load offset=176
                local.set 0
                local.get 3
                i32.const 244
                i32.add
                local.tee 9
                i32.const 0
                i32.const 304
                memory.fill
                local.get 3
                local.get 3
                i32.load offset=52
                i32.store offset=240
                local.get 3
                local.get 0
                i32.load offset=536
                i32.load offset=380
                i32.const 65536000
                call $fn_295
                i32.store offset=252
                local.get 3
                local.get 0
                i32.load offset=536
                local.tee 5
                i32.load offset=384
                i32.const 16
                i32.shl
                i32.store offset=256
                local.get 3
                local.get 5
                i32.load offset=388
                i32.const 16
                i32.shl
                i32.store offset=260
                local.get 5
                i32.const 188
                i32.add
                local.set 8
                local.get 5
                i32.load8_u offset=187
                local.set 17
                local.get 5
                i32.load8_u offset=186
                local.set 12
                local.get 5
                i32.load8_u offset=185
                local.set 14
                local.get 5
                i32.load8_u offset=184
                local.set 1
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=520
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          br_table 1 (;@10;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 0 (;@11;) 3 (;@8;)
                        end
                        local.get 8
                        i32.load
                        i32.const -7864321
                        i32.gt_s
                        br_if 2 (;@8;)
                        local.get 5
                        i32.load offset=192
                        i32.const -7864321
                        i32.gt_s
                        br_if 2 (;@8;)
                        local.get 5
                        i32.load offset=196
                        i32.const 57671681
                        i32.lt_s
                        br_if 2 (;@8;)
                        local.get 5
                        i32.load offset=200
                        i32.const 57671681
                        i32.lt_s
                        br_if 2 (;@8;)
                      end
                      local.get 3
                      i32.const -7864321
                      i32.store offset=296
                      local.get 3
                      i32.const 49
                      i32.store offset=288
                      local.get 3
                      i32.const 50
                      i32.store offset=268
                      local.get 3
                      i32.const 1
                      i32.store8 offset=249
                      local.get 3
                      local.get 3
                      i32.load offset=240
                      local.tee 0
                      i32.store offset=304
                      local.get 3
                      local.get 0
                      i32.store offset=284
                      local.get 3
                      local.get 3
                      i32.load offset=232
                      i32.const 1
                      i32.shl
                      i32.const 57671681
                      i32.add
                      local.tee 1
                      i32.store offset=276
                      local.get 3
                      local.get 0
                      i64.extend_i32_s
                      local.tee 26
                      i64.const -7864321
                      i64.mul
                      local.tee 27
                      local.get 27
                      i64.const 63
                      i64.shr_s
                      i64.add
                      i64.const 32768
                      i64.add
                      i64.const 16
                      i64.shr_u
                      i32.wrap_i64
                      i32.const 32768
                      i32.add
                      i32.const -65536
                      i32.and
                      i32.const 32768
                      i32.sub
                      i32.store offset=300
                      local.get 3
                      local.get 1
                      i64.extend_i32_s
                      local.get 26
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
                      i32.const 32768
                      i32.add
                      i32.const -65536
                      i32.and
                      i32.const 32768
                      i32.or
                      i32.store offset=280
                      br 3 (;@6;)
                    end
                    local.get 1
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 6
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 308
                  i32.add
                  local.tee 16
                  local.get 3
                  i32.load offset=244
                  local.tee 2
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 0
                  local.get 5
                  i32.load offset=188
                  local.tee 6
                  i32.store
                  local.get 0
                  local.get 5
                  i32.load offset=192
                  local.tee 4
                  i32.store offset=4
                  block  ;; label = @8
                    local.get 4
                    local.get 6
                    i32.sub
                    local.tee 6
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      i32.const 0
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.const 1
                    i32.store8 offset=16
                    local.get 0
                    local.get 4
                    i32.store offset=8
                    local.get 9
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    i32.store
                  end
                  i32.const 2
                  local.set 4
                  local.get 1
                  i32.const 2
                  i32.le_u
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 16
                    local.get 2
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 0
                    local.get 8
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 10
                    i32.load
                    local.tee 13
                    i32.store
                    local.get 0
                    local.get 10
                    i32.load offset=4
                    local.tee 10
                    i32.store offset=4
                    local.get 10
                    local.get 13
                    i32.sub
                    local.tee 15
                    i32.const 0
                    i32.ge_s
                    if  ;; label = @9
                      local.get 0
                      local.get 10
                      local.get 3
                      i32.load offset=232
                      i32.const 1
                      i32.shl
                      local.tee 10
                      i32.add
                      i32.store offset=4
                      local.get 0
                      local.get 10
                      local.get 13
                      i32.add
                      local.tee 13
                      i32.store
                      local.get 0
                      i32.const 0
                      i32.store8 offset=16
                      local.get 0
                      local.get 13
                      i32.store offset=8
                      local.get 9
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      i32.store
                      local.get 15
                      local.get 6
                      local.get 6
                      local.get 15
                      i32.lt_s
                      select
                      local.set 6
                    end
                    local.get 4
                    i32.const 2
                    i32.add
                    local.tee 4
                    local.get 1
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                end
                local.get 14
                if  ;; label = @7
                  local.get 5
                  i32.const 244
                  i32.add
                  local.set 13
                  local.get 3
                  i32.const 308
                  i32.add
                  local.set 10
                  local.get 3
                  i32.load offset=244
                  local.set 1
                  i32.const 0
                  local.set 4
                  loop  ;; label = @8
                    local.get 10
                    local.get 1
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 0
                    local.get 13
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 2
                    i32.load
                    local.tee 8
                    i32.store
                    local.get 0
                    local.get 2
                    i32.load offset=4
                    local.tee 2
                    i32.store offset=4
                    local.get 2
                    local.get 8
                    i32.sub
                    local.tee 8
                    i32.const 0
                    i32.ge_s
                    if  ;; label = @9
                      local.get 0
                      i32.const 1
                      i32.store8 offset=16
                      local.get 0
                      local.get 2
                      i32.store offset=8
                      local.get 9
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      i32.store
                      local.get 8
                      local.get 6
                      local.get 6
                      local.get 8
                      i32.lt_s
                      select
                      local.set 6
                    end
                    local.get 4
                    i32.const 2
                    i32.add
                    local.tee 4
                    local.get 14
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                end
                i32.const 65536
                local.get 3
                i32.load offset=240
                call $fn_295
                local.set 14
                local.get 3
                i32.load offset=244
                local.tee 15
                if  ;; label = @7
                  local.get 5
                  i32.const 284
                  i32.add
                  local.set 16
                  local.get 5
                  i32.const 344
                  i32.add
                  local.set 18
                  local.get 3
                  i32.const 308
                  i32.add
                  local.set 19
                  i32.const 0
                  local.set 13
                  local.get 12
                  i32.const 3
                  i32.lt_u
                  local.set 20
                  loop  ;; label = @8
                    local.get 19
                    local.get 13
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 8
                    i32.load offset=8
                    local.set 4
                    block  ;; label = @9
                      local.get 8
                      i32.load8_u offset=16
                      if  ;; label = @10
                        i32.const 0
                        local.set 0
                        i32.const 2147483647
                        local.set 2
                        block  ;; label = @11
                          local.get 17
                          i32.eqz
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              local.get 18
                              local.get 0
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              local.tee 10
                              i32.sub
                              local.tee 1
                              local.get 1
                              i32.const 31
                              i32.shr_s
                              local.tee 1
                              i32.xor
                              local.get 1
                              i32.sub
                              local.tee 1
                              local.get 2
                              i32.ge_s
                              br_if 0 (;@13;)
                              local.get 1
                              local.get 14
                              i32.ge_s
                              br_if 0 (;@13;)
                              local.get 8
                              local.get 10
                              i32.store offset=8
                              local.get 1
                              local.set 2
                              local.get 4
                              local.get 10
                              i32.ne
                              br_if 0 (;@13;)
                              i32.const 0
                              local.set 2
                              br 2 (;@11;)
                            end
                            local.get 0
                            i32.const 2
                            i32.add
                            local.tee 0
                            local.get 17
                            i32.lt_u
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 12
                        i32.const 2
                        i32.lt_u
                        br_if 1 (;@9;)
                        local.get 4
                        local.get 5
                        i32.load offset=288
                        local.tee 0
                        i32.sub
                        local.tee 1
                        local.get 1
                        i32.const 31
                        i32.shr_s
                        local.tee 1
                        i32.xor
                        local.get 1
                        i32.sub
                        local.tee 1
                        local.get 2
                        i32.ge_s
                        br_if 1 (;@9;)
                        local.get 1
                        local.get 14
                        i32.ge_s
                        br_if 1 (;@9;)
                        local.get 8
                        local.get 0
                        i32.store offset=8
                        br 1 (;@9;)
                      end
                      local.get 20
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=232
                      i32.const 1
                      i32.shl
                      local.set 21
                      i32.const 2
                      local.set 0
                      i32.const 2147483647
                      local.set 2
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          local.get 16
                          local.get 0
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.get 21
                          i32.add
                          local.tee 10
                          i32.sub
                          local.tee 1
                          local.get 1
                          i32.const 31
                          i32.shr_s
                          local.tee 1
                          i32.xor
                          local.get 1
                          i32.sub
                          local.tee 1
                          local.get 2
                          i32.ge_s
                          br_if 0 (;@11;)
                          local.get 1
                          local.get 14
                          i32.ge_s
                          br_if 0 (;@11;)
                          local.get 8
                          local.get 10
                          i32.store offset=8
                          local.get 1
                          local.set 2
                          local.get 4
                          local.get 10
                          i32.eq
                          br_if 2 (;@9;)
                        end
                        local.get 0
                        i32.const 2
                        i32.add
                        local.tee 0
                        local.get 12
                        i32.lt_u
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 13
                    i32.const 1
                    i32.add
                    local.tee 13
                    local.get 15
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.load offset=252
                local.set 0
                block  ;; label = @7
                  local.get 6
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 65536
                  local.get 6
                  call $fn_295
                  local.get 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 3
                    i32.load offset=252
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 65536
                  local.get 6
                  call $fn_295
                  local.tee 0
                  i32.store offset=252
                end
                local.get 0
                local.get 3
                i32.load offset=240
                local.tee 1
                i32.gt_s
                if  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.store8 offset=248
                  local.get 3
                  i32.const 32767
                  i32.const 39322
                  i32.const 39322
                  local.get 1
                  local.get 0
                  call $fn_400
                  local.tee 0
                  i32.sub
                  local.get 0
                  i32.const 6555
                  i32.lt_s
                  select
                  i32.store offset=264
                end
                local.get 11
                i32.load8_u
                if  ;; label = @7
                  local.get 3
                  i32.const 0
                  i32.store offset=264
                end
                local.get 9
                i32.load
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const 308
                i32.add
                local.set 2
                local.get 3
                i32.load offset=264
                local.tee 4
                i32.const 32768
                i32.add
                local.set 6
                local.get 3
                i64.load32_s offset=240
                local.set 26
                i32.const 0
                local.set 0
                local.get 5
                i32.const 5
                i32.ge_u
                if  ;; label = @7
                  local.get 5
                  local.get 5
                  i32.const 3
                  i32.and
                  local.tee 0
                  i32.const 4
                  local.get 0
                  select
                  i32.sub
                  local.set 0
                  local.get 26
                  i64x2.splat
                  local.set 23
                  local.get 6
                  i32x4.splat
                  local.set 24
                  local.get 4
                  i32x4.splat
                  local.set 25
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 2
                    local.get 1
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 9
                    local.get 24
                    local.get 23
                    local.get 2
                    local.get 1
                    i32.const 1
                    i32.or
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 8
                    i32.const 8
                    i32.add
                    local.get 9
                    v128.load32_zero offset=8
                    v128.load32_lane 1
                    i64x2.extend_low_i32x4_s
                    i64x2.mul
                    local.tee 22
                    local.get 22
                    i32.const 63
                    i64x2.shr_s
                    i64x2.add
                    v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                    i64x2.add
                    i32.const 16
                    i64x2.shr_u
                    local.get 23
                    local.get 2
                    local.get 1
                    i32.const 3
                    i32.or
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 11
                    i32.const 8
                    i32.add
                    local.get 2
                    local.get 1
                    i32.const 2
                    i32.or
                    i32.const 20
                    i32.mul
                    i32.add
                    local.tee 12
                    v128.load32_zero offset=8
                    v128.load32_lane 1
                    i64x2.extend_low_i32x4_s
                    i64x2.mul
                    local.tee 22
                    local.get 22
                    i32.const 63
                    i64x2.shr_s
                    i64x2.add
                    v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                    i64x2.add
                    i32.const 16
                    i64x2.shr_u
                    i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                    local.tee 22
                    i32x4.add
                    local.get 22
                    local.get 25
                    i32x4.sub
                    v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
                    i32x4.add
                    local.get 11
                    i32.const 16
                    i32.add
                    local.get 12
                    i32.const 16
                    i32.add
                    local.get 8
                    i32.const 16
                    i32.add
                    local.get 9
                    v128.load8_splat offset=16
                    v128.load8_lane 1
                    v128.load8_lane 2
                    v128.load8_lane 3
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    i8x16.eq
                    i16x8.extend_low_i8x16_s
                    i32x4.extend_low_i16x8_s
                    v128.bitselect
                    v128.const i32x4 0xffff0000 0xffff0000 0xffff0000 0xffff0000
                    v128.and
                    local.tee 22
                    v128.store32_lane offset=12 0
                    local.get 8
                    local.get 22
                    v128.store32_lane offset=12 1
                    local.get 12
                    local.get 22
                    v128.store32_lane offset=12 2
                    local.get 11
                    local.get 22
                    v128.store32_lane offset=12 3
                    local.get 1
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 0
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                loop  ;; label = @7
                  local.get 2
                  local.get 0
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 1
                  local.get 1
                  i64.load32_s offset=8
                  local.get 26
                  i64.mul
                  local.tee 27
                  local.get 27
                  i64.const 63
                  i64.shr_s
                  i64.add
                  i64.const 32768
                  i64.add
                  i64.const 16
                  i64.shr_u
                  i32.wrap_i64
                  local.tee 9
                  local.get 4
                  i32.sub
                  i32.const 32768
                  i32.add
                  local.get 6
                  local.get 9
                  i32.add
                  local.get 1
                  i32.load8_u offset=16
                  select
                  i32.const -65536
                  i32.and
                  i32.store offset=12
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              i32.load offset=4
              br_if 0 (;@5;)
              local.get 3
              i32.const 0
              i32.store8 offset=236
              local.get 3
              i32.const 0
              i32.store offset=160
              local.get 3
              i32.load8_u offset=185
              local.set 0
              local.get 3
              i32.load offset=172
              i32.load offset=12
              call $fn_1555
              local.get 3
              local.get 7
              i32.const 32
              i32.add
              local.tee 2
              local.get 3
              i32.const 144
              i32.add
              local.tee 1
              i64.const 0
              i32.const 0
              i32.const 0
              i32.const 0
              local.get 7
              i32.const 52
              i32.add
              local.tee 4
              call $fn_1787
              local.get 3
              i32.load offset=4
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=160
                i32.const 0
                i32.ge_s
                br_if 0 (;@6;)
                local.get 3
                i32.const 1
                i32.store8 offset=236
                local.get 3
                i32.const 0
                i32.store offset=160
                local.get 3
                i32.load offset=172
                i32.load offset=12
                call $fn_1555
                local.get 3
                local.get 2
                local.get 1
                i64.const 0
                i32.const 0
                i32.const 0
                i32.const 0
                local.get 4
                call $fn_1787
                local.get 3
                i32.load offset=4
                br_if 1 (;@5;)
              end
              local.get 3
              i32.load offset=172
              local.tee 9
              i32.load offset=20
              local.tee 0
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              i32.load16_u
              local.tee 5
              i32.const 2
              i32.ge_u
              if  ;; label = @6
                local.get 0
                i32.load offset=12
                local.get 5
                i32.const 1
                i32.shl
                i32.add
                i32.const 4
                i32.sub
                i32.load16_u
                i32.const 1
                i32.add
                local.set 1
                br 2 (;@4;)
              end
              i32.const 0
              local.set 1
              local.get 5
              br_if 1 (;@4;)
              local.get 0
              i32.load16_u offset=2
              local.set 2
              i32.const 1
              local.set 4
              br 2 (;@3;)
            end
            i32.const 3
            local.set 0
            br 3 (;@1;)
          end
          i32.const 0
          local.set 4
          local.get 1
          local.get 0
          i32.load16_u offset=2
          local.tee 2
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.const 1
          i32.sub
          i32.store16
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.const 65535
          i32.and
          local.tee 6
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 8
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.tee 11
          i32.load
          local.get 8
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.tee 8
          i32.const 8
          i32.sub
          i32.load
          i32.ne
          br_if 0 (;@3;)
          local.get 11
          i32.load offset=4
          local.get 8
          i32.const 4
          i32.sub
          i32.load
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.get 6
          i32.add
          i32.const 1
          i32.sub
          i32.load8_u
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.store16 offset=2
        end
        local.get 4
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.const 65535
        i32.and
        i32.const 1
        i32.sub
        local.tee 1
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.sub
          i32.store16 offset=2
          local.get 0
          local.get 5
          i32.const 1
          i32.sub
          i32.store16
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=12
        local.get 5
        i32.const 1
        i32.shl
        i32.add
        i32.const 2
        i32.sub
        local.get 1
        i32.store16
      end
      local.get 9
      i32.load offset=12
      call $fn_2628
      i32.const 3
      local.set 0
      local.get 3
      i32.load offset=4
      br_if 0 (;@1;)
      i32.const 0
      local.set 0
      local.get 3
      i32.load offset=172
      local.tee 1
      i32.load8_u offset=48
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=544
      local.get 7
      i32.load offset=52
      i32.const 32768
      i32.add
      i32.const 16
      i32.shr_s
      i32.store
    end
    local.get 7
    i32.const -64
    i32.sub
    global.set 0
    local.get 0)
  ;; Function 10485
  ;; Public source: t1_decoder_parse_metrics | third_party/externals/freetype/src/psaux/psaux.c | match: close
  ;; Initial table slot: 1676
  (func $fn_10485 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.store offset=1144
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 0
    local.get 1
    i32.store offset=1140
    i32.const 1140
    local.set 7
    local.get 0
    local.get 0
    i32.const 1140
    i32.add
    local.tee 9
    i32.store offset=1344
    local.get 0
    local.get 0
    i32.const 112
    i32.add
    local.tee 10
    i32.store offset=1136
    local.get 0
    local.get 1
    local.get 2
    i32.add
    local.tee 5
    i32.store offset=1148
    i32.const 160
    local.set 11
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        i32.const 1
        i32.add
        local.set 3
        local.get 0
        i32.load offset=1136
        local.set 8
        i32.const 22
        local.set 2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 1
                            i32.load8_u
                            local.tee 4
                            i32.const 1
                            i32.sub
                            br_table 11 (;@1;) 3 (;@9;) 11 (;@1;) 11 (;@1;) 11 (;@1;) 11 (;@1;) 11 (;@1;) 11 (;@1;) 11 (;@1;) 5 (;@7;) 4 (;@8;) 1 (;@11;) 0 (;@12;) 11 (;@1;) 11 (;@1;) 3 (;@9;) 3 (;@9;) 3 (;@9;) 3 (;@9;) 3 (;@9;) 11 (;@1;) 11 (;@1;) 3 (;@9;) 3 (;@9;) 3 (;@9;) 3 (;@9;) 3 (;@9;) 3 (;@9;) 3 (;@9;) 11 (;@1;) 11 (;@1;) 2 (;@10;)
                          end
                          i32.const 2
                          local.set 2
                          br 4 (;@7;)
                        end
                        local.get 3
                        local.get 5
                        i32.ge_u
                        br_if 9 (;@1;)
                        local.get 1
                        i32.const 2
                        i32.add
                        local.set 3
                        i32.const 20
                        local.set 4
                        i32.const 4
                        local.set 2
                        local.get 1
                        i32.load8_u offset=1
                        i32.const 7
                        i32.sub
                        br_table 3 (;@7;) 9 (;@1;) 9 (;@1;) 9 (;@1;) 9 (;@1;) 4 (;@6;) 9 (;@1;)
                      end
                      local.get 4
                      i32.const 255
                      i32.eq
                      br_if 4 (;@5;)
                    end
                    local.get 4
                    i32.const 32
                    i32.lt_u
                    br_if 7 (;@1;)
                    block  ;; label = @9
                      local.get 4
                      i32.const 246
                      i32.le_u
                      if  ;; label = @10
                        local.get 4
                        i32.const 139
                        i32.sub
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 2
                      i32.add
                      local.tee 2
                      local.get 5
                      i32.gt_u
                      br_if 8 (;@1;)
                      local.get 4
                      i32.const 8
                      i32.shl
                      local.set 1
                      local.get 3
                      i32.load8_u
                      local.set 3
                      local.get 4
                      i32.const 250
                      i32.le_u
                      if (result i32)  ;; label = @10
                        local.get 1
                        local.get 3
                        i32.add
                        i32.const 63124
                        i32.sub
                      else
                        i32.const 64148
                        local.get 1
                        local.get 3
                        i32.or
                        i32.sub
                      end
                      local.set 1
                      local.get 2
                      local.set 3
                    end
                    local.get 1
                    local.get 1
                    i32.const 16
                    i32.shl
                    local.get 6
                    select
                    local.set 1
                    local.get 6
                    i32.const 0
                    i32.ne
                    br 4 (;@4;)
                  end
                  i32.const 24
                  local.set 2
                end
                local.get 2
                local.set 4
                local.get 6
                br_if 5 (;@1;)
              end
              local.get 4
              i32.const 2
              i32.shl
              i32.const 161312
              i32.add
              i32.load
              local.tee 1
              local.get 8
              local.get 10
              i32.sub
              i32.const 2
              i32.shr_s
              i32.gt_s
              if  ;; label = @6
                i32.const 161
                return
              end
              local.get 8
              local.get 1
              i32.const 2
              i32.shl
              i32.sub
              local.set 2
              local.get 0
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.const 2
                          i32.sub
                          i32.const 1
                          i32.shr_u
                          br_table 4 (;@7;) 0 (;@11;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 10 (;@1;) 1 (;@10;) 2 (;@9;) 3 (;@8;) 10 (;@1;)
                        end
                        local.get 0
                        i32.const 1
                        i32.store offset=64
                        local.get 0
                        local.get 2
                        i32.load
                        local.get 0
                        i32.load offset=32
                        i32.add
                        i32.store offset=32
                        local.get 0
                        local.get 2
                        i32.load offset=4
                        local.get 0
                        i32.load offset=36
                        i32.add
                        i32.store offset=36
                        local.get 0
                        local.get 2
                        i32.load offset=8
                        i32.store offset=40
                        local.get 2
                        i32.load offset=12
                        br 4 (;@6;)
                      end
                      local.get 2
                      local.get 2
                      i32.load
                      local.get 2
                      i32.load offset=4
                      call $fn_295
                      i32.store
                      local.get 2
                      i32.const 4
                      i32.add
                      local.set 2
                      i32.const 0
                      local.set 6
                      local.get 3
                      local.set 1
                      br 6 (;@3;)
                    end
                    local.get 2
                    i32.load16_s offset=2
                    local.set 1
                    local.get 0
                    i32.load offset=1376
                    local.tee 4
                    if  ;; label = @9
                      local.get 1
                      local.get 4
                      call $fn_2627
                      local.tee 1
                      i32.eqz
                      br_if 8 (;@1;)
                      local.get 1
                      i32.load
                      local.set 1
                    end
                    local.get 1
                    i32.const 0
                    i32.lt_s
                    br_if 7 (;@1;)
                    local.get 1
                    local.get 0
                    i32.load offset=1364
                    i32.ge_s
                    br_if 7 (;@1;)
                    local.get 7
                    i32.const 1320
                    i32.gt_s
                    br_if 7 (;@1;)
                    local.get 9
                    local.get 3
                    i32.store
                    local.get 0
                    local.get 7
                    i32.const 12
                    i32.add
                    local.tee 7
                    i32.add
                    local.tee 3
                    local.get 1
                    i32.const 2
                    i32.shl
                    local.tee 4
                    local.get 0
                    i32.load offset=1368
                    i32.add
                    local.tee 5
                    i32.load
                    local.tee 1
                    i32.store offset=4
                    block (result i32)  ;; label = @9
                      local.get 0
                      i32.load offset=1372
                      local.tee 8
                      if  ;; label = @10
                        local.get 1
                        local.get 4
                        local.get 8
                        i32.add
                        i32.load
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 3
                      local.get 1
                      local.get 0
                      i32.load offset=1360
                      local.tee 4
                      i32.const 0
                      local.get 4
                      i32.const 0
                      i32.gt_s
                      select
                      i32.add
                      local.tee 1
                      i32.store offset=4
                      local.get 5
                      i32.load offset=4
                    end
                    local.set 5
                    local.get 3
                    local.get 1
                    i32.store
                    local.get 3
                    local.get 5
                    i32.store offset=8
                    local.get 1
                    i32.eqz
                    br_if 7 (;@1;)
                    local.get 0
                    local.get 3
                    i32.store offset=1344
                    br 5 (;@3;)
                  end
                  local.get 7
                  i32.const 1141
                  i32.lt_s
                  br_if 6 (;@1;)
                  local.get 0
                  local.get 7
                  i32.const 12
                  i32.sub
                  local.tee 7
                  i32.add
                  local.tee 3
                  i32.load offset=8
                  local.set 5
                  local.get 3
                  i32.load
                  local.set 1
                  local.get 0
                  local.get 3
                  i32.store offset=1344
                  br 4 (;@3;)
                end
                local.get 0
                i32.const 1
                i32.store offset=64
                local.get 0
                local.get 2
                i32.load
                local.get 0
                i32.load offset=32
                i32.add
                i32.store offset=32
                local.get 0
                local.get 2
                i32.load offset=4
                i32.store offset=40
                i32.const 0
              end
              i32.store offset=44
              i32.const 0
              local.set 11
              br 4 (;@1;)
            end
            local.get 1
            i32.const 5
            i32.add
            local.tee 3
            local.get 5
            i32.gt_u
            br_if 3 (;@1;)
            local.get 1
            i32.load offset=1 align=1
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
            local.tee 1
            i32.const 32001
            i32.sub
            i32.const -64002
            i32.le_u
            if  ;; label = @5
              local.get 6
              local.set 2
              i32.const 1
              local.get 2
              i32.eqz
              br_if 1 (;@4;)
              drop
              br 4 (;@1;)
            end
            local.get 1
            local.get 1
            i32.const 16
            i32.shl
            local.get 6
            select
            local.set 1
            local.get 6
            i32.const 0
            i32.ne
          end
          local.set 6
          local.get 8
          local.get 10
          i32.sub
          i32.const 1020
          i32.gt_s
          br_if 2 (;@1;)
          local.get 8
          local.get 1
          i32.store
          local.get 8
          i32.const 4
          i32.add
          local.set 2
          local.get 3
          local.set 1
        end
        local.get 0
        local.get 2
        i32.store offset=1136
        local.get 0
        local.get 7
        i32.add
        local.set 9
        local.get 1
        local.get 5
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 11)
  ;; Function 10486
  ;; Public source: t1_decoder_done | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1675
  (func $fn_10486 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load
    local.set 2
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=16
      local.tee 3
      v128.load align=4
      v128.store offset=108 align=4
      local.get 1
      local.get 3
      i32.load offset=16
      i32.store offset=124
    end
    local.get 0
    i32.load offset=1512
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=1508
      local.get 1
      call_indirect (type 0)
      local.get 0
      i32.load offset=1508
      local.tee 1
      if  ;; label = @2
        local.get 2
        local.get 1
        local.get 2
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=1508
    end)
  ;; Function 10487
  ;; Public source: t1_decoder_init | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1674
  (func $fn_10487 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 0
    i32.const 1516
    memory.fill
    local.get 1
    i32.load offset=96
    i32.const 34142
    i32.const 1
    call $fn_978
    local.tee 9
    i32.eqz
    if  ;; label = @1
      i32.const 7
      return
    end
    local.get 0
    i32.const 1
    i32.store8 offset=68
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 0
    local.get 9
    i32.store offset=1348
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 1
    i32.load offset=100
    i32.store
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.load offset=156
      i32.load
      local.tee 9
      i32.store offset=12
      local.get 0
      local.get 9
      i32.const 56
      i32.add
      i32.store offset=20
      local.get 0
      local.get 9
      i32.const 20
      i32.add
      i32.store offset=16
      local.get 9
      call $fn_1555
      local.get 2
      i32.load offset=40
      i32.load
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=72
      local.get 0
      local.get 2
      i32.store offset=76
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.load offset=156
      i32.load offset=36
      i32.store offset=72
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 0
    i64.const 0
    i64.store offset=40 align=4
    local.get 0
    i32.const 921768
    v128.load align=4
    v128.store offset=80 align=4
    local.get 0
    i32.const 921784
    v128.load align=4
    v128.store offset=96 align=4
    local.get 0
    local.get 1
    i32.load offset=16
    i32.store offset=1352
    local.get 0
    local.get 7
    i32.store offset=1472
    local.get 0
    local.get 4
    i32.store offset=1356
    local.get 0
    local.get 8
    i32.store offset=1476
    local.get 0
    local.get 5
    i32.store offset=1468
    local.get 0
    i32.const 921800
    v128.load align=4
    v128.store offset=1480 align=4
    i32.const 0)
  ;; Function 10488
  ;; Public source: t1_builder_start_point | third_party/externals/freetype/src/psaux/psaux.c | match: close
  ;; Initial table slot: 1672
  (func $fn_10488 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 3
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=64
      i32.const 3
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 3
        i32.store offset=64
        local.get 0
        i32.load offset=20
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        block (result i32)  ;; label = @3
          local.get 0
          i32.load8_u offset=68
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            local.tee 4
            i32.load16_u offset=56
            local.get 4
            i32.load16_u offset=20
            i32.add
            local.get 4
            i32.load offset=8
            i32.ge_u
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.const 1
              call $fn_727
              local.tee 4
              br_if 4 (;@1;)
            end
            i32.const 1
            local.get 3
            i32.load16_u
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            drop
            local.get 3
            i32.load offset=12
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            i32.const 2
            i32.sub
            local.get 3
            i32.load16_u offset=2
            i32.const 1
            i32.sub
            i32.store16
          end
          local.get 3
          i32.load16_u
          i32.const 1
          i32.add
        end
        i32.store16
        local.get 0
        i32.load offset=12
        local.tee 3
        i32.load16_u offset=22
        local.get 3
        i32.load16_u offset=58
        i32.add
        i32.const 1
        i32.add
        local.get 3
        i32.load offset=4
        i32.gt_u
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.const 0
          call $fn_727
          local.tee 4
          br_if 2 (;@1;)
        end
        local.get 0
        i32.load offset=20
        local.set 3
        local.get 0
        i32.load8_u offset=68
        if  ;; label = @3
          local.get 3
          i32.load offset=8
          local.get 3
          i32.load offset=4
          local.get 3
          i32.load16_u offset=2
          local.tee 4
          i32.const 3
          i32.shl
          i32.add
          local.tee 5
          local.get 1
          local.get 1
          i32.const 31
          i32.shr_s
          i32.add
          i32.const 32768
          i32.add
          i32.const -65536
          i32.and
          i32.const 16
          i32.shr_s
          i32.store
          local.get 5
          local.get 2
          local.get 2
          i32.const 31
          i32.shr_s
          i32.add
          i32.const 32768
          i32.add
          i32.const -65536
          i32.and
          i32.const 16
          i32.shr_s
          i32.store offset=4
          local.get 4
          i32.add
          i32.const 1
          i32.store8
        end
        local.get 3
        local.get 3
        i32.load16_u offset=2
        i32.const 1
        i32.add
        i32.store16 offset=2
      end
      i32.const 0
      local.set 4
    end
    local.get 4)
  ;; Function 10489
  ;; Public source: t1_builder_add_contour | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1671
  (func $fn_10489 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=20
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 3
      return
    end
    block  ;; label = @1
      local.get 1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load8_u offset=68
        if  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 0
          i32.load16_u offset=56
          local.get 0
          i32.load16_u offset=20
          i32.add
          local.get 0
          i32.load offset=8
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.const 1
            call $fn_727
            local.tee 0
            br_if 3 (;@1;)
          end
          i32.const 1
          local.get 1
          i32.load16_u
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          drop
          local.get 1
          i32.load offset=12
          local.get 0
          i32.const 1
          i32.shl
          i32.add
          i32.const 2
          i32.sub
          local.get 1
          i32.load16_u offset=2
          i32.const 1
          i32.sub
          i32.store16
        end
        local.get 1
        i32.load16_u
        i32.const 1
        i32.add
      end
      i32.store16
      i32.const 0
      local.set 0
    end
    local.get 0)
  ;; Function 10490
  ;; Public source: t1_builder_add_point1 | third_party/externals/freetype/src/psaux/psaux.c | match: close
  ;; Initial table slot: 1670
  (func $fn_10490 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.load16_u offset=22
      local.get 3
      i32.load16_u offset=58
      i32.add
      i32.const 1
      i32.add
      local.get 3
      i32.load offset=4
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.const 0
        call $fn_727
        local.tee 3
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
      local.set 3
      local.get 0
      i32.load8_u offset=68
      if  ;; label = @2
        local.get 3
        i32.load offset=8
        local.get 3
        i32.load offset=4
        local.get 3
        i32.load16_u offset=2
        local.tee 4
        i32.const 3
        i32.shl
        i32.add
        local.tee 5
        local.get 1
        local.get 1
        i32.const 31
        i32.shr_s
        i32.add
        i32.const 32768
        i32.add
        i32.const -65536
        i32.and
        i32.const 16
        i32.shr_s
        i32.store
        local.get 5
        local.get 2
        local.get 2
        i32.const 31
        i32.shr_s
        i32.add
        i32.const 32768
        i32.add
        i32.const -65536
        i32.and
        i32.const 16
        i32.shr_s
        i32.store offset=4
        local.get 4
        i32.add
        i32.const 1
        i32.store8
      end
      local.get 3
      local.get 3
      i32.load16_u offset=2
      i32.const 1
      i32.add
      i32.store16 offset=2
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 10491
  ;; Public source: t1_builder_add_point | third_party/externals/freetype/src/psaux/psaux.c | match: close
  ;; Initial table slot: 1669
  (func $fn_10491 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=20
    local.set 4
    local.get 0
    i32.load8_u offset=68
    if  ;; label = @1
      local.get 4
      i32.load offset=8
      local.get 4
      i32.load offset=4
      local.get 4
      i32.load16_u offset=2
      local.tee 5
      i32.const 3
      i32.shl
      i32.add
      local.tee 6
      local.get 1
      local.get 1
      i32.const 31
      i32.shr_s
      i32.add
      i32.const 32768
      i32.add
      i32.const -65536
      i32.and
      i32.const 16
      i32.shr_s
      i32.store
      local.get 6
      local.get 2
      local.get 2
      i32.const 31
      i32.shr_s
      i32.add
      i32.const 32768
      i32.add
      i32.const -65536
      i32.and
      i32.const 16
      i32.shr_s
      i32.store offset=4
      local.get 5
      i32.add
      i32.const 1
      i32.const 2
      local.get 3
      select
      i32.store8
    end
    local.get 4
    local.get 4
    i32.load16_u offset=2
    i32.const 1
    i32.add
    i32.store16 offset=2)
  ;; Function 10492
  ;; Public source: t1_builder_init | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1666
  (func $fn_10492 (type 9) (param i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1
    i32.store8 offset=68
    local.get 0
    i32.const 0
    i32.store offset=64
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    local.get 1
    i32.load offset=100
    i32.store
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.load offset=156
      i32.load
      local.tee 1
      i32.store offset=12
      local.get 0
      local.get 1
      i32.const 56
      i32.add
      i32.store offset=20
      local.get 0
      local.get 1
      i32.const 20
      i32.add
      i32.store offset=16
      local.get 1
      call $fn_1555
      local.get 2
      i32.load offset=40
      i32.load
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=72
      local.get 0
      local.get 1
      i32.store offset=76
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.load offset=156
      i32.load offset=36
      i32.store offset=72
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 0
    i64.const 0
    i64.store offset=40 align=4
    local.get 0
    i32.const 921768
    v128.load align=4
    v128.store offset=80 align=4
    local.get 0
    i32.const 921784
    v128.load align=4
    v128.store offset=96 align=4)
  ;; Function 10493
  ;; Public source: ps_builder_init | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1664
  (func $fn_10493 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 0
    i64.const 0
    i64.store offset=48 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    local.get 1
    i32.load
    i32.store
    local.get 0
    local.get 1
    i32.load offset=4
    i32.store offset=4
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=8
    local.get 0
    local.get 1
    i32.load offset=12
    i32.store offset=12
    local.get 0
    local.get 1
    i32.load offset=16
    i32.store offset=16
    local.get 1
    i32.load offset=20
    local.set 5
    local.get 0
    local.get 1
    i32.const 48
    i32.add
    i32.store offset=40
    local.get 0
    local.get 1
    i32.const 40
    i32.add
    i32.store offset=36
    local.get 0
    local.get 1
    i32.const 32
    i32.add
    i32.store offset=32
    local.get 0
    local.get 1
    i32.const 28
    i32.add
    i32.store offset=28
    local.get 0
    local.get 1
    i32.const 24
    i32.add
    i32.store offset=24
    local.get 0
    local.get 5
    i32.store offset=20
    block (result i32)  ;; label = @1
      local.get 2
      if  ;; label = @2
        i32.const 69
        local.set 3
        i32.const 68
        local.set 4
        i32.const 70
        br 1 (;@1;)
      end
      local.get 1
      i32.load8_u offset=64
      local.set 6
      i32.const 66
      local.set 3
      i32.const 65
      local.set 4
      i32.const 67
    end
    local.set 5
    local.get 1
    local.get 4
    i32.add
    i32.load8_u
    local.set 4
    local.get 1
    local.get 3
    i32.add
    i32.load8_u
    local.set 3
    local.get 1
    local.get 5
    i32.add
    i32.load8_u
    local.set 1
    local.get 0
    i32.const 921760
    i64.load
    i64.store offset=52 align=4
    local.get 0
    local.get 2
    i32.store8 offset=48
    local.get 0
    local.get 1
    i32.store8 offset=47
    local.get 0
    local.get 3
    i32.store8 offset=46
    local.get 0
    local.get 4
    i32.store8 offset=45
    local.get 0
    local.get 6
    i32.store8 offset=44)
  ;; Function 10494
  ;; Public source: ps_parser_load_field_table | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1663
  (func $fn_10494 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 464
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i64.load offset=32 align=4
    i64.store offset=40
    local.get 4
    local.get 1
    v128.load offset=16 align=4
    v128.store offset=24 align=8
    local.get 4
    local.get 1
    v128.load align=4
    v128.store offset=8 align=8
    local.get 4
    i32.const 2
    i32.store offset=20
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        i32.const 7
        i32.sub
        br_table 0 (;@2;) 1 (;@1;) 1 (;@1;) 0 (;@2;) 1 (;@1;)
      end
      local.get 4
      i32.const 3
      i32.store offset=20
    end
    local.get 0
    local.get 4
    i32.const 452
    i32.add
    call $fn_1379
    block  ;; label = @1
      local.get 4
      i32.load offset=460
      i32.const 3
      i32.ne
      if  ;; label = @2
        i32.const 162
        local.set 7
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.set 8
      local.get 0
      local.get 4
      i32.load offset=452
      i32.const 1
      i32.add
      local.tee 5
      i32.store
      local.get 0
      i32.load offset=8
      local.set 9
      local.get 0
      local.get 4
      i32.load offset=456
      i32.const 1
      i32.sub
      local.tee 7
      i32.store offset=8
      block (result i32)  ;; label = @2
        local.get 4
        i32.const 48
        i32.add
        local.get 5
        local.get 7
        i32.ge_u
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 440
          i32.add
          call $fn_1379
          local.get 4
          i32.const 48
          i32.add
          local.get 5
          i32.add
          local.tee 6
          local.get 4
          i32.load offset=448
          i32.eqz
          br_if 1 (;@2;)
          drop
          local.get 5
          i32.const 383
          i32.le_u
          if  ;; label = @4
            local.get 6
            local.get 4
            i64.load offset=440 align=4
            i64.store align=4
            local.get 6
            local.get 4
            i32.load offset=448
            i32.store offset=8
          end
          local.get 5
          i32.const 12
          i32.add
          local.set 5
          local.get 0
          i32.load
          local.get 0
          i32.load offset=8
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 4
        i32.const 48
        i32.add
        local.get 5
        i32.add
      end
      local.get 0
      local.get 9
      i32.store offset=8
      local.get 0
      local.get 8
      i32.store
      local.get 4
      i32.const 48
      i32.add
      i32.sub
      local.tee 6
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const 162
        local.set 7
        br 1 (;@1;)
      end
      local.get 6
      i32.const 12
      i32.div_u
      local.tee 6
      local.get 1
      i32.load offset=28
      local.tee 5
      local.get 5
      local.get 6
      i32.gt_u
      select
      local.set 6
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        i32.const 7
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=32
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.get 1
        i32.add
        local.get 6
        i32.store8
      end
      block  ;; label = @2
        local.get 6
        if  ;; label = @3
          local.get 4
          i32.const 48
          i32.add
          local.set 5
          local.get 4
          i32.load offset=28
          local.set 1
          local.get 4
          i32.load8_u offset=32
          local.set 10
          loop  ;; label = @4
            local.get 0
            local.get 5
            i32.load
            i32.store
            local.get 0
            local.get 5
            i32.load offset=4
            i32.store offset=8
            local.get 0
            local.get 4
            i32.const 8
            i32.add
            local.get 2
            local.get 3
            local.get 4
            call $fn_5642
            local.tee 7
            br_if 2 (;@2;)
            local.get 4
            local.get 1
            local.get 10
            i32.add
            local.tee 1
            i32.store offset=28
            local.get 5
            i32.const 12
            i32.add
            local.set 5
            local.get 6
            i32.const 1
            i32.gt_s
            local.get 6
            i32.const 1
            i32.sub
            local.set 6
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 7
      end
      local.get 0
      local.get 9
      i32.store offset=8
      local.get 0
      local.get 8
      i32.store
    end
    local.get 4
    i32.const 464
    i32.add
    global.set 0
    local.get 7)
  ;; Function 10495
  ;; Public source: ps_parser_to_token_array | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1661
  (func $fn_10495 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 3
    i32.const -1
    i32.store
    local.get 0
    local.get 4
    i32.const 20
    i32.add
    call $fn_1379
    local.get 4
    i32.load offset=28
    i32.const 3
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load
      local.set 6
      local.get 0
      local.get 4
      i32.load offset=20
      i32.const 1
      i32.add
      local.tee 7
      i32.store
      local.get 0
      i32.load offset=8
      local.set 8
      local.get 0
      local.get 4
      i32.load offset=24
      i32.const 1
      i32.sub
      local.tee 9
      i32.store offset=8
      local.get 1
      local.set 5
      block  ;; label = @2
        local.get 7
        local.get 9
        i32.ge_u
        br_if 0 (;@2;)
        local.get 5
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 0
            local.get 4
            i32.const 8
            i32.add
            call $fn_1379
            local.get 4
            i32.load offset=16
            i32.eqz
            br_if 2 (;@2;)
            local.get 5
            i32.const 12
            i32.add
            local.set 5
            local.get 0
            i32.load
            local.get 0
            i32.load offset=8
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 8
          i32.add
          call $fn_1379
          local.get 4
          i32.load offset=16
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          local.get 5
          i32.gt_u
          if  ;; label = @4
            local.get 5
            local.get 4
            i64.load offset=8 align=4
            i64.store align=4
            local.get 5
            local.get 4
            i32.load offset=16
            i32.store offset=8
          end
          local.get 5
          i32.const 12
          i32.add
          local.set 5
          local.get 0
          i32.load
          local.get 0
          i32.load offset=8
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 5
      local.get 1
      i32.sub
      i32.const 12
      i32.div_s
      i32.store
      local.get 0
      local.get 8
      i32.store offset=8
      local.get 0
      local.get 6
      i32.store
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 10496
  ;; Public source: ps_parser_to_fixed_array | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1659
  (func $fn_10496 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.load offset=8
    call $fn_608
    local.get 0
    local.get 0
    i32.load offset=8
    local.get 1
    local.get 2
    local.get 3
    call $fn_1788)
  ;; Function 10497
  ;; Public source: ps_parser_to_coord_array | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1658
  (func $fn_10497 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=8
    call $fn_608
    local.get 0
    i32.load offset=8
    local.set 7
    local.get 5
    local.get 0
    i32.load
    local.tee 4
    i32.store offset=12
    block  ;; label = @1
      local.get 4
      local.get 7
      i32.ge_u
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load8_u
              local.tee 3
              i32.const 91
              i32.eq
              if (result i32)  ;; label = @6
                i32.const 93
              else
                local.get 3
                i32.const 123
                i32.ne
                br_if 1 (;@5;)
                i32.const 125
              end
              local.set 8
              local.get 5
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              i32.store offset=12
              local.get 2
              br_if 1 (;@4;)
              local.get 4
              local.get 7
              i32.ge_u
              br_if 4 (;@1;)
              loop  ;; label = @6
                local.get 5
                i32.const 12
                i32.add
                local.get 7
                call $fn_608
                local.get 7
                local.get 5
                i32.load offset=12
                local.tee 3
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  local.set 4
                  br 6 (;@1;)
                end
                local.get 8
                local.get 3
                i32.load8_u
                i32.eq
                br_if 4 (;@2;)
                local.get 5
                i32.const 12
                i32.add
                local.get 7
                i32.const 0
                call $fn_976
                drop
                local.get 5
                i32.load offset=12
                local.tee 4
                local.get 3
                i32.eq
                if  ;; label = @7
                  i32.const -1
                  local.set 6
                  br 6 (;@1;)
                end
                local.get 6
                i32.const 1
                i32.add
                local.set 6
                local.get 4
                local.get 7
                i32.lt_u
                br_if 0 (;@6;)
              end
              br 4 (;@1;)
            end
            local.get 5
            i32.const 12
            i32.add
            local.get 7
            call $fn_608
            local.get 5
            i32.load offset=12
            local.set 3
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            local.get 7
            i32.ge_u
            if  ;; label = @5
              local.get 3
              local.set 4
              br 4 (;@1;)
            end
            local.get 3
            i32.load8_u
            i32.eqz
            if  ;; label = @5
              br 3 (;@2;)
            end
            local.get 1
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 3
              local.set 4
              br 4 (;@1;)
            end
            local.get 2
            local.get 5
            i32.const 12
            i32.add
            local.get 7
            i32.const 0
            call $fn_976
            i32.const 16
            i32.shr_u
            i32.store16
            i32.const -1
            i32.const 1
            local.get 3
            local.get 5
            i32.load offset=12
            local.tee 4
            i32.eq
            select
            local.set 6
            br 3 (;@1;)
          end
          local.get 4
          local.get 7
          i32.ge_u
          br_if 2 (;@1;)
          local.get 1
          i32.const 0
          local.get 1
          i32.const 0
          i32.gt_s
          select
          local.set 1
          loop  ;; label = @4
            local.get 5
            i32.const 12
            i32.add
            local.get 7
            call $fn_608
            local.get 7
            local.get 5
            i32.load offset=12
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 3
              local.set 4
              br 4 (;@1;)
            end
            local.get 8
            local.get 3
            i32.load8_u
            i32.eq
            br_if 2 (;@2;)
            local.get 1
            local.get 6
            i32.eq
            if  ;; label = @5
              local.get 3
              local.set 4
              local.get 1
              local.set 6
              br 4 (;@1;)
            end
            local.get 2
            local.get 6
            i32.const 1
            i32.shl
            i32.add
            local.get 5
            i32.const 12
            i32.add
            local.get 7
            i32.const 0
            call $fn_976
            i32.const 16
            i32.shr_u
            i32.store16
            local.get 5
            i32.load offset=12
            local.tee 4
            local.get 3
            i32.eq
            if  ;; label = @5
              i32.const -1
              local.set 6
              br 4 (;@1;)
            end
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 4
            local.get 7
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 3
        local.get 7
        i32.ge_u
        if  ;; label = @3
          local.get 3
          local.set 4
          br 2 (;@1;)
        end
        local.get 3
        i32.load8_u
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 5
        i32.const 12
        i32.add
        local.get 7
        i32.const 0
        call $fn_976
        drop
        i32.const -1
        i32.const 1
        local.get 3
        local.get 5
        i32.load offset=12
        local.tee 4
        i32.eq
        select
        local.set 6
        br 1 (;@1;)
      end
      local.get 3
      i32.const 1
      i32.add
      local.set 4
    end
    local.get 0
    local.get 4
    i32.store
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 10498
  ;; Public source: ps_parser_to_bytes | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1657
  (func $fn_10498 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=8
    call $fn_608
    local.get 5
    local.get 0
    i32.load
    local.tee 6
    i32.store offset=12
    block  ;; label = @1
      local.get 6
      local.get 0
      i32.load offset=8
      local.tee 8
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      block (result i32)  ;; label = @2
        local.get 4
        if  ;; label = @3
          i32.const 3
          local.set 7
          local.get 6
          i32.load8_u
          i32.const 60
          i32.ne
          br_if 2 (;@1;)
          local.get 5
          local.get 6
          i32.const 1
          i32.add
          i32.store offset=12
          local.get 3
          local.get 5
          i32.const 12
          i32.add
          local.get 8
          local.get 1
          local.get 2
          call $fn_5643
          i32.store
          local.get 0
          local.get 5
          i32.load offset=12
          local.tee 1
          i32.store
          local.get 0
          i32.load offset=8
          local.get 1
          i32.gt_u
          if  ;; label = @4
            local.get 1
            i32.load8_u
            i32.const 62
            i32.ne
            br_if 3 (;@1;)
          end
          local.get 1
          i32.const 1
          i32.add
          br 1 (;@2;)
        end
        local.get 3
        local.get 5
        i32.const 12
        i32.add
        local.get 8
        local.get 1
        local.get 2
        call $fn_5643
        i32.store
        local.get 5
        i32.load offset=12
      end
      i32.store
      i32.const 0
      local.set 7
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 10499
  ;; Public source: ps_parser_to_fixed | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1656
  (func $fn_10499 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.load offset=8
    call $fn_608
    local.get 0
    local.get 0
    i32.load offset=8
    local.get 1
    call $fn_976)

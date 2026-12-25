  ;; Function 10500
  ;; Public source: ps_parser_to_int | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1655
  (func $fn_10500 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=8
    call $fn_608
    local.get 0
    i32.load offset=8
    local.set 3
    local.get 1
    local.get 0
    i32.load
    local.tee 4
    i32.store offset=12
    local.get 1
    i32.const 12
    i32.add
    local.tee 7
    local.get 3
    i32.const 10
    call $fn_1133
    local.set 5
    block  ;; label = @1
      local.get 4
      local.get 1
      i32.load offset=12
      local.tee 2
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        local.get 3
        i32.ge_u
        br_if 0 (;@2;)
        local.get 2
        i32.load8_u
        i32.const 35
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.const 1
        i32.add
        local.tee 4
        i32.store offset=12
        local.get 7
        local.get 3
        local.get 5
        call $fn_1133
        local.set 5
        local.get 4
        local.get 1
        i32.load offset=12
        local.tee 2
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store
      local.get 5
      local.set 6
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 6)
  ;; Function 10501
  ;; Public source: ps_parser_skip_spaces | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1653
  (func $fn_10501 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load offset=8
    call $fn_608)
  ;; Function 10502
  ;; Public source: ps_parser_init | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1651
  (func $fn_10502 (type 6) (param i32 i32 i32 i32)
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 3
    i32.store offset=16
    local.get 0
    local.get 1
    i32.store
    local.get 0
    i32.const 921708
    v128.load align=4
    v128.store offset=20 align=4
    local.get 0
    i32.const 921724
    v128.load align=4
    v128.store offset=36 align=4
    local.get 0
    i32.const 921740
    v128.load align=4
    v128.store offset=52 align=4
    local.get 0
    i32.const 921756
    i32.load
    i32.store offset=68)
  ;; Function 10503
  ;; Public source: ps_table_release | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1650
  (func $fn_10503 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    i32.const -559038737
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=28
      local.set 1
      local.get 0
      i32.load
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
      i32.store
      local.get 0
      i32.load offset=20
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
      i32.store offset=20
      local.get 0
      i32.load offset=24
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
      i32.store offset=12
      local.get 0
      i32.const 0
      i32.store offset=24
    end)
  ;; Function 10504
  ;; Public source: ps_table_add | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1649
  (func $fn_10504 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    i32.const 6
    local.set 5
    block  ;; label = @1
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=16
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 7
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 3
        i32.add
        local.tee 4
        local.get 0
        i32.load offset=8
        local.tee 8
        i32.le_u
        if  ;; label = @3
          local.get 7
          local.set 4
          br 1 (;@2;)
        end
        i32.const -1
        local.get 2
        local.get 7
        i32.sub
        local.tee 9
        local.get 9
        i32.const 0
        i32.lt_s
        select
        local.set 11
        local.get 8
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 6
          i32.const 2
          i32.shr_u
          i32.add
          i32.const 1024
          i32.add
          i32.const -1024
          i32.and
          local.tee 6
          local.get 4
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 0
        i32.load offset=28
        i32.const 1
        local.get 8
        local.get 6
        local.get 7
        local.get 10
        i32.const 12
        i32.add
        call $fn_365
        local.tee 4
        i32.store
        local.get 10
        i32.load offset=12
        local.tee 5
        br_if 1 (;@1;)
        i32.const -1
        local.get 11
        local.get 8
        local.get 9
        i32.le_u
        select
        local.set 8
        block  ;; label = @3
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          local.get 7
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          local.tee 9
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=20
          local.tee 5
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          local.set 4
          loop  ;; label = @4
            local.get 5
            i32.load
            local.tee 9
            if  ;; label = @5
              local.get 5
              local.get 0
              i32.load
              local.get 9
              local.get 7
              i32.sub
              i32.add
              i32.store
            end
            local.get 5
            i32.const 4
            i32.add
            local.tee 5
            local.get 4
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load
          local.set 4
        end
        local.get 0
        local.get 6
        i32.store offset=8
        local.get 2
        local.get 4
        local.get 8
        i32.add
        local.get 8
        i32.const 0
        i32.lt_s
        select
        local.set 2
      end
      i32.const 0
      local.set 5
      local.get 1
      i32.const 2
      i32.shl
      local.tee 1
      local.get 0
      i32.load offset=20
      i32.add
      local.get 4
      local.get 0
      i32.load offset=4
      local.tee 6
      i32.add
      i32.const 0
      local.get 4
      select
      i32.store
      local.get 0
      i32.load offset=24
      local.get 1
      i32.add
      local.get 3
      i32.store
      local.get 0
      local.get 3
      if (result i32)  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 0
          i32.load
          local.get 6
          i32.add
          local.get 2
          local.get 3
          memory.copy
        end
        local.get 0
        i32.load offset=4
      else
        local.get 6
      end
      local.get 3
      i32.add
      i32.store offset=4
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 10505
  ;; Public source: ps_table_done | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1648
  (func $fn_10505 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=28
    i32.const 1
    local.get 0
    i32.load offset=8
    local.get 0
    i32.load offset=4
    local.tee 5
    local.get 0
    i32.load
    local.tee 3
    local.get 2
    i32.const 12
    i32.add
    call $fn_365
    local.tee 1
    i32.store
    local.get 2
    i32.load offset=12
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.tee 4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=20
        local.tee 1
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 1
          i32.load
          local.tee 6
          if  ;; label = @4
            local.get 1
            local.get 0
            i32.load
            local.get 6
            local.get 3
            i32.sub
            i32.add
            i32.store
          end
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 4
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 5
      i32.store offset=8
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10506
  ;; Public source: ps_table_new | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  ;; Initial table slot: 1647
  (func $fn_10506 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    local.get 2
    i32.store offset=28
    local.get 0
    local.get 2
    i32.const 4
    i32.const 0
    local.get 1
    i32.const 0
    local.get 3
    i32.const 12
    i32.add
    local.tee 4
    call $fn_365
    i32.store offset=20
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load offset=12
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.const 4
        i32.const 0
        local.get 1
        i32.const 0
        local.get 4
        call $fn_365
        i32.store offset=24
        local.get 3
        i32.load offset=12
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.store offset=16
        local.get 0
        i64.const -2401053092612145152
        i64.store offset=8 align=4
        local.get 0
        i64.const 0
        i64.store align=4
        local.get 0
        i32.const 921692
        v128.load align=4
        v128.store offset=32 align=4
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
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
      i32.store offset=20
      local.get 3
      i32.load offset=12
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10507
  ;; Initial table slot: 1640
  (func $fn_10507 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    i32.const 3
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=364
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=584
      local.set 1
      local.get 2
      i32.load offset=580
      local.set 3
      local.get 4
      i32.load offset=360
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=552
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=560
          local.get 4
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=564
          local.get 3
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          local.get 2
          i32.load offset=568
          local.get 3
          i32.const 2
          i32.shl
          call $fn_219
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.const 552
        i32.add
        local.get 4
        local.get 3
        local.get 1
        call $fn_5647
        local.tee 3
        br_if 1 (;@1;)
      end
      i32.const 3
      local.set 3
      local.get 0
      local.get 0
      i32.load offset=20
      i32.const 4
      i32.sub
      i32.load
      call $fn_1047
      local.tee 11
      local.get 0
      i32.load offset=24
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=556
      i32.load offset=8
      local.set 4
      local.get 10
      i32.const 0
      i32.store offset=12
      i32.const 161
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.get 0
        i32.load offset=16
        i32.sub
        i32.const 4
        i32.sub
        i32.const 2
        i32.shr_s
        local.tee 16
        local.get 2
        i32.load offset=572
        local.get 11
        i32.mul
        local.tee 17
        i32.lt_u
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.load offset=600
          local.tee 3
          local.get 2
          i32.load offset=596
          local.tee 12
          local.get 11
          i32.const 5
          i32.mul
          local.tee 6
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=592
          local.set 13
          local.get 2
          local.get 4
          i32.const 1
          local.get 3
          local.get 3
          local.get 6
          i32.add
          local.get 2
          i32.load offset=588
          local.tee 1
          local.get 10
          i32.const 12
          i32.add
          call $fn_276
          local.tee 5
          i32.store offset=588
          local.get 10
          i32.load offset=12
          local.tee 3
          br_if 1 (;@2;)
          local.get 2
          local.get 5
          local.get 2
          i32.load offset=596
          local.tee 12
          i32.add
          i32.store offset=592
          local.get 2
          local.get 2
          i32.load offset=600
          local.get 6
          i32.add
          i32.store offset=600
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 5
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          local.tee 4
          local.get 0
          i32.load offset=20
          local.tee 7
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 1
          i32.sub
          local.set 5
          block  ;; label = @4
            local.get 4
            i32.const -1
            i32.xor
            local.get 7
            local.get 4
            i32.const 4
            i32.add
            local.tee 14
            local.get 7
            local.get 14
            i32.gt_u
            select
            i32.add
            local.tee 3
            i32.const 12
            i32.lt_u
            if  ;; label = @5
              local.get 4
              local.set 3
              br 1 (;@4;)
            end
            local.get 4
            i32.const 12
            i32.add
            local.set 18
            local.get 4
            i32.const 8
            i32.add
            local.set 19
            local.get 4
            local.get 3
            i32.const 2
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 20
            i32.const 2147483644
            i32.and
            local.tee 15
            i32.const 2
            i32.shl
            i32.add
            local.set 3
            local.get 13
            i32x4.splat
            local.set 24
            local.get 1
            i32x4.splat
            local.set 25
            loop  ;; label = @5
              local.get 4
              local.get 8
              i32.const 2
              i32.shl
              local.tee 9
              i32.add
              local.tee 21
              v128.load align=4
              local.tee 22
              local.get 25
              i32x4.ge_u
              local.get 22
              local.get 24
              i32x4.lt_u
              v128.and
              local.tee 23
              i32x4.extract_lane 0
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 21
                local.get 22
                i32x4.extract_lane 0
                local.get 5
                i32.add
                i32.store
              end
              local.get 23
              i32x4.extract_lane 1
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 9
                local.get 14
                i32.add
                local.get 22
                i32x4.extract_lane 1
                local.get 5
                i32.add
                i32.store
              end
              local.get 23
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 9
                local.get 19
                i32.add
                local.get 22
                i32x4.extract_lane 2
                local.get 5
                i32.add
                i32.store
              end
              local.get 23
              i32x4.extract_lane 3
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 9
                local.get 18
                i32.add
                local.get 22
                i32x4.extract_lane 3
                local.get 5
                i32.add
                i32.store
              end
              local.get 8
              i32.const 4
              i32.add
              local.tee 8
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 15
            local.get 20
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load
              local.tee 4
              local.get 1
              i32.lt_u
              br_if 0 (;@5;)
              local.get 4
              local.get 13
              i32.ge_u
              br_if 0 (;@5;)
              local.get 3
              local.get 4
              local.get 5
              i32.add
              i32.store
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 7
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 2
        local.get 6
        local.get 12
        i32.add
        i32.store offset=596
        local.get 16
        local.get 17
        i32.sub
        local.tee 15
        local.get 11
        i32.add
        local.set 4
        local.get 11
        if (result i32)  ;; label = @3
          local.get 4
          local.set 3
          i32.const 0
          local.set 9
          loop  ;; label = @4
            local.get 2
            i32.load offset=576
            local.set 12
            local.get 0
            local.get 9
            local.get 15
            i32.add
            i32.const 2
            i32.shl
            local.tee 16
            local.get 0
            i32.load offset=16
            i32.add
            i32.load
            i32.const 0
            call $fn_1381
            local.set 6
            i32.const 1
            local.set 13
            local.get 2
            i32.load offset=572
            local.tee 14
            i32.const 2
            i32.ge_u
            if  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=16
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.tee 1
                    i32.load8_u
                    local.tee 5
                    i32.const 255
                    i32.ne
                    if  ;; label = @9
                      local.get 5
                      i32.const 30
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 0
                      i32.load offset=8
                      i32.const 0
                      i32.const 0
                      call $fn_2602
                      local.set 1
                      local.get 2
                      i32.load offset=572
                      local.set 14
                      br 2 (;@7;)
                    end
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
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1
                  i32.add
                  local.set 8
                  local.get 0
                  i32.load offset=8
                  local.set 7
                  block  ;; label = @8
                    block  ;; label = @9
                      block (result i32)  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 5
                              i32.const 28
                              i32.sub
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 1
                            i32.const 3
                            i32.add
                            local.get 7
                            i32.le_u
                            br_if 3 (;@9;)
                            local.get 7
                            local.get 8
                            i32.lt_u
                            br_if 3 (;@9;)
                            i32.const 0
                            local.set 1
                            br 5 (;@7;)
                          end
                          block  ;; label = @12
                            local.get 1
                            i32.const 5
                            i32.add
                            local.get 7
                            i32.le_u
                            br_if 0 (;@12;)
                            local.get 7
                            local.get 8
                            i32.lt_u
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 1
                            br 5 (;@7;)
                          end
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
                          br 1 (;@10;)
                        end
                        local.get 5
                        i32.const 246
                        i32.le_u
                        if  ;; label = @11
                          local.get 5
                          i32.const 16
                          i32.shl
                          i32.const 9109504
                          i32.sub
                          local.set 1
                          br 4 (;@7;)
                        end
                        local.get 7
                        local.get 8
                        i32.lt_u
                        local.get 1
                        i32.const 2
                        i32.add
                        local.get 7
                        i32.le_u
                        i32.or
                        local.set 1
                        local.get 5
                        i32.const 250
                        i32.le_u
                        if  ;; label = @11
                          local.get 1
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 1
                            br 5 (;@7;)
                          end
                          local.get 8
                          i32.load8_u
                          local.get 5
                          i32.const 8
                          i32.shl
                          i32.or
                          i32.const 63124
                          i32.sub
                          local.set 1
                          br 3 (;@8;)
                        end
                        local.get 1
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 1
                          br 4 (;@7;)
                        end
                        i32.const 64148
                        local.get 8
                        i32.load8_u
                        local.get 5
                        i32.const 8
                        i32.shl
                        i32.or
                        i32.sub
                      end
                      local.tee 1
                      i32.const 32767
                      i32.le_s
                      br_if 1 (;@8;)
                      i32.const 2147483647
                      local.set 1
                      br 2 (;@7;)
                    end
                    local.get 1
                    i32.load16_u offset=1 align=1
                    local.tee 1
                    i32.const 8
                    i32.shl
                    local.get 1
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.extend16_s
                    local.set 1
                  end
                  i32.const -2147483647
                  local.get 1
                  i32.const 16
                  i32.shl
                  local.get 1
                  i32.const -32767
                  i32.lt_s
                  select
                  local.set 1
                end
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 6
                local.get 12
                i32.const 4
                i32.add
                local.tee 12
                i64.load32_s
                local.get 1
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
                i32.add
                local.set 6
                local.get 13
                i32.const 1
                i32.add
                local.tee 13
                local.get 14
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=16
            local.get 16
            i32.add
            local.get 2
            i32.load offset=592
            local.tee 1
            i32.store
            local.get 2
            local.get 1
            i32.const 1
            i32.add
            i32.store offset=592
            local.get 1
            i32.const 255
            i32.store8
            local.get 2
            local.get 2
            i32.load offset=592
            local.tee 1
            i32.const 1
            i32.add
            i32.store offset=592
            local.get 1
            local.get 6
            i32.const 24
            i32.shr_u
            i32.store8
            local.get 2
            local.get 2
            i32.load offset=592
            local.tee 1
            i32.const 1
            i32.add
            i32.store offset=592
            local.get 1
            local.get 6
            i32.const 16
            i32.shr_u
            i32.store8
            local.get 2
            local.get 2
            i32.load offset=592
            local.tee 1
            i32.const 1
            i32.add
            i32.store offset=592
            local.get 1
            local.get 6
            i32.const 8
            i32.shr_u
            i32.store8
            local.get 2
            local.get 2
            i32.load offset=592
            local.tee 1
            i32.const 1
            i32.add
            i32.store offset=592
            local.get 1
            local.get 6
            i32.store8
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 10
          i32.load offset=12
        else
          i32.const 0
        end
        local.set 3
        local.get 0
        local.get 0
        i32.load offset=16
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.store offset=20
      end
      local.get 2
      i32.const 1
      i32.store8 offset=553
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 10508
  ;; Public source: cff_parse_vsindex | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1639
  (func $fn_10508 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    i32.const 3
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=364
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const 160
      local.set 1
      local.get 3
      i32.load8_u offset=553
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      local.get 0
      i32.load offset=16
      i32.load
      call $fn_1047
      i32.store offset=360
      i32.const 0
      local.set 1
    end
    local.get 1)
  ;; Function 10509
  ;; Public source: cff_parse_maxstack | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1638
  (func $fn_10509 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=32
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 3
      return
    end
    local.get 0
    local.get 0
    i32.load offset=16
    i32.load
    call $fn_1047
    drop
    local.get 1
    i32.const 513
    i32.store offset=180
    i32.const 0)
  ;; Function 10510
  ;; Public source: cff_parse_cid_ros | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1637
  (func $fn_10510 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 161
    local.set 1
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 12
    i32.add
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 1
      local.get 0
      local.get 2
      i32.load
      call $fn_1047
      i32.store offset=128
      local.get 1
      local.get 0
      local.get 2
      i32.load offset=4
      call $fn_1047
      i32.store offset=132
      local.get 1
      local.get 0
      local.get 2
      i32.load offset=8
      call $fn_1047
      i32.store offset=136
      i32.const 0
    else
      i32.const 161
    end)
  ;; Function 10511
  ;; Public source: cff_parse_multiple_master | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1636
  (func $fn_10511 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.const 20
    i32.add
    i32.lt_u
    if  ;; label = @1
      i32.const 161
      return
    end
    local.get 0
    i32.load offset=32
    local.set 2
    local.get 0
    local.get 1
    i32.load
    call $fn_1047
    local.tee 1
    i32.const 17
    i32.sub
    i32.const -15
    i32.lt_u
    if  ;; label = @1
      i32.const 3
      return
    end
    local.get 2
    local.get 1
    i32.store16 offset=172
    local.get 2
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=16
    i32.sub
    i32.const 2
    i32.shr_u
    i32.const 4
    i32.sub
    local.tee 2
    i32.store16 offset=174
    local.get 0
    local.get 2
    i32.store16 offset=38
    local.get 0
    local.get 1
    i32.store16 offset=36
    i32.const 0)
  ;; Function 10512
  ;; Public source: cff_parse_private_dict | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1635
  (func $fn_10512 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const 161
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.const 8
      i32.add
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.set 3
      i32.const 3
      local.set 1
      local.get 0
      local.get 2
      i32.load
      call $fn_1047
      local.tee 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      i32.store offset=116
      local.get 0
      local.get 2
      i32.load offset=4
      call $fn_1047
      local.tee 0
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.store offset=112
      i32.const 0
      local.set 1
    end
    local.get 1)
  ;; Function 10513
  ;; Initial table slot: 1634
  (func $fn_10513 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.const 16
    i32.add
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 3
      local.get 0
      local.get 2
      i32.load
      i32.const 0
      call $fn_1381
      local.tee 1
      i32.const 31
      i32.shr_s
      local.get 1
      i32.add
      i32.const 32768
      i32.add
      i32.const -65536
      i32.and
      i32.store offset=80
      local.get 3
      local.get 0
      local.get 2
      i32.load offset=4
      i32.const 0
      call $fn_1381
      local.tee 1
      i32.const 31
      i32.shr_s
      local.get 1
      i32.add
      i32.const 32768
      i32.add
      i32.const -65536
      i32.and
      i32.store offset=84
      local.get 3
      local.get 0
      local.get 2
      i32.load offset=8
      i32.const 0
      call $fn_1381
      local.tee 1
      i32.const 31
      i32.shr_s
      local.get 1
      i32.add
      i32.const 32768
      i32.add
      i32.const -65536
      i32.and
      i32.store offset=88
      local.get 3
      local.get 0
      local.get 2
      i32.load offset=12
      i32.const 0
      call $fn_1381
      local.tee 0
      i32.const 31
      i32.shr_s
      local.get 0
      i32.add
      i32.const 32768
      i32.add
      i32.const -65536
      i32.and
      i32.store offset=92
      i32.const 0
    else
      i32.const 161
    end)
  ;; Function 10514
  ;; Initial table slot: 1633
  (func $fn_10514 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 161
      local.get 0
      i32.load offset=20
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.const 24
      i32.add
      i32.lt_u
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.load offset=32
      local.tee 8
      i32.const 44
      i32.add
      local.set 9
      local.get 8
      i32.const 1
      i32.store8 offset=60
      i32.const -2147483648
      local.set 7
      i32.const 2147483647
      local.set 11
      loop  ;; label = @2
        local.get 6
        local.get 12
        i32.const 2
        i32.shl
        local.tee 1
        i32.add
        local.set 10
        local.get 0
        i32.load offset=8
        local.set 3
        local.get 6
        i32.const 32
        i32.add
        local.get 1
        i32.add
        block (result i32)  ;; label = @3
          local.get 4
          i32.load
          local.tee 1
          i32.load8_u
          local.tee 5
          i32.const 30
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.const 0
            local.get 10
            call $fn_2602
            br 1 (;@3;)
          end
          local.get 1
          i32.const 1
          i32.add
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.const 28
                      i32.sub
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;)
                    end
                    local.get 1
                    i32.const 3
                    i32.add
                    local.get 3
                    i32.le_u
                    br_if 3 (;@5;)
                    local.get 2
                    local.get 3
                    i32.gt_u
                    br_if 3 (;@5;)
                    i32.const 0
                    local.set 3
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    local.get 1
                    i32.const 5
                    i32.add
                    local.get 3
                    i32.le_u
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 3
                    i32.gt_u
                    br_if 0 (;@8;)
                    i32.const 0
                    local.set 3
                    br 4 (;@4;)
                  end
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
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 246
                i32.le_u
                if  ;; label = @7
                  local.get 5
                  i32.const 139
                  i32.sub
                  local.set 3
                  br 3 (;@4;)
                end
                local.get 1
                i32.const 2
                i32.add
                local.get 3
                i32.le_u
                local.get 2
                local.get 3
                i32.gt_u
                i32.or
                local.set 1
                local.get 5
                i32.const 250
                i32.le_u
                if  ;; label = @7
                  local.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 3
                    br 4 (;@4;)
                  end
                  local.get 2
                  i32.load8_u
                  local.get 5
                  i32.const 8
                  i32.shl
                  i32.or
                  i32.const 63124
                  i32.sub
                  local.set 3
                  br 3 (;@4;)
                end
                local.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 3
                  br 3 (;@4;)
                end
                i32.const 64148
                local.get 2
                i32.load8_u
                local.get 5
                i32.const 8
                i32.shl
                i32.or
                i32.sub
              end
              local.tee 3
              i32.const 32768
              i32.lt_s
              br_if 1 (;@4;)
              local.get 3
              block (result i32)  ;; label = @6
                i32.const 5
                local.get 3
                i32.const 100000
                i32.lt_u
                br_if 0 (;@6;)
                drop
                i32.const 6
                local.get 3
                i32.const 1000000
                i32.lt_u
                br_if 0 (;@6;)
                drop
                i32.const 7
                local.get 3
                i32.const 10000000
                i32.lt_u
                br_if 0 (;@6;)
                drop
                i32.const 8
                local.get 3
                i32.const 100000000
                i32.lt_u
                br_if 0 (;@6;)
                drop
                i32.const 9
                i32.const 10
                local.get 3
                i32.const 1000000000
                i32.lt_u
                select
              end
              local.tee 5
              i32.const 5
              i32.sub
              local.tee 2
              i32.const 2
              i32.shl
              i32.const 159568
              i32.add
              i32.load
              local.tee 1
              i32.div_s
              i32.const 32768
              i32.ge_s
              if  ;; label = @6
                local.get 10
                local.get 5
                i32.const 4
                i32.sub
                local.tee 1
                i32.store
                local.get 3
                local.get 1
                i32.const 2
                i32.shl
                i32.const 159568
                i32.add
                i32.load
                call $fn_295
                br 3 (;@3;)
              end
              local.get 10
              local.get 2
              i32.store
              local.get 3
              local.get 1
              call $fn_295
              br 2 (;@3;)
            end
            local.get 1
            i32.load8_u offset=2
            local.get 1
            i32.load8_u offset=1
            i32.const 8
            i32.shl
            i32.or
            local.set 3
          end
          local.get 10
          i32.const 0
          i32.store
          local.get 3
          i32.const 16
          i32.shl
        end
        local.tee 1
        i32.store
        local.get 1
        if  ;; label = @3
          local.get 10
          i32.load
          local.tee 1
          local.get 11
          local.get 1
          local.get 11
          i32.lt_s
          select
          local.set 11
          local.get 1
          local.get 7
          local.get 1
          local.get 7
          i32.gt_s
          select
          local.set 7
        end
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        i32.const 6
        i32.ne
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 7
        i32.const 1
        i32.sub
        i32.const -10
        i32.lt_u
        br_if 0 (;@2;)
        local.get 7
        local.get 11
        i32.sub
        i32.const 9
        i32.gt_u
        br_if 0 (;@2;)
        i32.const 0
        local.set 12
        i32.const 0
        local.set 3
        local.get 6
        i32.load offset=32
        local.tee 2
        if  ;; label = @3
          local.get 7
          local.get 6
          i32.load
          i32.sub
          i32.const 2
          i32.shl
          i32.const 159568
          i32.add
          i32.load
          local.tee 0
          i32.const 1
          i32.shr_s
          local.set 1
          local.get 2
          i32.const 0
          i32.lt_s
          if (result i32)  ;; label = @4
            i32.const -2147483648
            local.get 2
            local.get 1
            i32.sub
            local.get 1
            i32.const -2147483648
            i32.or
            local.get 2
            i32.ge_u
            select
          else
            i32.const 2147483647
            local.get 1
            local.get 2
            i32.add
            local.get 1
            i32.const 2147483647
            i32.xor
            local.get 2
            i32.le_u
            select
          end
          local.get 0
          i32.div_s
          local.set 3
        end
        local.get 6
        i32.load offset=36
        local.tee 2
        if  ;; label = @3
          local.get 7
          local.get 6
          i32.load offset=4
          i32.sub
          i32.const 2
          i32.shl
          i32.const 159568
          i32.add
          i32.load
          local.tee 0
          i32.const 1
          i32.shr_s
          local.set 1
          local.get 2
          i32.const 0
          i32.ge_s
          if (result i32)  ;; label = @4
            i32.const 2147483647
            local.get 1
            local.get 2
            i32.add
            local.get 1
            i32.const 2147483647
            i32.xor
            local.get 2
            i32.le_u
            select
          else
            i32.const -2147483648
            local.get 2
            local.get 1
            i32.sub
            local.get 1
            i32.const -2147483648
            i32.or
            local.get 2
            i32.ge_u
            select
          end
          local.get 0
          i32.div_s
          local.set 12
        end
        i32.const 0
        local.set 5
        i32.const 0
        local.set 2
        local.get 6
        i32.load offset=40
        local.tee 4
        if  ;; label = @3
          local.get 7
          local.get 6
          i32.load offset=8
          i32.sub
          i32.const 2
          i32.shl
          i32.const 159568
          i32.add
          i32.load
          local.tee 0
          i32.const 1
          i32.shr_s
          local.set 1
          local.get 4
          i32.const 0
          i32.ge_s
          if (result i32)  ;; label = @4
            i32.const 2147483647
            local.get 1
            local.get 4
            i32.add
            local.get 1
            i32.const 2147483647
            i32.xor
            local.get 4
            i32.le_u
            select
          else
            i32.const -2147483648
            local.get 4
            local.get 1
            i32.sub
            local.get 1
            i32.const -2147483648
            i32.or
            local.get 4
            i32.ge_u
            select
          end
          local.get 0
          i32.div_s
          local.set 2
        end
        local.get 6
        i32.load offset=44
        local.tee 4
        if  ;; label = @3
          local.get 7
          local.get 6
          i32.load offset=12
          i32.sub
          i32.const 2
          i32.shl
          i32.const 159568
          i32.add
          i32.load
          local.tee 0
          i32.const 1
          i32.shr_s
          local.set 1
          local.get 4
          i32.const 0
          i32.ge_s
          if (result i32)  ;; label = @4
            i32.const 2147483647
            local.get 1
            local.get 4
            i32.add
            local.get 1
            i32.const 2147483647
            i32.xor
            local.get 4
            i32.le_u
            select
          else
            i32.const -2147483648
            local.get 4
            local.get 1
            i32.sub
            local.get 1
            i32.const -2147483648
            i32.or
            local.get 4
            i32.ge_u
            select
          end
          local.get 0
          i32.div_s
          local.set 5
        end
        i32.const 0
        local.set 1
        i32.const 0
        local.set 11
        local.get 6
        i32.load offset=48
        local.tee 10
        if  ;; label = @3
          local.get 7
          local.get 6
          i32.load offset=16
          i32.sub
          i32.const 2
          i32.shl
          i32.const 159568
          i32.add
          i32.load
          local.tee 0
          i32.const 1
          i32.shr_s
          local.set 4
          local.get 10
          i32.const 0
          i32.ge_s
          if (result i32)  ;; label = @4
            i32.const 2147483647
            local.get 4
            local.get 10
            i32.add
            local.get 4
            i32.const 2147483647
            i32.xor
            local.get 10
            i32.le_u
            select
          else
            i32.const -2147483648
            local.get 10
            local.get 4
            i32.sub
            local.get 4
            i32.const -2147483648
            i32.or
            local.get 10
            i32.ge_u
            select
          end
          local.get 0
          i32.div_s
          local.set 11
        end
        local.get 6
        i32.load offset=52
        local.tee 4
        if  ;; label = @3
          local.get 7
          local.get 6
          i32.load offset=20
          i32.sub
          i32.const 2
          i32.shl
          i32.const 159568
          i32.add
          i32.load
          local.tee 0
          i32.const 1
          i32.shr_s
          local.set 1
          local.get 4
          i32.const 0
          i32.ge_s
          if (result i32)  ;; label = @4
            i32.const 2147483647
            local.get 1
            local.get 4
            i32.add
            local.get 1
            i32.const 2147483647
            i32.xor
            local.get 4
            i32.le_u
            select
          else
            i32.const -2147483648
            local.get 4
            local.get 1
            i32.sub
            local.get 1
            i32.const -2147483648
            i32.or
            local.get 4
            i32.ge_u
            select
          end
          local.get 0
          i32.div_s
          local.set 1
        end
        local.get 8
        local.get 12
        i32.store offset=52
        local.get 8
        local.get 3
        i32.store offset=44
        local.get 8
        local.get 1
        i32.store offset=72
        local.get 8
        local.get 11
        i32.store offset=68
        local.get 8
        local.get 5
        i32.store offset=56
        local.get 8
        local.get 2
        i32.store offset=48
        local.get 8
        i32.const 159568
        local.get 7
        i32.const 2
        i32.shl
        i32.sub
        i32.load
        i32.store offset=64
        i32.const 0
        local.set 5
        block  ;; label = @3
          local.get 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          i32.load offset=12
          local.tee 2
          local.get 2
          i32.const 31
          i32.shr_s
          local.tee 0
          i32.xor
          local.get 0
          i32.sub
          local.get 9
          i32.load offset=8
          local.tee 1
          local.get 1
          i32.const 31
          i32.shr_s
          local.tee 0
          i32.xor
          local.get 0
          i32.sub
          local.get 9
          v128.load64_zero align=4
          local.tee 13
          i32x4.abs
          local.tee 14
          i32x4.extract_lane 1
          local.get 14
          i32x4.extract_lane 0
          i32.or
          i32.or
          i32.or
          local.tee 0
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 13
          i32x4.extract_lane 1
          local.set 5
          local.get 13
          i32x4.extract_lane 0
          local.set 9
          local.get 0
          i32.const 32768
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 17
            local.get 0
            i32.clz
            i32.sub
            local.tee 0
            i32.shr_s
            local.set 2
            local.get 1
            local.get 0
            i32.shr_s
            local.set 1
            local.get 5
            local.get 0
            i32.shr_s
            local.set 5
            local.get 9
            local.get 0
            i32.shr_s
            local.set 9
          end
          local.get 2
          local.get 9
          i32.mul
          local.get 1
          local.get 5
          i32.mul
          i32.sub
          local.tee 0
          local.get 0
          i32.const 31
          i32.shr_s
          local.tee 0
          i32.xor
          local.get 0
          i32.sub
          local.get 1
          local.get 1
          i32.mul
          local.get 2
          local.get 2
          i32.mul
          i32.add
          local.get 5
          local.get 5
          i32.mul
          i32.add
          local.get 9
          local.get 9
          i32.mul
          i32.add
          i32.const 5
          i32.shr_u
          i32.gt_u
          local.set 5
        end
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        br 1 (;@1;)
      end
      local.get 8
      i32.const 0
      i32.store offset=72
      local.get 8
      v128.const i32x4 0x00010000 0x00000000 0x00000000 0x00010000
      v128.store offset=44 align=4
      local.get 8
      i64.const 1
      i64.store offset=64 align=4
      i32.const 0
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 10515
  ;; Public source: cff_blend_check_vector | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1631
  (func $fn_10515 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load8_u
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.get 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.get 2
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=16
        local.get 2
        i32.const 2
        i32.shl
        call $fn_219
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 4
    end
    local.get 4)
  ;; Function 10516
  ;; Public source: cff_fd_select_get | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1630
  (func $fn_10516 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u
          br_table 0 (;@3;) 2 (;@1;) 2 (;@1;) 1 (;@2;) 2 (;@1;)
        end
        local.get 1
        local.get 2
        i32.add
        i32.load8_u
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=20
      local.get 1
      local.get 0
      i32.load offset=16
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=24
        local.set 4
        br 1 (;@1;)
      end
      local.get 2
      i32.const 2
      i32.add
      local.set 3
      local.get 2
      local.get 0
      i32.load offset=12
      i32.add
      local.set 6
      local.get 2
      i32.load8_u offset=1
      local.get 2
      i32.load8_u
      i32.const 8
      i32.shl
      i32.or
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.lt_u
        br_if 1 (;@1;)
        local.get 3
        i32.load8_u offset=2
        local.get 3
        i32.load8_u offset=1
        i32.const 8
        i32.shl
        i32.or
        local.tee 5
        local.get 1
        i32.gt_u
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.load8_u
          local.tee 4
          i32.store8 offset=24
          local.get 0
          local.get 5
          local.get 2
          i32.sub
          i32.store offset=20
          local.get 0
          local.get 2
          i32.store offset=16
          br 2 (;@1;)
        end
        local.get 5
        local.set 2
        local.get 3
        i32.const 3
        i32.add
        local.tee 3
        local.get 6
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 10517
  ;; Public source: cff_get_standard_encoding | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1628
  (func $fn_10517 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 255
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 1
      i32.shl
      i32.const 159056
      i32.add
      i32.load16_u
    else
      i32.const 0
    end)
  ;; Function 10518
  ;; Public source: cff_get_cid_from_glyph_index | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1625
  (func $fn_10518 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=752
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        i32.const 6
        local.set 0
        local.get 3
        i32.load offset=1500
        i32.const 65535
        i32.eq
        br_if 1 (;@1;)
        local.get 1
        local.get 3
        i32.load offset=20
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.load offset=1188
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.store
      end
      i32.const 0
      local.set 0
    end
    local.get 0)
  ;; Function 10519
  ;; Public source: cff_get_is_cid | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1624
  (func $fn_10519 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=752
    local.set 0
    local.get 1
    i32.const 0
    i32.store8
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=1500
      i32.const 65535
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.store8
    end
    i32.const 0)
  ;; Function 10520
  ;; Public source: cff_get_ros | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1623
  (func $fn_10520 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=752
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        i32.const 6
        local.get 4
        i32.load offset=1500
        local.tee 5
        i32.const 65535
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 1
        if  ;; label = @3
          local.get 4
          i32.load offset=3092
          local.tee 0
          i32.eqz
          if  ;; label = @4
            local.get 4
            block (result i32)  ;; label = @5
              local.get 5
              i32.const 391
              i32.ge_u
              if  ;; label = @6
                i32.const 0
                local.get 5
                i32.const 391
                i32.sub
                local.tee 0
                local.get 4
                i32.load offset=1356
                i32.ge_u
                br_if 1 (;@5;)
                drop
                local.get 4
                i32.load offset=1360
                local.get 0
                i32.const 2
                i32.shl
                i32.add
                i32.load
                br 1 (;@5;)
              end
              i32.const 0
              local.get 4
              i32.load offset=3080
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 5
              local.get 0
              i32.load offset=20
              call_indirect (type 1)
            end
            local.tee 0
            i32.store offset=3092
          end
          local.get 1
          local.get 0
          i32.store
        end
        local.get 2
        if  ;; label = @3
          local.get 4
          i32.load offset=3096
          local.tee 0
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 0
            block  ;; label = @5
              local.get 4
              i32.load offset=1504
              local.tee 1
              i32.const 65535
              i32.eq
              br_if 0 (;@5;)
              local.get 1
              i32.const 391
              i32.ge_u
              if  ;; label = @6
                local.get 1
                i32.const 391
                i32.sub
                local.tee 1
                local.get 4
                i32.load offset=1356
                i32.ge_u
                br_if 1 (;@5;)
                local.get 4
                i32.load offset=1360
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              i32.load offset=3080
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 5
              i32.load offset=20
              call_indirect (type 1)
              local.set 0
            end
            local.get 4
            local.get 0
            i32.store offset=3096
          end
          local.get 2
          local.get 0
          i32.store
        end
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        i32.load offset=1508
        i32.store
      end
      i32.const 0
    end)
  ;; Function 10521
  ;; Public source: cff_get_cmap_info | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1622
  (func $fn_10521 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    i32.const 150
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 2
      i32.const 919060
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 919100
      i32.eq
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      local.get 0
      i32.load
      i32.load offset=96
      i32.load offset=4
      i32.const 29691
      call $fn_930
      i32.const 34133
      i32.const 0
      call $fn_978
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load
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
  ;; Function 10522
  ;; Public source: cff_get_name_index | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1621
  (func $fn_10522 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=96
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=752
      local.tee 2
      i32.load8_u offset=24
      i32.const 2
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.load offset=4
        i32.const 29691
        call $fn_930
        i32.const 31284
        i32.const 0
        call $fn_978
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=4
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 2
        call_indirect (type 3)
        return
      end
      local.get 4
      i32.const 34142
      i32.const 1
      call $fn_978
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=20
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 2
            i32.load offset=1188
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 0
            i32.const 391
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 391
              i32.sub
              local.tee 0
              local.get 2
              i32.load offset=1356
              i32.ge_u
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=1360
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              i32.load
              br 1 (;@4;)
            end
            local.get 0
            local.get 4
            i32.load offset=20
            call_indirect (type 1)
          end
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          call $fn_235
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 2
        i32.load offset=20
        i32.lt_u
        br_if 0 (;@2;)
      end
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 10523
  ;; Public source: cff_get_glyph_name | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1620
  (func $fn_10523 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=752
      local.tee 4
      i32.load8_u offset=24
      i32.const 2
      i32.eq
      if  ;; label = @2
        i32.const 11
        local.set 5
        local.get 0
        i32.load offset=96
        i32.load offset=4
        i32.const 29691
        call $fn_930
        i32.const 31284
        i32.const 0
        call $fn_978
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.load
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        call_indirect (type 8)
        return
      end
      local.get 4
      i32.load offset=3080
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i32.const 11
        return
      end
      local.get 4
      i32.load offset=1188
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 1
      i32.const 65535
      i32.eq
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        local.get 1
        i32.const 391
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 391
          i32.sub
          local.tee 0
          local.get 4
          i32.load offset=1356
          i32.ge_u
          br_if 2 (;@1;)
          local.get 4
          i32.load offset=1360
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          br 1 (;@2;)
        end
        local.get 1
        local.get 0
        i32.load offset=20
        call_indirect (type 1)
      end
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      local.get 3
      call $fn_5698
    end
    local.get 5)
  ;; Function 10524
  ;; Public source: cff_get_ps_name | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1619
  (func $fn_10524 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=752
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=8
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=580
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=96
      i32.load offset=4
      i32.const 29691
      call $fn_930
      i32.const 60612
      i32.const 0
      call $fn_978
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      call_indirect (type 1)
      return
    end
    local.get 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 2
    i32.load offset=1348)
  ;; Function 10525
  ;; Initial table slot: 1618
  (func $fn_10525 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    i32.const 9
    i32.shr_u
    i32.const 1
    i32.and)
  ;; Function 10526
  ;; Initial table slot: 1617
  (func $fn_10526 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=752
    local.set 4
    local.get 6
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=3128
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=100
        i32.const 2
        local.get 6
        i32.const 12
        i32.add
        call $fn_565
        local.set 3
        local.get 6
        i32.load offset=12
        local.tee 2
        br_if 1 (;@1;)
        local.get 3
        i32.const 0
        i32.store16
        block  ;; label = @3
          local.get 4
          i32.load offset=1496
          local.tee 0
          i32.const 65535
          i32.eq
          br_if 0 (;@3;)
          block (result i32)  ;; label = @4
            local.get 0
            i32.const 391
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 391
              i32.sub
              local.tee 0
              local.get 4
              i32.load offset=1356
              i32.ge_u
              br_if 2 (;@3;)
              local.get 4
              i32.load offset=1360
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              i32.load
              br 1 (;@4;)
            end
            local.get 4
            i32.load offset=3080
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            local.get 2
            i32.load offset=20
            call_indirect (type 1)
          end
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 60191
          call $via_make_webgl_gr_context_315
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 7
          i32.add
          local.tee 2
          i32.const 57903
          call $via_make_webgl_gr_context_315
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load8_u
                local.tee 5
                i32.const 48
                i32.sub
                i32.const 255
                i32.and
                i32.const 9
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  i32.load16_u
                  local.tee 5
                  i32.const 6551
                  i32.gt_u
                  br_if 2 (;@5;)
                  local.get 3
                  local.get 5
                  i32.const 10
                  i32.mul
                  local.tee 5
                  i32.store16
                  local.get 3
                  local.get 5
                  local.get 2
                  i32.load8_s
                  i32.add
                  i32.const 48
                  i32.sub
                  i32.store16
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 10
                i32.sub
                local.tee 5
                i32.const 22
                i32.gt_u
                br_if 1 (;@5;)
                i32.const 1
                local.get 5
                i32.shl
                i32.const 4194313
                i32.and
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 0
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 3
          i32.const 0
          i32.store16
        end
        local.get 4
        local.get 3
        i32.store offset=3128
        local.get 6
        i32.load offset=12
        local.set 2
      end
      local.get 1
      local.get 3
      i32.load16_u
      i32.store16
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10527
  ;; Public source: cff_ps_get_font_info | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1616
  (func $fn_10527 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=752
    local.set 2
    local.get 6
    i32.const 0
    i32.store offset=12
    i32.const 6
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=772
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=3088
      local.tee 5
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=100
        i32.const 32
        local.get 6
        i32.const 12
        i32.add
        call $fn_565
        local.set 5
        local.get 6
        i32.load offset=12
        local.tee 3
        br_if 1 (;@1;)
        i32.const 0
        local.set 3
        local.get 5
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 2
          i32.load offset=1372
          local.tee 4
          i32.const 65535
          i32.eq
          br_if 0 (;@3;)
          drop
          local.get 4
          i32.const 391
          i32.ge_u
          if  ;; label = @4
            i32.const 0
            local.get 4
            i32.const 391
            i32.sub
            local.tee 4
            local.get 2
            i32.load offset=1356
            i32.ge_u
            br_if 1 (;@3;)
            drop
            local.get 2
            i32.load offset=1360
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            br 1 (;@3;)
          end
          i32.const 0
          local.get 2
          i32.load offset=3080
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 4
          local.get 0
          i32.load offset=20
          call_indirect (type 1)
        end
        i32.store
        block  ;; label = @3
          local.get 2
          i32.load offset=1376
          local.tee 0
          i32.const 65535
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.const 391
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 391
            i32.sub
            local.tee 0
            local.get 2
            i32.load offset=1356
            i32.ge_u
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=1360
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 3
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=3080
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.load offset=20
          call_indirect (type 1)
          local.set 3
        end
        local.get 5
        local.get 3
        i32.store offset=4
        i32.const 0
        local.set 3
        local.get 5
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 2
          i32.load offset=1384
          local.tee 4
          i32.const 65535
          i32.eq
          br_if 0 (;@3;)
          drop
          local.get 4
          i32.const 391
          i32.ge_u
          if  ;; label = @4
            i32.const 0
            local.get 4
            i32.const 391
            i32.sub
            local.tee 4
            local.get 2
            i32.load offset=1356
            i32.ge_u
            br_if 1 (;@3;)
            drop
            local.get 2
            i32.load offset=1360
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            br 1 (;@3;)
          end
          i32.const 0
          local.get 2
          i32.load offset=3080
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 4
          local.get 0
          i32.load offset=20
          call_indirect (type 1)
        end
        i32.store offset=8
        block  ;; label = @3
          local.get 2
          i32.load offset=1388
          local.tee 0
          i32.const 65535
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.const 391
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 391
            i32.sub
            local.tee 0
            local.get 2
            i32.load offset=1356
            i32.ge_u
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=1360
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 3
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=3080
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.load offset=20
          call_indirect (type 1)
          local.set 3
        end
        local.get 5
        local.get 3
        i32.store offset=12
        i32.const 0
        local.set 0
        block  ;; label = @3
          local.get 2
          i32.load offset=1392
          local.tee 3
          i32.const 65535
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          i32.const 391
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 391
            i32.sub
            local.tee 3
            local.get 2
            i32.load offset=1356
            i32.ge_u
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=1360
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 0
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=3080
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          i32.load offset=20
          call_indirect (type 1)
          local.set 0
        end
        local.get 5
        local.get 0
        i32.store offset=16
        local.get 5
        local.get 2
        i32.load offset=1400
        i32.store offset=20
        local.get 5
        local.get 2
        i32.load8_u offset=1396
        i32.store8 offset=24
        local.get 5
        local.get 2
        i32.load16_u offset=1404
        i32.store16 offset=26
        local.get 5
        local.get 2
        i32.load16_u offset=1406
        i32.store16 offset=28
        local.get 2
        local.get 5
        i32.store offset=3088
        local.get 6
        i32.load offset=12
        local.set 3
      end
      local.get 1
      local.get 5
      v128.load align=4
      v128.store align=4
      local.get 1
      local.get 5
      v128.load offset=16 align=4
      v128.store offset=16 align=4
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 10528
  ;; Initial table slot: 1615
  (func $fn_10528 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load offset=592
    i32.load offset=28
    call_indirect (type 0))
  ;; Function 10529
  ;; Initial table slot: 1614
  (func $fn_10529 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=592
    i32.load
    call_indirect (type 5))
  ;; Function 10530
  ;; Initial table slot: 1613
  (func $fn_10530 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=588
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=72
      call_indirect (type 0)
    end)
  ;; Function 10531
  ;; Initial table slot: 1612
  (func $fn_10531 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=588
    i32.load offset=68
    call_indirect (type 10))
  ;; Function 10532
  ;; Initial table slot: 1611
  (func $fn_10532 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=588
    i32.load offset=64
    call_indirect (type 2))
  ;; Function 10533
  ;; Initial table slot: 1610
  (func $fn_10533 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=588
    i32.load offset=60
    call_indirect (type 2))
  ;; Function 10534
  ;; Initial table slot: 1609
  (func $fn_10534 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=588
    i32.load offset=56
    call_indirect (type 8))
  ;; Function 10535
  ;; Initial table slot: 1608
  (func $fn_10535 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=588
    i32.load offset=52
    call_indirect (type 5))
  ;; Function 10536
  ;; Initial table slot: 1607
  (func $fn_10536 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=588
    i32.load offset=48
    call_indirect (type 10))
  ;; Function 10537
  ;; Initial table slot: 1606
  (func $fn_10537 (type 0) (param i32)
    local.get 0
    local.get 0
    i32.load offset=588
    i32.load offset=44
    call_indirect (type 0))
  ;; Function 10538
  ;; Initial table slot: 1605
  (func $fn_10538 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=588
    i32.load offset=40
    call_indirect (type 5))
  ;; Function 10539
  ;; Initial table slot: 1604
  (func $fn_10539 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=588
    i32.load offset=36
    call_indirect (type 5))
  ;; Function 10540
  ;; Initial table slot: 1603
  (func $fn_10540 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=588
    i32.load offset=32
    call_indirect (type 3))
  ;; Function 10541
  ;; Initial table slot: 1602
  (func $fn_10541 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=588
    i32.load offset=28
    call_indirect (type 3))
  ;; Function 10542
  ;; Initial table slot: 1601
  (func $fn_10542 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=588
    i32.load offset=24
    call_indirect (type 5))
  ;; Function 10543
  ;; Initial table slot: 1600
  (func $fn_10543 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=588
    i32.load offset=20
    call_indirect (type 5))
  ;; Function 10544
  ;; Initial table slot: 1599
  (func $fn_10544 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=588
    i32.load offset=16
    call_indirect (type 3))
  ;; Function 10545
  ;; Initial table slot: 1598
  (func $fn_10545 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=588
    i32.load offset=12
    call_indirect (type 5))
  ;; Function 10546
  ;; Initial table slot: 1597
  (func $fn_10546 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=588
    i32.load offset=8
    call_indirect (type 5))
  ;; Function 10547
  ;; Initial table slot: 1595
  (func $fn_10547 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.load8_u offset=8
      i32.const 2
      i32.and
      if (result i32)  ;; label = @2
        local.get 2
        local.get 1
        local.get 4
        i32.const 12
        i32.add
        local.get 2
        i32.load offset=580
        i32.load offset=112
        call_indirect (type 5)
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.load offset=12
          call $fn_5650
          drop
          br 2 (;@1;)
        end
        local.get 0
        i32.const -1
        i32.store offset=44
        local.get 0
        i32.load
      else
        local.get 2
      end
      local.get 1
      call $fn_3527
      local.tee 3
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.load offset=752
      local.tee 2
      i32.const 3076
      i32.add
      i32.load
      local.set 1
      i32.const 0
      local.set 3
      local.get 2
      i32.load
      i32.const 39924
      call $fn_930
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      call_indirect (type 1)
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.load offset=752
      local.tee 1
      i32.load offset=1436
      local.set 5
      local.get 0
      i32.load offset=40
      i32.load
      local.tee 6
      i32.load
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=20
      i32.const 0
      i32.const 0
      local.get 7
      i32.load offset=4
      call_indirect (type 9)
      local.get 1
      i32.load offset=2020
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 4
      i32.add
      local.set 8
      local.get 1
      i32.const 2024
      i32.add
      local.set 9
      loop  ;; label = @2
        local.get 0
        i32.load offset=16
        local.set 1
        block (result i32)  ;; label = @3
          local.get 9
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.const 2
          i32.shl
          local.tee 10
          i32.add
          i32.load
          i32.load offset=64
          local.tee 3
          local.get 5
          i32.ne
          if  ;; label = @4
            local.get 1
            local.get 5
            local.get 3
            call $fn_400
            local.set 1
            local.get 0
            i32.load offset=20
            local.get 5
            local.get 3
            call $fn_400
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=20
        end
        local.set 6
        i32.const 0
        local.set 3
        local.get 8
        local.get 10
        i32.add
        i32.load
        local.get 1
        local.get 6
        i32.const 0
        i32.const 0
        local.get 7
        i32.load offset=4
        call_indirect (type 9)
        local.get 2
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 10548
  ;; Initial table slot: 1594
  (func $fn_10548 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const 7
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 6
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 16
        i32.and
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load16_u offset=250
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=4
          i32.const 2147418112
          i32.and
          local.get 6
          i32.const 32768
          i32.and
          i32.or
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load8_u offset=780
          i32.const 2
          i32.and
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.load8_u offset=305
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=4
        i32.const 2147418112
        i32.and
        local.get 6
        i32.const 32768
        i32.and
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=780
        i32.const 16
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 7
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.and
      local.get 3
      i32.const 4
      i32.shr_u
      local.set 6
      i32.const 0
      local.set 7
      i32.const 0
      local.set 3
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.const -2
        i32.and
        local.set 9
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 6
          local.get 1
          local.get 3
          i32.add
          local.get 5
          i32.const 12
          i32.add
          local.tee 10
          local.get 5
          i32.const 14
          i32.add
          local.tee 11
          local.get 0
          i32.load offset=580
          i32.load offset=168
          call_indirect (type 9)
          local.get 4
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 5
          i32.load16_u offset=14
          i32.store
          local.get 0
          local.get 6
          local.get 3
          i32.const 1
          i32.or
          local.tee 12
          local.get 1
          i32.add
          local.get 10
          local.get 11
          local.get 0
          i32.load offset=580
          i32.load offset=168
          call_indirect (type 9)
          local.get 4
          local.get 12
          i32.const 2
          i32.shl
          i32.add
          local.get 5
          i32.load16_u offset=14
          i32.store
          local.get 3
          i32.const 2
          i32.add
          local.set 3
          local.get 2
          i32.const 2
          i32.add
          local.tee 2
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 6
      local.get 1
      local.get 3
      i32.add
      local.get 5
      i32.const 12
      i32.add
      local.get 5
      i32.const 14
      i32.add
      local.get 0
      i32.load offset=580
      i32.load offset=168
      call_indirect (type 9)
      local.get 4
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.get 5
      i32.load16_u offset=14
      i32.store
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 10549
  ;; Public source: cff_get_glyph_data | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1573
  (func $fn_10549 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=128
      i32.load offset=52
      local.tee 5
      if  ;; label = @2
        local.get 5
        i32.load offset=4
        local.get 1
        local.get 4
        i32.const 8
        i32.add
        local.get 5
        i32.load
        i32.load
        call_indirect (type 5)
        local.set 0
        local.get 2
        local.get 4
        i32.load offset=8
        i32.store
        local.get 3
        local.get 4
        i32.load offset=12
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=752
      i32.const 1204
      i32.add
      local.get 1
      local.get 2
      local.get 3
      call $fn_2604
      local.set 0
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 10550
  ;; Initial table slot: 1592
  (func $fn_10550 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 v128 v128 v128 v128)
    global.get 0
    i32.const 1488
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=4
    local.tee 6
    i32.load offset=600
    local.tee 14
    i32.load offset=40
    local.set 12
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.load offset=752
          local.tee 8
          i32.load offset=1500
          i32.const 65535
          i32.eq
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=1192
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            br 2 (;@2;)
          end
          i32.const 6
          local.set 5
          local.get 2
          local.get 8
          i32.load offset=1196
          i32.gt_u
          br_if 2 (;@1;)
          local.get 7
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.tee 2
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        i32.const 6
        local.set 5
        local.get 2
        local.get 6
        i32.load offset=16
        i32.ge_u
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.and
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=44
          local.tee 9
          i32.const -1
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.tee 7
          i32.load16_u offset=6
          i32.const 32767
          i32.and
          br_if 0 (;@3;)
          local.get 7
          i32.load8_u offset=9
          i32.const 128
          i32.and
          br_if 0 (;@3;)
          local.get 6
          local.get 9
          local.get 2
          local.get 3
          local.get 7
          i32.load offset=104
          local.get 0
          i32.const 76
          i32.add
          local.get 4
          i32.const 708
          i32.add
          local.get 7
          i32.load offset=580
          i32.load offset=76
          call_indirect (type 17)
          br_if 0 (;@3;)
          local.get 0
          local.get 4
          i32.load16_u offset=710
          i32.const 6
          i32.shl
          i32.store offset=24
          local.get 0
          local.get 4
          i32.load16_u offset=708
          i32.const 6
          i32.shl
          i32.store offset=28
          local.get 0
          local.get 4
          i32.load16_s offset=712
          local.tee 1
          i32.const 6
          i32.shl
          i32.store offset=32
          local.get 0
          local.get 4
          i32.load16_s offset=714
          local.tee 7
          i32.const 6
          i32.shl
          i32.store offset=36
          local.get 0
          local.get 4
          i32.load16_u offset=716
          i32.const 6
          i32.shl
          i32.store offset=40
          local.get 0
          local.get 4
          i32.load16_s offset=718
          local.tee 9
          i32.const 6
          i32.shl
          i32.store offset=44
          local.get 0
          local.get 4
          i32.load16_s offset=720
          local.tee 5
          i32.const 6
          i32.shl
          i32.store offset=48
          local.get 4
          i32.load16_u offset=722
          local.set 8
          local.get 0
          local.get 5
          local.get 7
          local.get 3
          i32.const 16
          i32.and
          local.tee 3
          select
          i32.store offset=104
          local.get 0
          local.get 9
          local.get 1
          local.get 3
          select
          i32.store offset=100
          local.get 0
          i32.const 1651078259
          i32.store offset=72
          local.get 0
          local.get 8
          i32.const 6
          i32.shl
          i32.store offset=52
          local.get 6
          i32.const 0
          local.get 2
          local.get 4
          i32.const 32
          i32.add
          local.tee 1
          local.get 4
          i32.const 52
          i32.add
          local.tee 3
          local.get 6
          i32.load offset=580
          i32.load offset=168
          call_indirect (type 9)
          local.get 0
          local.get 4
          i32.load16_u offset=52
          i32.store offset=56
          block  ;; label = @4
            local.get 6
            i32.load8_u offset=305
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.load16_u offset=342
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.const 1
            local.get 2
            local.get 1
            local.get 3
            local.get 6
            i32.load offset=580
            i32.load offset=168
            call_indirect (type 9)
            local.get 0
            local.get 4
            i32.load16_u offset=52
            i32.store offset=60
            br 2 (;@2;)
          end
          local.get 6
          i32.load16_u offset=388
          i32.const 65535
          i32.ne
          if  ;; label = @4
            local.get 0
            local.get 6
            i32.load16_s offset=458
            local.get 6
            i32.load16_s offset=460
            i32.sub
            i32.store offset=60
            br 2 (;@2;)
          end
          local.get 0
          local.get 6
          i32.load16_s offset=220
          local.get 6
          i32.load16_s offset=222
          i32.sub
          i32.store offset=60
          br 1 (;@2;)
        end
        i32.const 6
        local.set 5
        local.get 3
        i32.const 16384
        i32.and
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 3
          i32.const 17825792
          i32.and
          i32.const 1048576
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=924
          i32.eqz
          br_if 0 (;@3;)
          i32.const 36
          local.set 5
          local.get 1
          i32.load16_u offset=12
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i32.load16_u offset=14
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 2
          local.get 6
          i32.load offset=580
          local.tee 7
          i32.load offset=188
          call_indirect (type 3)
          br_if 0 (;@3;)
          local.get 1
          i64.load32_s offset=20
          local.set 18
          local.get 1
          i64.load32_s offset=16
          local.set 19
          local.get 0
          i32.const 1398163232
          i32.store offset=72
          i32.const 0
          local.set 5
          local.get 6
          i32.const 0
          local.get 2
          local.get 4
          i32.const 708
          i32.add
          local.tee 1
          local.get 4
          i32.const 52
          i32.add
          local.get 7
          i32.load offset=168
          call_indirect (type 9)
          local.get 6
          i32.const 1
          local.get 2
          local.get 1
          local.get 4
          i32.const 32
          i32.add
          local.get 7
          i32.load offset=168
          call_indirect (type 9)
          local.get 0
          local.get 4
          i32.load16_u offset=52
          local.tee 1
          i32.store offset=56
          local.get 0
          local.get 4
          i32.load16_u offset=32
          local.tee 2
          i32.store offset=60
          local.get 0
          local.get 19
          local.get 1
          i64.extend_i32_u
          i64.mul
          local.tee 19
          local.get 19
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.store32 offset=40
          local.get 0
          local.get 18
          local.get 2
          i64.extend_i32_u
          i64.mul
          local.tee 18
          local.get 18
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.store32 offset=52
          br 2 (;@1;)
        end
        i32.const 6
        local.set 5
        local.get 2
        local.get 8
        i32.load offset=20
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 3
        i32.const 1
        i32.and
        local.tee 16
        i32.eqz
        i32.store8 offset=161
        local.get 0
        local.get 3
        i32.const 2
        i32.and
        i32.eqz
        local.tee 13
        i32.store8 offset=160
        i32.const 65536
        local.set 11
        local.get 0
        local.get 16
        if (result i32)  ;; label = @3
          i32.const 65536
        else
          local.get 1
          i32.load offset=16
          local.set 11
          local.get 1
          i32.load offset=20
        end
        i32.store offset=168
        local.get 0
        local.get 11
        i32.store offset=164
        block  ;; label = @3
          local.get 8
          i32.load offset=2020
          local.tee 10
          if  ;; label = @4
            i32.const 0
            local.set 5
            block  ;; label = @5
              local.get 8
              i32.load offset=3056
              local.tee 7
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.load8_u offset=3048
                  br_table 0 (;@7;) 2 (;@5;) 2 (;@5;) 1 (;@6;) 2 (;@5;)
                end
                local.get 2
                local.get 7
                i32.add
                i32.load8_u
                local.set 5
                br 1 (;@5;)
              end
              local.get 8
              i32.load offset=3068
              local.get 2
              local.get 8
              i32.load offset=3064
              i32.sub
              i32.gt_u
              if  ;; label = @6
                local.get 8
                i32.load8_u offset=3072
                local.set 5
                br 1 (;@5;)
              end
              local.get 7
              i32.const 2
              i32.add
              local.set 5
              local.get 7
              local.get 8
              i32.load offset=3060
              i32.add
              local.set 15
              local.get 7
              i32.load8_u offset=1
              local.get 7
              i32.load8_u
              i32.const 8
              i32.shl
              i32.or
              local.set 7
              loop  ;; label = @6
                local.get 2
                local.get 7
                i32.ge_u
                if  ;; label = @7
                  local.get 5
                  i32.load8_u offset=2
                  local.get 5
                  i32.load8_u offset=1
                  i32.const 8
                  i32.shl
                  i32.or
                  local.tee 9
                  local.get 2
                  i32.gt_u
                  if  ;; label = @8
                    local.get 8
                    local.get 5
                    i32.load8_u
                    local.tee 5
                    i32.store8 offset=3072
                    local.get 8
                    local.get 9
                    local.get 7
                    i32.sub
                    i32.store offset=3068
                    local.get 8
                    local.get 7
                    i32.store offset=3064
                    br 3 (;@5;)
                  end
                  local.get 9
                  local.set 7
                  local.get 5
                  i32.const 3
                  i32.add
                  local.tee 5
                  local.get 15
                  i32.lt_u
                  br_if 1 (;@6;)
                end
              end
              i32.const 0
              local.set 5
            end
            local.get 8
            local.get 5
            local.get 10
            i32.const 1
            i32.sub
            local.get 10
            local.get 5
            i32.const 255
            i32.and
            i32.gt_u
            select
            i32.const 255
            i32.and
            i32.const 2
            i32.shl
            i32.add
            i32.load offset=2024
            local.tee 9
            i32.load offset=64
            local.set 5
            local.get 8
            i32.load offset=1436
            local.set 10
            local.get 4
            local.get 9
            v128.load offset=44 align=4
            v128.store offset=32
            local.get 9
            i32.load offset=72
            local.set 7
            local.get 9
            i32.load offset=68
            local.set 9
            local.get 5
            local.get 10
            i32.eq
            br_if 1 (;@3;)
            local.get 0
            local.get 11
            local.get 10
            local.get 5
            call $fn_400
            i32.store offset=164
            local.get 0
            local.get 0
            i32.load offset=168
            local.get 10
            local.get 5
            call $fn_400
            i32.store offset=168
            i32.const 1
            local.set 17
            br 1 (;@3;)
          end
          local.get 4
          local.get 8
          v128.load offset=1416 align=4
          v128.store offset=32
          local.get 8
          i32.load offset=1444
          local.set 7
          local.get 8
          i32.load offset=1440
          local.set 9
        end
        local.get 4
        i32.const 708
        i32.add
        local.get 6
        local.get 1
        local.get 0
        local.get 13
        local.get 3
        i32.const 16
        i32.shr_u
        i32.const 15
        i32.and
        i32.const 1573
        i32.const 1574
        local.get 12
        i32.load
        call_indirect (type 18)
        local.get 3
        i32.const 256
        i32.and
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.store8 offset=1301
        end
        local.get 4
        local.get 3
        i32.const 1024
        i32.and
        local.tee 15
        i32.const 10
        i32.shr_u
        i32.store8 offset=774
        local.get 4
        i32.const 708
        i32.add
        local.get 1
        local.get 2
        local.get 12
        i32.load offset=4
        call_indirect (type 5)
        local.tee 5
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 6
          i32.load offset=128
          i32.load offset=52
          local.tee 5
          if  ;; label = @4
            local.get 5
            i32.load offset=4
            local.get 2
            local.get 4
            i32.const 52
            i32.add
            local.get 5
            i32.load
            i32.load
            call_indirect (type 5)
            local.set 5
            local.get 4
            local.get 4
            i32.load offset=52
            i32.store offset=12
            local.get 4
            local.get 4
            i32.load offset=56
            i32.store offset=28
            br 1 (;@3;)
          end
          local.get 6
          i32.load offset=752
          i32.const 1204
          i32.add
          local.get 2
          local.get 4
          i32.const 12
          i32.add
          local.get 4
          i32.const 28
          i32.add
          call $fn_2604
          local.set 5
        end
        local.get 5
        br_if 1 (;@1;)
        local.get 4
        i32.const 52
        i32.add
        local.tee 10
        local.get 4
        i32.const 708
        i32.add
        i32.const 0
        local.get 14
        i32.load offset=24
        call_indirect (type 4)
        local.get 10
        local.get 4
        i32.load offset=12
        local.get 4
        i32.load offset=28
        local.tee 11
        local.get 12
        i32.load offset=8
        call_indirect (type 5)
        local.tee 5
        i32.const 255
        i32.and
        i32.const 164
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=160
          i32.const 1
          local.set 17
          i32.const 0
          local.set 13
          local.get 10
          local.get 4
          i32.load offset=12
          local.get 11
          local.get 12
          i32.load offset=8
          call_indirect (type 5)
          local.set 5
        end
        local.get 6
        local.get 4
        i32.const 12
        i32.add
        local.get 11
        call $fn_5651
        local.get 5
        br_if 1 (;@1;)
        i32.const 0
        local.set 5
        block  ;; label = @3
          local.get 0
          local.get 6
          i32.load offset=128
          i32.load offset=52
          if (result i32)  ;; label = @4
            i32.const 0
          else
            local.get 8
            i32.load offset=1232
            local.tee 5
            i32.eqz
            br_if 1 (;@3;)
            local.get 8
            i32.load offset=1236
            local.get 5
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.add
            i32.const 1
            i32.sub
            local.set 5
            local.get 11
          end
          i32.store offset=140
          local.get 0
          local.get 5
          i32.store offset=136
        end
        local.get 4
        i32.const 708
        i32.add
        local.get 4
        i32.load offset=788
        call_indirect (type 0)
        block  ;; label = @3
          local.get 6
          i32.load offset=128
          i32.load offset=52
          local.tee 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.load
          i32.load offset=8
          local.tee 8
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 0
          i32.store offset=16
          local.get 4
          local.get 4
          i32.load offset=740
          i32.store offset=12
          local.get 4
          local.get 4
          i64.load offset=748 align=4
          i64.store offset=20 align=4
          local.get 5
          i32.load offset=4
          local.get 2
          i32.const 0
          local.get 4
          i32.const 12
          i32.add
          local.get 8
          call_indirect (type 8)
          local.set 5
          local.get 4
          local.get 4
          i32.load offset=12
          i32.store offset=740
          local.get 4
          local.get 4
          i64.load offset=20 align=4
          i64.store offset=748 align=4
          local.get 5
          br_if 2 (;@1;)
        end
        local.get 15
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.load offset=740
          i32.store offset=32
          local.get 0
          local.get 4
          i32.load offset=1292
          i32.store offset=40
          local.get 4
          v128.load offset=32
          local.set 21
          local.get 0
          i32.load offset=156
          local.tee 0
          i32.const 1
          i32.store8 offset=8
          local.get 0
          local.get 9
          i32.store offset=28
          local.get 0
          local.get 7
          i32.store offset=32
          local.get 0
          local.get 21
          v128.store offset=12 align=4
          br 1 (;@2;)
        end
        local.get 0
        i32.const 1869968492
        i32.store offset=72
        local.get 0
        i32.const 260
        i32.const 4
        local.get 1
        i32.load16_u offset=14
        i32.const 24
        i32.lt_u
        select
        i32.store offset=124
        block  ;; label = @3
          local.get 6
          i32.load16_u offset=250
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.store16 offset=12
            local.get 4
            i32.const 0
            i32.store16 offset=28
            local.get 6
            i32.const 0
            local.get 2
            local.get 4
            i32.const 12
            i32.add
            local.get 4
            i32.const 28
            i32.add
            local.get 6
            i32.load offset=580
            i32.load offset=168
            call_indirect (type 9)
            local.get 4
            i32.load16_u offset=28
            local.set 5
            local.get 0
            local.get 4
            i32.load16_s offset=12
            i32.store offset=32
            br 1 (;@3;)
          end
          local.get 4
          i32.load offset=1292
          local.set 5
        end
        local.get 0
        local.get 5
        i32.store offset=56
        local.get 0
        local.get 5
        i32.store offset=40
        local.get 0
        i32.load offset=156
        i32.const 0
        i32.store8 offset=8
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 6
            i32.load8_u offset=305
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            i32.load16_u offset=342
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 0
            i32.store16 offset=12
            local.get 4
            i32.const 0
            i32.store16 offset=28
            local.get 6
            i32.const 1
            local.get 2
            local.get 4
            i32.const 12
            i32.add
            local.get 4
            i32.const 28
            i32.add
            local.get 6
            i32.load offset=580
            i32.load offset=168
            call_indirect (type 9)
            local.get 0
            local.get 4
            i32.load16_s offset=12
            i32.store offset=48
            local.get 0
            local.get 4
            i32.load16_u offset=28
            local.tee 1
            i32.store offset=52
            i32.const 1
            br 1 (;@3;)
          end
          local.get 0
          block (result i32)  ;; label = @4
            local.get 6
            i32.load16_u offset=388
            i32.const 65535
            i32.ne
            if  ;; label = @5
              local.get 6
              i32.load16_s offset=458
              local.get 6
              i32.load16_s offset=460
              i32.sub
              br 1 (;@4;)
            end
            local.get 6
            i32.load16_s offset=220
            local.get 6
            i32.load16_s offset=222
            i32.sub
          end
          local.tee 1
          i32.store offset=52
          i32.const 0
        end
        local.get 0
        i32.const 108
        i32.add
        local.set 5
        local.get 0
        local.get 1
        i32.store offset=60
        local.get 4
        v128.load offset=32
        v128.const i32x4 0x00010000 0x00000000 0x00000000 0x00010000
        i32x4.ne
        v128.any_true
        if  ;; label = @3
          local.get 5
          local.get 4
          i32.const 32
          i32.add
          call $fn_1554
          local.get 0
          local.get 4
          i64.load32_s offset=32
          local.get 0
          i64.load32_s offset=40
          i64.mul
          local.tee 18
          local.get 18
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.store32 offset=40
          local.get 0
          local.get 4
          i64.load32_s offset=44
          local.get 0
          i64.load32_s offset=52
          i64.mul
          local.tee 18
          local.get 18
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          local.tee 1
          i32.store offset=52
        end
        local.get 7
        local.get 9
        i32.or
        if  ;; label = @3
          local.get 5
          local.get 9
          local.get 7
          call $fn_669
          local.get 0
          local.get 0
          i32.load offset=40
          local.get 9
          i32.add
          i32.store offset=40
          local.get 0
          local.get 0
          i32.load offset=52
          local.get 7
          i32.add
          local.tee 1
          i32.store offset=52
        end
        local.get 17
        i32.eqz
        local.get 16
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=168
          local.set 11
          local.get 0
          i32.load offset=164
          local.set 10
          block  ;; label = @4
            local.get 13
            local.get 4
            i32.load offset=776
            i32.const 0
            i32.ne
            i32.and
            br_if 0 (;@4;)
            local.get 0
            i32.load16_u offset=110
            local.tee 9
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            i64.extend_i32_s
            local.set 18
            local.get 10
            i64.extend_i32_s
            local.set 19
            local.get 0
            i32.load offset=112
            local.set 6
            block  ;; label = @5
              local.get 9
              i32.const 4
              i32.lt_u
              if  ;; label = @6
                local.get 6
                local.set 7
                local.get 9
                local.set 2
                br 1 (;@5;)
              end
              local.get 9
              i32.const 3
              i32.and
              local.set 2
              local.get 6
              local.get 9
              i32.const 65532
              i32.and
              local.tee 13
              i32.const 3
              i32.shl
              i32.add
              local.set 7
              local.get 18
              i64x2.splat
              local.set 23
              local.get 19
              i64x2.splat
              local.set 24
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 6
                local.get 8
                i32.const 3
                i32.shl
                i32.add
                local.tee 12
                local.get 24
                local.get 12
                v128.load align=4
                local.tee 22
                local.get 21
                i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                i64x2.extend_low_i32x4_s
                i64x2.mul
                local.tee 21
                local.get 21
                i32.const 63
                i64x2.shr_s
                i64x2.add
                v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                i64x2.add
                i32.const 16
                i64x2.shr_u
                local.tee 21
                local.get 23
                local.get 22
                v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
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
                local.tee 22
                i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                local.get 21
                v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
                i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 0 1 2 3
                local.get 22
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 24 25 26 27
                v128.store align=4
                local.get 12
                local.get 24
                local.get 12
                v128.load offset=16 align=4
                local.tee 21
                v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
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
                local.tee 22
                local.get 23
                local.get 21
                v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
                i64x2.extend_low_i32x4_s
                i64x2.mul
                local.tee 21
                local.get 21
                i32.const 63
                i64x2.shr_s
                i64x2.add
                v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                i64x2.add
                i32.const 16
                i64x2.shr_u
                local.tee 21
                i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                local.get 22
                local.get 21
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 4 5 6 7
                i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 0 1 2 3
                local.get 21
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 24 25 26 27
                v128.store offset=16 align=4
                local.get 8
                i32.const 4
                i32.add
                local.tee 8
                local.get 13
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 9
              local.get 13
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 7
              local.get 7
              i64.load32_s
              local.get 19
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
              i64.store32
              local.get 7
              local.get 7
              i64.load32_s offset=4
              local.get 18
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
              i64.store32 offset=4
              local.get 7
              i32.const 8
              i32.add
              local.set 7
              local.get 2
              i32.const 1
              i32.gt_u
              local.get 2
              i32.const 1
              i32.sub
              local.set 2
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 11
          i64.extend_i32_s
          local.get 1
          i64.extend_i32_s
          i64.mul
          local.tee 18
          local.get 18
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.store32 offset=52
          local.get 0
          local.get 0
          i64.load32_s offset=40
          local.get 10
          i64.extend_i32_s
          i64.mul
          local.tee 18
          local.get 18
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.store32 offset=40
        end
        local.get 5
        local.get 4
        i32.const 12
        i32.add
        call $fn_1237
        local.get 0
        local.get 4
        i32.load offset=20
        local.get 4
        i32.load offset=12
        local.tee 1
        i32.sub
        i32.store offset=24
        local.get 4
        i32.load offset=16
        local.set 2
        local.get 0
        local.get 4
        i32.load offset=24
        local.tee 7
        i32.store offset=36
        local.get 0
        local.get 1
        i32.store offset=32
        local.get 0
        local.get 7
        local.get 2
        i32.sub
        i32.store offset=28
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=40
          i32.const -2
          i32.div_s
          local.get 1
          i32.add
          i32.store offset=44
          local.get 0
          local.get 0
          i64.load32_s offset=168
          local.get 0
          i64.load32_s offset=48
          i64.mul
          local.tee 18
          local.get 18
          i64.const 63
          i64.shr_s
          i64.add
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i64.store32 offset=48
          br 1 (;@2;)
        end
        local.get 3
        i32.const 16
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=28
        local.tee 2
        local.get 0
        i32.load offset=36
        local.tee 1
        local.get 1
        local.get 2
        i32.lt_s
        select
        local.get 2
        local.get 1
        i32.sub
        local.get 1
        i32.const 0
        i32.lt_s
        select
        local.set 2
        local.get 0
        i32.load offset=52
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.mul
          i32.const 10
          i32.div_s
          local.set 1
        end
        local.get 0
        local.get 1
        i32.store offset=52
        local.get 0
        local.get 1
        local.get 2
        i32.sub
        i32.const 2
        i32.div_s
        i32.store offset=48
        local.get 0
        local.get 0
        i32.load offset=32
        local.get 0
        i32.load offset=40
        i32.const -2
        i32.div_s
        i32.add
        i32.store offset=44
      end
      i32.const 0
      local.set 5
    end
    local.get 4
    i32.const 1488
    i32.add
    global.set 0
    local.get 5)
  ;; Function 10551
  ;; Initial table slot: 1591
  (func $fn_10551 (type 0) (param i32)
    local.get 0
    i32.load offset=156
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=36
    end)
  ;; Function 10552
  ;; Public source: cff_slot_init | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1590
  (func $fn_10552 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      i32.load offset=752
      i32.load offset=3076
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.const 39924
      call $fn_930
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.load offset=8
      call_indirect (type 1)
      local.set 1
      local.get 0
      i32.load offset=156
      local.get 1
      i32.store offset=36
    end
    i32.const 0)
  ;; Function 10553
  ;; Initial table slot: 1589
  (func $fn_10553 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=40
    i32.load
    local.tee 3
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 0
      i32.load offset=100
      local.set 5
      local.get 0
      i32.load offset=752
      local.tee 0
      i32.const 3076
      i32.add
      i32.load
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.load
        i32.const 39924
        call $fn_930
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 1
        call_indirect (type 1)
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load
        local.get 2
        i32.load offset=8
        call_indirect (type 0)
        local.get 0
        i32.load offset=2020
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 4
        i32.add
        local.set 4
        block  ;; label = @3
          local.get 1
          i32.const 3
          i32.and
          local.tee 6
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.set 0
            br 1 (;@3;)
          end
          local.get 1
          local.set 0
          loop  ;; label = @4
            local.get 4
            local.get 0
            i32.const 1
            i32.sub
            local.tee 0
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 2
            i32.load offset=8
            call_indirect (type 0)
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          i32.const 2
          i32.shl
          local.get 4
          i32.add
          local.tee 1
          i32.const 4
          i32.sub
          i32.load
          local.get 2
          i32.load offset=8
          call_indirect (type 0)
          local.get 1
          i32.const 8
          i32.sub
          i32.load
          local.get 2
          i32.load offset=8
          call_indirect (type 0)
          local.get 1
          i32.const 12
          i32.sub
          i32.load
          local.get 2
          i32.load offset=8
          call_indirect (type 0)
          local.get 4
          local.get 0
          i32.const 4
          i32.sub
          local.tee 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 2
          i32.load offset=8
          call_indirect (type 0)
          local.get 0
          br_if 0 (;@3;)
        end
      end
      local.get 3
      if  ;; label = @2
        local.get 5
        local.get 3
        local.get 5
        i32.load offset=8
        call_indirect (type 2)
      end
    end)
  ;; Function 10554
  ;; Initial table slot: 1588
  (func $fn_10554 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.store offset=204
    local.get 0
    i32.load
    i32.load offset=752
    local.tee 2
    i32.const 3076
    i32.add
    i32.load
    local.set 1
    block  ;; label = @1
      local.get 2
      i32.load
      i32.const 39924
      call $fn_930
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      call_indirect (type 1)
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.load offset=752
      local.set 5
      local.get 1
      i32.load offset=100
      local.tee 2
      i32.const 1028
      local.get 4
      i32.const 204
      i32.add
      call $fn_610
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load offset=204
            br_if 0 (;@4;)
            local.get 5
            i32.const 1372
            i32.add
            local.get 4
            i32.const 8
            i32.add
            local.tee 3
            call $fn_5652
            local.get 4
            local.get 2
            local.get 3
            local.get 1
            local.get 6
            i32.load
            call_indirect (type 5)
            local.tee 3
            i32.store offset=204
            local.get 3
            br_if 0 (;@4;)
            local.get 1
            i32.const 4
            i32.add
            local.set 8
            local.get 5
            i32.const 2024
            i32.add
            local.set 9
            local.get 5
            i32.load offset=2020
            local.set 3
            loop  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 9
                local.get 3
                i32.const 1
                i32.sub
                local.tee 3
                i32.const 2
                i32.shl
                local.tee 7
                i32.add
                i32.load
                local.get 4
                i32.const 8
                i32.add
                local.tee 10
                call $fn_5652
                local.get 4
                local.get 2
                local.get 10
                local.get 7
                local.get 8
                i32.add
                local.get 6
                i32.load
                call_indirect (type 5)
                local.tee 7
                i32.store offset=204
                local.get 7
                i32.eqz
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            local.get 0
            i32.load offset=40
            local.get 1
            i32.store
            local.get 0
            i32.const -1
            i32.store offset=44
            br 3 (;@1;)
          end
          local.get 1
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
          br 1 (;@2;)
        end
        local.get 5
        i32.load offset=2020
        local.tee 3
        if  ;; label = @3
          local.get 1
          i32.const 4
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 0
            local.get 3
            i32.const 1
            i32.sub
            local.tee 3
            i32.const 2
            i32.shl
            i32.add
            local.tee 5
            i32.load
            local.tee 6
            if  ;; label = @5
              local.get 2
              local.get 6
              local.get 2
              i32.load offset=8
              call_indirect (type 2)
            end
            local.get 5
            i32.const 0
            i32.store
            local.get 3
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.load
        local.tee 0
        if  ;; label = @3
          local.get 2
          local.get 0
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 1
        i32.const 0
        i32.store
      end
      local.get 1
      if  ;; label = @2
        local.get 2
        local.get 1
        local.get 2
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 4
      i32.load offset=204
      local.set 11
    end
    local.get 4
    i32.const 208
    i32.add
    global.set 0
    local.get 11)
  ;; Function 10555
  ;; Initial table slot: 1587
  (func $fn_10555 (type 0) (param i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load offset=100
      local.set 5
      local.get 0
      i32.load offset=580
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=752
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.load offset=8
        local.set 4
        local.get 1
        i32.load offset=108
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.load offset=28
          local.set 3
          local.get 1
          i32.load offset=140
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.const 140
            i32.add
            call $fn_512
          end
          local.get 1
          i32.load offset=136
          local.tee 2
          if  ;; label = @4
            local.get 3
            local.get 2
            local.get 3
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 1
          i32.const 0
          i32.store offset=140
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=124 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=108 align=4
        end
        local.get 1
        i32.load offset=1240
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.load offset=28
          local.set 3
          local.get 1
          i32.load offset=1272
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.const 1272
            i32.add
            call $fn_512
          end
          local.get 1
          i32.load offset=1268
          local.tee 2
          if  ;; label = @4
            local.get 3
            local.get 2
            local.get 3
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 1
          i32.const 1240
          i32.add
          local.tee 2
          i32.const 0
          i32.store offset=32
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
        end
        local.get 1
        i32.load offset=36
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.load offset=28
          local.set 3
          local.get 1
          i32.load offset=68
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.const 68
            i32.add
            call $fn_512
          end
          local.get 1
          i32.load offset=64
          local.tee 2
          if  ;; label = @4
            local.get 3
            local.get 2
            local.get 3
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 1
          i32.const 0
          i32.store offset=68
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=52 align=4
          local.get 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=36 align=4
        end
        local.get 1
        i32.load offset=1204
        local.tee 2
        if  ;; label = @3
          local.get 2
          i32.load offset=28
          local.set 3
          local.get 1
          i32.load offset=1236
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.const 1236
            i32.add
            call $fn_512
          end
          local.get 1
          i32.load offset=1232
          local.tee 2
          if  ;; label = @4
            local.get 3
            local.get 2
            local.get 3
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 1
          i32.const 1204
          i32.add
          local.tee 2
          i32.const 0
          i32.store offset=32
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
        end
        local.get 1
        i32.load offset=2020
        if  ;; label = @3
          local.get 1
          i32.const 2024
          i32.add
          local.set 2
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 4
            local.get 2
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            call $fn_5654
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 1
            i32.load offset=2020
            i32.lt_u
            br_if 0 (;@4;)
          end
          local.get 2
          i32.load
          local.tee 3
          if  ;; label = @4
            local.get 4
            local.get 3
            local.get 4
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 2
          i32.const 0
          i32.store
        end
        local.get 1
        i32.const 0
        i32.store offset=152
        local.get 1
        i64.const 0
        i64.store offset=144 align=4
        local.get 1
        i32.load offset=4
        i32.load offset=28
        local.set 2
        local.get 1
        i32.load offset=1192
        local.tee 3
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 1
        i64.const 0
        i64.store offset=1192 align=4
        local.get 1
        i32.load offset=1188
        local.tee 3
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 2
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 1
        i64.const 0
        i64.store offset=1180 align=4
        local.get 1
        i32.const 0
        i32.store offset=1188
        local.get 1
        i32.const 3108
        i32.add
        local.get 4
        call $fn_5653
        local.get 4
        local.get 1
        i32.const 1372
        i32.add
        call $fn_5654
        local.get 1
        i32.load offset=3056
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          local.get 1
          i32.const 3056
          i32.add
          call $fn_512
        end
        local.get 1
        i32.const 0
        i32.store offset=3052
        local.get 1
        i32.const 0
        i32.store8 offset=3048
        local.get 1
        i32.const 0
        i32.store offset=3060
        local.get 1
        i32.load offset=3088
        local.tee 2
        if  ;; label = @3
          local.get 4
          local.get 2
          local.get 4
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 1
        i32.const 0
        i32.store offset=3088
        local.get 1
        i32.load offset=1348
        local.tee 2
        if  ;; label = @3
          local.get 4
          local.get 2
          local.get 4
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 1
        i32.const 0
        i32.store offset=1348
        local.get 1
        i32.load offset=1352
        local.tee 2
        if  ;; label = @3
          local.get 4
          local.get 2
          local.get 4
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 1
        i32.const 0
        i32.store offset=1352
        local.get 1
        i32.load offset=1360
        local.tee 2
        if  ;; label = @3
          local.get 4
          local.get 2
          local.get 4
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 1
        i32.const 0
        i32.store offset=1360
        local.get 1
        i32.load offset=1364
        local.tee 2
        if  ;; label = @3
          local.get 4
          local.get 2
          local.get 4
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 1
        i32.const 0
        i32.store offset=1364
        local.get 1
        i32.load offset=3104
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.load offset=3100
          local.get 2
          call_indirect (type 0)
          local.get 1
          i32.load offset=3100
          local.tee 2
          if  ;; label = @4
            local.get 4
            local.get 2
            local.get 4
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 1
          i32.const 0
          i32.store offset=3100
        end
        local.get 1
        i32.load offset=3128
        local.tee 2
        if  ;; label = @3
          local.get 4
          local.get 2
          local.get 4
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 1
        i32.const 0
        i32.store offset=3128
        local.get 0
        i32.load offset=752
        local.tee 1
        if  ;; label = @3
          local.get 5
          local.get 1
          local.get 5
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 0
        i32.const 0
        i32.store offset=752
      end
      local.get 0
      i32.load offset=588
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=72
        call_indirect (type 0)
      end
      local.get 0
      i32.const 0
      i32.store offset=776
    end)
  ;; Function 10556
  ;; Initial table slot: 1586
  (func $fn_10556 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 17
    global.set 0
    i32.const 11
    local.set 7
    block  ;; label = @1
      local.get 1
      i32.load offset=96
      i32.load offset=4
      local.tee 5
      i32.const 29691
      call $fn_2092
      local.tee 14
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=96
      i32.const 34142
      i32.const 1
      call $fn_978
      local.set 24
      local.get 5
      i32.const 39924
      call $fn_2092
      local.set 25
      local.get 5
      i32.const 25598
      call $fn_2092
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 6
      i32.store offset=600
      local.get 1
      i32.load offset=96
      i32.const 66689
      i32.const 1
      call $fn_978
      local.set 26
      local.get 0
      i32.const 0
      call $fn_312
      local.tee 7
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 14
        i32.load offset=4
        call_indirect (type 10)
        local.tee 31
        i32.eqz
        if  ;; label = @3
          i32.const 2
          local.set 7
          local.get 1
          i32.load offset=148
          i32.const 1330926671
          i32.ne
          br_if 2 (;@1;)
          i32.const 0
          local.set 7
          local.get 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 1
            i32.const 1751474532
            local.get 0
            i32.const 0
            local.get 1
            i32.load offset=556
            call_indirect (type 8)
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 2
              local.get 3
              local.get 4
              local.get 14
              i32.load offset=8
              call_indirect (type 10)
              local.tee 7
              i32.eqz
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
            i32.const 1
            local.set 22
            local.get 1
            local.get 0
            local.get 14
            i32.load offset=32
            call_indirect (type 3)
            local.tee 7
            i32.const 255
            i32.and
            local.tee 3
            i32.const 142
            i32.eq
            br_if 0 (;@4;)
            local.get 3
            br_if 3 (;@1;)
          end
          local.get 17
          local.get 1
          i32.const 1128678962
          local.get 0
          i32.const 0
          local.get 1
          i32.load offset=556
          call_indirect (type 8)
          local.tee 7
          i32.store offset=12
          local.get 7
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.set 4
            local.get 1
            i32.const 1
            i32.store8 offset=772
            br 2 (;@2;)
          end
          local.get 7
          i32.const 255
          i32.and
          i32.const 142
          i32.ne
          br_if 2 (;@1;)
          i32.const 0
          local.set 4
          local.get 17
          local.get 1
          i32.const 1128678944
          local.get 0
          i32.const 0
          local.get 1
          i32.load offset=556
          call_indirect (type 8)
          local.tee 7
          i32.store offset=12
          local.get 7
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        i32.const 0
        local.set 4
        local.get 0
        i32.const 0
        call $fn_312
        local.tee 7
        br_if 1 (;@1;)
        local.get 17
        i32.const 0
        i32.store offset=12
        i32.const 1
        local.set 22
      end
      local.get 1
      i32.load offset=100
      local.tee 27
      i32.const 3132
      local.get 17
      i32.const 12
      i32.add
      call $fn_610
      local.set 6
      local.get 17
      i32.load offset=12
      local.tee 7
      br_if 0 (;@1;)
      local.get 1
      local.get 6
      i32.store offset=752
      local.get 1
      local.set 14
      global.get 0
      i32.const 80
      i32.sub
      local.tee 11
      global.set 0
      local.get 0
      i32.load offset=28
      local.set 19
      local.get 6
      i32.const 0
      i32.const 3132
      memory.fill
      local.get 11
      i32.const 0
      i32.store offset=72
      local.get 11
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=56 align=8
      local.get 11
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=40 align=8
      local.get 0
      i32.load offset=8
      local.set 7
      local.get 6
      local.get 4
      i32.store8 offset=32
      local.get 6
      local.get 19
      i32.store offset=8
      local.get 6
      local.get 0
      i32.store offset=4
      local.get 6
      local.get 5
      i32.store
      local.get 6
      local.get 7
      i32.store offset=12
      local.get 11
      local.get 0
      i32.const 159664
      local.get 6
      call $fn_609
      local.tee 1
      i32.store offset=76
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load8_u offset=24
              i32.const 2
              i32.eq
              if  ;; label = @6
                local.get 6
                i32.load8_u offset=26
                i32.const 4
                i32.gt_u
                br_if 1 (;@5;)
              end
              local.get 11
              i32.const 2
              i32.store offset=76
              br 3 (;@2;)
            end
            local.get 6
            local.get 0
            local.get 11
            i32.const 76
            i32.add
            call $fn_332
            i32.store offset=28
            local.get 11
            i32.load offset=76
            br_if 2 (;@2;)
            local.get 6
            i32.load8_u offset=26
            local.set 18
            br 1 (;@3;)
          end
          local.get 0
          local.get 11
          i32.const 76
          i32.add
          call $fn_564
          local.set 1
          local.get 11
          i32.load offset=76
          br_if 1 (;@2;)
          block  ;; label = @4
            local.get 6
            i32.load8_u offset=24
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i32.load8_u offset=26
            local.tee 18
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            i32.const 5
            i32.lt_u
            br_if 1 (;@3;)
          end
          local.get 11
          i32.const 2
          i32.store offset=76
          br 1 (;@2;)
        end
        local.get 11
        local.get 0
        local.get 7
        local.get 18
        i32.add
        call $fn_312
        local.tee 1
        i32.store offset=76
        local.get 1
        if  ;; label = @3
          local.get 22
          i32.eqz
          br_if 1 (;@2;)
          local.get 11
          i32.const 2
          i32.store offset=76
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 6
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=1240 align=4
            local.get 6
            i32.const 1272
            i32.add
            i32.const 0
            i32.store
            local.get 6
            i32.const 1256
            i32.add
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 6
            local.get 0
            i32.load offset=8
            i32.store offset=1260
            local.get 6
            local.get 6
            i32.load offset=28
            local.tee 1
            i32.store offset=1264
            local.get 11
            local.get 0
            local.get 1
            call $fn_695
            local.tee 1
            i32.store offset=76
            local.get 1
            br_if 2 (;@2;)
            local.get 11
            local.get 6
            i32.const 108
            i32.add
            local.get 0
            i32.const 1
            i32.const 1
            call $fn_1380
            local.tee 1
            i32.store offset=76
            local.get 1
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 11
          local.get 6
          i32.const 36
          i32.add
          local.get 0
          i32.const 0
          i32.const 0
          call $fn_1380
          local.tee 1
          i32.store offset=76
          local.get 1
          if  ;; label = @4
            local.get 22
            i32.eqz
            br_if 2 (;@2;)
            local.get 11
            i32.const 2
            i32.store offset=76
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 6
            i32.load offset=48
            local.tee 1
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=60
            local.get 1
            i32.ge_u
            br_if 0 (;@4;)
            local.get 11
            i32.const 2
            i32.const 3
            local.get 22
            select
            i32.store offset=76
            br 2 (;@2;)
          end
          local.get 11
          local.get 6
          i32.const 1240
          i32.add
          local.get 0
          i32.const 0
          i32.const 0
          call $fn_1380
          local.tee 1
          i32.store offset=76
          local.get 1
          br_if 1 (;@2;)
          local.get 11
          local.get 11
          i32.const 40
          i32.add
          local.tee 1
          local.get 0
          i32.const 1
          i32.const 0
          call $fn_1380
          local.tee 3
          i32.store offset=76
          local.get 3
          br_if 1 (;@2;)
          local.get 11
          local.get 6
          i32.const 108
          i32.add
          local.get 0
          i32.const 1
          i32.const 0
          call $fn_1380
          local.tee 3
          i32.store offset=76
          local.get 3
          br_if 1 (;@2;)
          local.get 11
          local.get 1
          local.get 6
          i32.const 1360
          i32.add
          local.get 6
          i32.const 1364
          i32.add
          local.get 6
          i32.const 1368
          i32.add
          call $fn_3498
          local.tee 1
          i32.store offset=76
          local.get 1
          br_if 1 (;@2;)
          local.get 6
          i32.load offset=48
          local.get 6
          i32.load offset=1252
          i32.le_u
          br_if 0 (;@3;)
          local.get 11
          i32.const 3
          i32.store offset=76
          br 1 (;@2;)
        end
        local.get 6
        local.get 11
        i32.load offset=52
        i32.store offset=1356
        block  ;; label = @3
          block  ;; label = @4
            local.get 22
            if  ;; label = @5
              local.get 2
              i32.const 65535
              i32.and
              local.set 18
              local.get 6
              i32.load offset=48
              local.set 1
              local.get 2
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              local.get 1
              local.get 18
              i32.gt_u
              br_if 1 (;@4;)
              local.get 11
              i32.const 6
              i32.store offset=76
              br 3 (;@2;)
            end
            i32.const 0
            local.set 18
            local.get 6
            i32.load offset=48
            i32.const 2
            i32.lt_u
            br_if 1 (;@3;)
            local.get 11
            i32.const 3
            i32.store offset=76
            br 2 (;@2;)
          end
          local.get 6
          local.get 1
          i32.store offset=16
        end
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 11
        local.get 6
        i32.const 1372
        i32.add
        local.get 6
        i32.const 1240
        i32.add
        local.get 18
        local.get 0
        local.get 7
        i32.const 12288
        i32.const 4096
        local.get 4
        select
        local.get 6
        local.get 14
        call $fn_5646
        local.tee 1
        i32.store offset=76
        local.get 1
        br_if 0 (;@2;)
        local.get 11
        local.get 0
        local.get 6
        i32.load offset=1480
        local.get 7
        i32.add
        call $fn_312
        local.tee 1
        i32.store offset=76
        local.get 1
        br_if 0 (;@2;)
        local.get 11
        local.get 6
        i32.const 1204
        i32.add
        local.get 0
        i32.const 0
        local.get 4
        call $fn_1380
        local.tee 1
        i32.store offset=76
        local.get 1
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.load offset=1500
              i32.const 65535
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 6
            i32.const 3108
            i32.add
            local.set 3
            local.get 6
            i32.load offset=1548
            local.set 5
            global.get 0
            i32.const 16
            i32.sub
            local.tee 1
            global.set 0
            local.get 0
            i32.load offset=28
            local.set 8
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.eqz
                if  ;; label = @7
                  br 1 (;@6;)
                end
                local.get 1
                local.get 0
                local.get 5
                local.get 7
                i32.add
                call $fn_312
                local.tee 5
                i32.store offset=12
                local.get 5
                br_if 1 (;@5;)
                local.get 1
                local.get 0
                i32.const 2
                call $fn_695
                local.tee 5
                i32.store offset=12
                local.get 5
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=8
                local.set 16
                local.get 0
                local.get 1
                i32.const 12
                i32.add
                call $fn_332
                local.get 1
                i32.load offset=12
                br_if 1 (;@5;)
                i32.const 1
                i32.ne
                if  ;; label = @7
                  local.get 1
                  i32.const 3
                  i32.store offset=12
                  br 2 (;@5;)
                end
                local.get 0
                local.get 1
                i32.const 12
                i32.add
                local.tee 9
                call $fn_496
                local.set 15
                local.get 1
                i32.load offset=12
                br_if 1 (;@5;)
                local.get 0
                local.get 9
                call $fn_332
                local.set 12
                local.get 1
                i32.load offset=12
                br_if 1 (;@5;)
                i32.const 0
                local.set 5
                local.get 8
                i32.const 4
                i32.const 0
                local.get 12
                i32.const 0
                local.get 9
                call $fn_276
                local.set 10
                local.get 1
                i32.load offset=12
                br_if 1 (;@5;)
                local.get 12
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 10
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 0
                    local.get 1
                    i32.const 12
                    i32.add
                    call $fn_496
                    i32.store
                    local.get 1
                    i32.load offset=12
                    br_if 3 (;@5;)
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 1
                local.get 0
                local.get 15
                local.get 16
                i32.add
                call $fn_312
                local.tee 5
                i32.store offset=12
                local.get 5
                br_if 1 (;@5;)
                local.get 3
                local.get 0
                local.get 1
                i32.const 12
                i32.add
                local.tee 5
                call $fn_332
                i32.store16 offset=8
                local.get 1
                i32.load offset=12
                br_if 1 (;@5;)
                local.get 0
                local.get 5
                call $fn_332
                local.set 15
                local.get 1
                i32.load offset=12
                br_if 1 (;@5;)
                local.get 3
                i32.const 0
                i32.store offset=12
                local.get 3
                local.get 8
                i32.const 4
                i32.const 0
                local.get 15
                i32.const 0
                local.get 5
                call $fn_276
                i32.store offset=16
                local.get 1
                i32.load offset=12
                br_if 1 (;@5;)
                local.get 15
                if  ;; label = @7
                  local.get 3
                  i32.load16_u offset=8
                  local.set 9
                  loop  ;; label = @8
                    local.get 3
                    i32.load offset=16
                    local.get 13
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 28
                    local.get 8
                    i32.const 12
                    i32.const 0
                    local.get 9
                    i32.const 65535
                    i32.and
                    i32.const 0
                    local.get 1
                    i32.const 12
                    i32.add
                    call $fn_276
                    i32.store
                    local.get 1
                    i32.load offset=12
                    br_if 3 (;@5;)
                    local.get 3
                    local.get 3
                    i32.load offset=12
                    i32.const 1
                    i32.add
                    i32.store offset=12
                    i32.const 0
                    local.set 9
                    local.get 3
                    i32.load16_u offset=8
                    if  ;; label = @9
                      i32.const 0
                      local.set 5
                      loop  ;; label = @10
                        local.get 28
                        i32.load
                        local.get 0
                        local.get 1
                        i32.const 12
                        i32.add
                        local.tee 9
                        call $fn_332
                        local.set 21
                        local.get 1
                        i32.load offset=12
                        br_if 5 (;@5;)
                        local.get 0
                        local.get 9
                        call $fn_332
                        local.set 29
                        local.get 1
                        i32.load offset=12
                        br_if 5 (;@5;)
                        local.get 0
                        local.get 9
                        call $fn_332
                        local.set 30
                        local.get 1
                        i32.load offset=12
                        br_if 5 (;@5;)
                        local.get 5
                        i32.const 12
                        i32.mul
                        i32.add
                        local.tee 9
                        local.get 21
                        i32.extend16_s
                        local.tee 20
                        i32.const 2
                        i32.shl
                        i32.store
                        local.get 9
                        local.get 30
                        i32.extend16_s
                        local.tee 21
                        i32.const 2
                        i32.shl
                        i32.store offset=8
                        local.get 9
                        local.get 29
                        i32.extend16_s
                        local.tee 9
                        i32.const 2
                        i32.shl
                        i32.const 0
                        local.get 9
                        local.get 21
                        i32.le_s
                        select
                        i32.const 0
                        local.get 9
                        local.get 20
                        i32.ge_s
                        select
                        local.tee 9
                        i32.const 0
                        local.get 21
                        i32.const 0
                        i32.le_s
                        select
                        local.get 9
                        local.get 20
                        i32.const 0
                        i32.lt_s
                        select
                        i32.store offset=4
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 3
                        i32.load16_u offset=8
                        local.tee 9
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
                i32.const 0
                local.set 5
                local.get 3
                i32.const 0
                i32.store
                local.get 3
                local.get 8
                i32.const 8
                i32.const 0
                local.get 12
                i32.const 0
                local.get 1
                i32.const 12
                i32.add
                call $fn_276
                i32.store offset=4
                local.get 1
                i32.load offset=12
                br_if 1 (;@5;)
                local.get 12
                i32.eqz
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 3
                  i32.load offset=4
                  local.get 1
                  local.get 0
                  local.get 10
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 16
                  i32.add
                  call $fn_312
                  local.tee 13
                  i32.store offset=12
                  local.get 13
                  br_if 2 (;@5;)
                  local.get 1
                  local.get 0
                  i32.const 4
                  call $fn_695
                  local.tee 13
                  i32.store offset=12
                  local.get 13
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 13
                  local.get 0
                  local.get 1
                  i32.const 12
                  i32.add
                  local.tee 9
                  call $fn_332
                  local.tee 15
                  i32.store
                  local.get 1
                  i32.load offset=12
                  br_if 2 (;@5;)
                  local.get 13
                  local.get 8
                  i32.const 4
                  i32.const 0
                  local.get 15
                  i32.const 0
                  local.get 9
                  call $fn_276
                  i32.store offset=4
                  local.get 1
                  i32.load offset=12
                  br_if 2 (;@5;)
                  local.get 3
                  local.get 3
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                  i32.const 0
                  local.set 9
                  local.get 13
                  i32.load
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 0
                      local.get 1
                      i32.const 12
                      i32.add
                      call $fn_332
                      local.set 15
                      local.get 13
                      i32.load offset=4
                      local.get 9
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 15
                      i32.store
                      local.get 1
                      i32.load offset=12
                      br_if 4 (;@5;)
                      local.get 9
                      i32.const 1
                      i32.add
                      local.tee 9
                      local.get 13
                      i32.load
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 12
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 1
                i32.const 0
                i32.store offset=12
                br 1 (;@5;)
              end
              local.get 1
              i32.const 0
              i32.store offset=12
            end
            local.get 10
            if  ;; label = @5
              local.get 8
              local.get 10
              local.get 8
              i32.load offset=8
              call_indirect (type 2)
            end
            local.get 1
            i32.load offset=12
            if (result i32)  ;; label = @5
              local.get 3
              local.get 8
              call $fn_5653
              local.get 1
              i32.load offset=12
            else
              i32.const 0
            end
            local.set 3
            local.get 1
            i32.const 16
            i32.add
            global.set 0
            local.get 11
            local.get 3
            i32.store offset=76
            local.get 3
            br_if 2 (;@2;)
            local.get 11
            local.get 0
            local.get 6
            i32.load offset=1532
            local.get 7
            i32.add
            call $fn_312
            local.tee 1
            i32.store offset=76
            local.get 1
            br_if 2 (;@2;)
            local.get 11
            local.get 11
            i32.const 4
            i32.add
            local.get 0
            i32.const 0
            local.get 4
            call $fn_1380
            local.tee 1
            i32.store offset=76
            local.get 1
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 11
              i32.load offset=16
              local.tee 1
              i32.const 256
              i32.gt_u
              br_if 0 (;@5;)
              local.get 6
              local.get 1
              i32.store offset=2020
              local.get 19
              i32.const 648
              i32.const 0
              local.get 1
              i32.const 0
              local.get 11
              i32.const 76
              i32.add
              call $fn_365
              local.set 5
              local.get 11
              i32.load offset=76
              br_if 0 (;@5;)
              i32.const 0
              local.get 4
              local.get 11
              i32.load offset=16
              local.tee 1
              if (result i32)  ;; label = @6
                local.get 6
                i32.const 2024
                i32.add
                local.set 8
                i32.const 0
                local.set 3
                block  ;; label = @7
                  local.get 1
                  i32.const 4
                  i32.ge_u
                  if  ;; label = @8
                    local.get 1
                    i32.const -4
                    i32.and
                    local.set 3
                    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                    local.set 40
                    loop  ;; label = @9
                      local.get 8
                      local.get 23
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 5
                      i32x4.splat
                      local.get 40
                      v128.const i32x4 0x00000288 0x00000288 0x00000288 0x00000288
                      i32x4.mul
                      i32x4.add
                      v128.store align=4
                      local.get 40
                      v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                      i32x4.add
                      local.set 40
                      local.get 23
                      i32.const 4
                      i32.add
                      local.tee 23
                      local.get 3
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 1
                    local.get 3
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 8
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 5
                    local.get 3
                    i32.const 648
                    i32.mul
                    i32.add
                    i32.store
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 1
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                i32.const 16384
                i32.const 4096
                local.get 4
                select
                local.set 1
                local.get 6
                i32.const 2024
                i32.add
                local.set 5
                i32.const 0
                local.set 3
                loop  ;; label = @7
                  local.get 11
                  local.get 5
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 11
                  i32.const 4
                  i32.add
                  local.get 3
                  local.get 0
                  local.get 7
                  local.get 1
                  local.get 6
                  local.get 14
                  call $fn_5646
                  local.tee 8
                  i32.store offset=76
                  local.get 8
                  br_if 2 (;@5;)
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 11
                  i32.load offset=16
                  local.tee 8
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                local.get 8
                i32.const 1
                i32.gt_u
              else
                i32.const 0
              end
              select
              br_if 0 (;@5;)
              local.get 6
              i32.const 3048
              i32.add
              local.set 5
              local.get 6
              i32.load offset=1216
              local.set 8
              local.get 6
              i32.load offset=1536
              local.get 7
              i32.add
              local.set 1
              global.get 0
              i32.const 16
              i32.sub
              local.tee 3
              global.set 0
              local.get 3
              local.get 0
              local.get 1
              call $fn_312
              local.tee 1
              i32.store offset=12
              block  ;; label = @6
                local.get 1
                br_if 0 (;@6;)
                local.get 0
                local.get 3
                i32.const 12
                i32.add
                call $fn_564
                local.set 9
                local.get 3
                i32.load offset=12
                local.tee 1
                br_if 0 (;@6;)
                local.get 5
                i32.const 0
                i32.store offset=20
                local.get 5
                local.get 9
                i32.store8
                i32.const 3
                local.set 1
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    br_table 1 (;@7;) 2 (;@6;) 2 (;@6;) 0 (;@8;) 2 (;@6;)
                  end
                  local.get 0
                  local.get 3
                  i32.const 12
                  i32.add
                  call $fn_332
                  local.set 8
                  local.get 3
                  i32.load offset=12
                  local.tee 1
                  br_if 1 (;@6;)
                  i32.const 3
                  local.set 1
                  local.get 8
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 8
                  i32.const 3
                  i32.mul
                  i32.const 2
                  i32.add
                  local.set 8
                end
                local.get 5
                local.get 8
                i32.store offset=12
                local.get 0
                local.get 8
                local.get 5
                i32.const 8
                i32.add
                call $fn_726
                local.set 1
              end
              local.get 3
              i32.const 16
              i32.add
              global.set 0
              local.get 11
              local.get 1
              i32.store offset=76
            end
            local.get 11
            i32.const 4
            i32.add
            local.tee 1
            i32.load
            local.tee 3
            if  ;; label = @5
              local.get 1
              i32.const 32
              i32.add
              local.set 5
              local.get 3
              i32.load offset=28
              local.set 8
              local.get 1
              i32.load offset=32
              if  ;; label = @6
                local.get 3
                local.get 5
                call $fn_512
              end
              local.get 1
              i32.load offset=28
              local.tee 3
              if  ;; label = @6
                local.get 8
                local.get 3
                local.get 8
                i32.load offset=8
                call_indirect (type 2)
              end
              local.get 5
              i32.const 0
              i32.store
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store align=4
            end
            local.get 11
            i32.load offset=76
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 6
          i32.const 0
          i32.store offset=2020
        end
        local.get 6
        i32.load offset=1480
        i32.eqz
        if  ;; label = @3
          local.get 11
          i32.const 3
          i32.store offset=76
          br 1 (;@2;)
        end
        local.get 6
        local.get 6
        i32.load offset=1216
        i32.store offset=20
        local.get 11
        local.get 6
        i32.const 108
        i32.add
        local.get 6
        i32.const 1352
        i32.add
        i32.const 0
        i32.const 0
        call $fn_3498
        local.tee 1
        i32.store offset=76
        local.get 1
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 4
          br_if 0 (;@3;)
          local.get 6
          i32.load offset=20
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const 1180
          i32.add
          local.set 3
          local.get 6
          i32.load offset=1472
          local.set 5
          local.get 22
          local.get 6
          i32.load offset=1500
          i32.const 65535
          i32.ne
          i32.and
          local.set 16
          global.get 0
          i32.const 16
          i32.sub
          local.tee 8
          global.set 0
          local.get 0
          i32.load offset=28
          local.set 9
          local.get 8
          i32.const 0
          i32.store offset=8
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.const 3
                  i32.ge_u
                  if  ;; label = @8
                    local.get 3
                    local.get 5
                    local.get 7
                    i32.add
                    local.tee 5
                    i32.store offset=4
                    local.get 8
                    local.get 0
                    local.get 5
                    call $fn_312
                    local.tee 5
                    i32.store offset=8
                    local.get 5
                    br_if 3 (;@5;)
                    local.get 3
                    local.get 0
                    local.get 8
                    i32.const 8
                    i32.add
                    local.tee 5
                    call $fn_564
                    i32.store
                    local.get 8
                    i32.load offset=8
                    br_if 3 (;@5;)
                    local.get 3
                    local.get 9
                    i32.const 2
                    i32.const 0
                    local.get 1
                    i32.const 0
                    local.get 5
                    call $fn_276
                    local.tee 5
                    i32.store offset=8
                    local.get 8
                    i32.load offset=8
                    br_if 3 (;@5;)
                    local.get 5
                    i32.const 0
                    i32.store16
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.load
                        br_table 0 (;@10;) 1 (;@9;) 1 (;@9;) 4 (;@6;)
                      end
                      i32.const 1
                      local.set 5
                      local.get 8
                      local.get 0
                      local.get 1
                      i32.const 1
                      i32.shl
                      i32.const 2
                      i32.sub
                      call $fn_453
                      local.tee 10
                      i32.store offset=8
                      local.get 10
                      br_if 4 (;@5;)
                      local.get 1
                      i32.const 2
                      i32.ge_u
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 0
                          call $fn_511
                          local.set 10
                          local.get 3
                          i32.load offset=8
                          local.get 5
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 10
                          i32.store16
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 1
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 0
                      call $fn_379
                      br 2 (;@7;)
                    end
                    i32.const 1
                    local.set 10
                    local.get 1
                    i32.const 1
                    i32.le_u
                    br_if 1 (;@7;)
                    loop  ;; label = @9
                      local.get 0
                      local.get 8
                      i32.const 8
                      i32.add
                      local.tee 5
                      call $fn_332
                      local.set 12
                      local.get 8
                      i32.load offset=8
                      br_if 4 (;@5;)
                      block  ;; label = @10
                        local.get 3
                        i32.load
                        i32.const 2
                        i32.eq
                        if  ;; label = @11
                          local.get 0
                          local.get 5
                          call $fn_332
                          local.set 13
                          local.get 8
                          i32.load offset=8
                          i32.eqz
                          br_if 1 (;@10;)
                          br 6 (;@5;)
                        end
                        local.get 0
                        local.get 8
                        i32.const 8
                        i32.add
                        call $fn_564
                        local.set 13
                        local.get 8
                        i32.load offset=8
                        br_if 5 (;@5;)
                      end
                      block  ;; label = @10
                        local.get 1
                        local.get 10
                        i32.le_u
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load offset=8
                        local.set 15
                        i32.const 0
                        local.set 5
                        local.get 12
                        i32.const 65535
                        i32.xor
                        local.get 13
                        local.get 13
                        i32.const 65535
                        i32.xor
                        local.get 12
                        i32.lt_u
                        select
                        local.tee 19
                        local.get 1
                        local.get 10
                        i32.const -1
                        i32.xor
                        i32.add
                        local.tee 13
                        local.get 13
                        local.get 19
                        i32.gt_u
                        select
                        local.tee 13
                        i32.const 7
                        i32.ge_u
                        if  ;; label = @11
                          local.get 15
                          local.get 10
                          i32.const 1
                          i32.shl
                          i32.add
                          local.set 20
                          local.get 12
                          i16x8.splat
                          v128.const i32x4 0x00010000 0x00030002 0x00050004 0x00070006
                          i16x8.add
                          local.set 40
                          local.get 12
                          local.get 13
                          i32.const 1
                          i32.add
                          local.tee 21
                          i32.const -8
                          i32.and
                          local.tee 5
                          i32.add
                          local.set 12
                          local.get 5
                          local.get 10
                          i32.add
                          local.set 10
                          i32.const 0
                          local.set 13
                          loop  ;; label = @12
                            local.get 20
                            local.get 13
                            i32.const 1
                            i32.shl
                            i32.add
                            local.get 40
                            v128.store align=2
                            local.get 40
                            v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                            i16x8.add
                            local.set 40
                            local.get 13
                            i32.const 8
                            i32.add
                            local.tee 13
                            local.get 5
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 5
                          local.get 21
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        loop  ;; label = @11
                          local.get 15
                          local.get 10
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 12
                          i32.store16
                          local.get 10
                          i32.const 1
                          i32.add
                          local.tee 10
                          local.get 1
                          i32.ge_u
                          br_if 1 (;@10;)
                          local.get 12
                          i32.const 1
                          i32.add
                          local.set 12
                          local.get 5
                          local.get 19
                          i32.lt_u
                          local.get 5
                          i32.const 1
                          i32.add
                          local.set 5
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 1
                      local.get 10
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 5
                  i32.store offset=4
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.const 1
                        i32.sub
                        br_table 1 (;@9;) 2 (;@8;) 0 (;@10;)
                      end
                      local.get 1
                      i32.const 229
                      i32.gt_u
                      br_if 3 (;@6;)
                      local.get 3
                      local.get 9
                      i32.const 2
                      i32.const 0
                      local.get 1
                      i32.const 0
                      local.get 8
                      i32.const 8
                      i32.add
                      call $fn_276
                      local.tee 5
                      i32.store offset=8
                      local.get 8
                      i32.load offset=8
                      br_if 4 (;@5;)
                      local.get 1
                      i32.const 1
                      i32.shl
                      local.tee 10
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 5
                      i32.const 159696
                      local.get 10
                      memory.copy
                      br 2 (;@7;)
                    end
                    local.get 1
                    i32.const 166
                    i32.gt_u
                    br_if 2 (;@6;)
                    local.get 3
                    local.get 9
                    i32.const 2
                    i32.const 0
                    local.get 1
                    i32.const 0
                    local.get 8
                    i32.const 8
                    i32.add
                    call $fn_276
                    local.tee 5
                    i32.store offset=8
                    local.get 8
                    i32.load offset=8
                    br_if 3 (;@5;)
                    local.get 1
                    i32.const 1
                    i32.shl
                    local.tee 10
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 5
                    i32.const 160160
                    local.get 10
                    memory.copy
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 87
                  i32.gt_u
                  br_if 1 (;@6;)
                  local.get 3
                  local.get 9
                  i32.const 2
                  i32.const 0
                  local.get 1
                  i32.const 0
                  local.get 8
                  i32.const 8
                  i32.add
                  call $fn_276
                  local.tee 5
                  i32.store offset=8
                  local.get 8
                  i32.load offset=8
                  br_if 2 (;@5;)
                  local.get 1
                  i32.const 1
                  i32.shl
                  local.tee 10
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 160496
                  local.get 10
                  memory.copy
                end
                block  ;; label = @7
                  local.get 16
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=8
                    local.set 5
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 5
                  local.get 8
                  i32.const 0
                  i32.store offset=12
                  block  ;; label = @8
                    local.get 3
                    i32.load offset=16
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load offset=8
                    local.set 12
                    i32.const 0
                    local.set 10
                    block  ;; label = @9
                      local.get 1
                      i32.const 8
                      i32.ge_u
                      if  ;; label = @10
                        local.get 1
                        i32.const -8
                        i32.and
                        local.set 5
                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                        local.set 40
                        loop  ;; label = @11
                          local.get 12
                          local.get 10
                          i32.const 1
                          i32.shl
                          i32.add
                          v128.load align=2
                          local.get 40
                          i16x8.max_u
                          local.set 40
                          local.get 10
                          i32.const 8
                          i32.add
                          local.tee 10
                          local.get 5
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 40
                        local.get 40
                        local.get 40
                        i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 0 1 0 1 0 1
                        i16x8.max_u
                        local.tee 40
                        local.get 40
                        local.get 40
                        i8x16.shuffle 4 5 6 7 0 1 0 1 0 1 0 1 0 1 0 1
                        i16x8.max_u
                        local.tee 40
                        local.get 40
                        local.get 40
                        i8x16.shuffle 2 3 0 1 0 1 0 1 0 1 0 1 0 1 0 1
                        i16x8.max_u
                        i16x8.extract_lane_u 0
                        local.set 10
                        local.get 1
                        local.get 5
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      loop  ;; label = @10
                        local.get 12
                        local.get 5
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        local.tee 13
                        local.get 10
                        i32.const 65535
                        i32.and
                        local.tee 10
                        local.get 10
                        local.get 13
                        i32.lt_u
                        select
                        local.set 10
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 1
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    local.get 9
                    i32.const 2
                    i32.const 0
                    local.get 10
                    i32.const 65535
                    i32.and
                    local.tee 10
                    i32.const 1
                    i32.add
                    i32.const 0
                    local.get 8
                    i32.const 12
                    i32.add
                    call $fn_365
                    local.tee 12
                    i32.store offset=12
                    local.get 8
                    i32.load offset=12
                    local.tee 5
                    br_if 0 (;@8;)
                    local.get 1
                    i32.const 1
                    i32.sub
                    local.set 5
                    local.get 3
                    i32.load offset=8
                    local.set 13
                    loop  ;; label = @9
                      local.get 12
                      local.get 13
                      local.get 5
                      i32.const 1
                      i32.shl
                      i32.add
                      i32.load16_u
                      i32.const 1
                      i32.shl
                      i32.add
                      local.get 5
                      i32.store16
                      local.get 5
                      i32.const 1
                      i32.sub
                      local.tee 5
                      local.get 1
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    local.get 1
                    i32.store offset=20
                    local.get 3
                    local.get 10
                    i32.store offset=16
                    i32.const 0
                    local.set 5
                  end
                  local.get 8
                  local.get 5
                  i32.store offset=8
                end
                local.get 5
                br_if 1 (;@5;)
                i32.const 0
                br 2 (;@4;)
              end
              local.get 8
              i32.const 3
              i32.store offset=8
            end
            local.get 3
            i32.load offset=8
            local.tee 1
            if  ;; label = @5
              local.get 9
              local.get 1
              local.get 9
              i32.load offset=8
              call_indirect (type 2)
            end
            local.get 3
            i32.const 0
            i32.store offset=8
            local.get 3
            i32.load offset=12
            local.tee 1
            if  ;; label = @5
              local.get 9
              local.get 1
              local.get 9
              i32.load offset=8
              call_indirect (type 2)
            end
            local.get 3
            i64.const 0
            i64.store align=4
            local.get 3
            i32.const 0
            i32.store offset=12
            local.get 8
            i32.load offset=8
          end
          local.set 1
          local.get 8
          i32.const 16
          i32.add
          global.set 0
          local.get 11
          local.get 1
          i32.store offset=76
          local.get 1
          br_if 1 (;@2;)
          local.get 6
          i32.load offset=1500
          i32.const 65535
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          i32.const 144
          i32.add
          local.set 10
          local.get 6
          i32.load offset=20
          local.set 12
          local.get 0
          local.set 5
          local.get 6
          i32.load offset=1476
          local.set 1
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.set 40
          i32.const 0
          local.set 20
          global.get 0
          i32.const 16
          i32.sub
          local.tee 9
          global.set 0
          i32.const 3
          local.set 0
          block  ;; label = @4
            local.get 3
            i32.load offset=8
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 2
            i32.ge_u
            if  ;; label = @5
              local.get 10
              i32.const 12
              i32.add
              local.tee 15
              i32.const 0
              i32.const 1024
              memory.fill
              local.get 10
              local.get 1
              local.get 7
              i32.add
              local.tee 0
              i32.store offset=4
              local.get 9
              local.get 5
              local.get 0
              call $fn_312
              local.tee 0
              i32.store offset=8
              local.get 0
              br_if 1 (;@4;)
              local.get 10
              local.get 5
              local.get 9
              i32.const 8
              i32.add
              local.tee 1
              call $fn_564
              i32.store
              local.get 9
              i32.load offset=8
              local.tee 0
              br_if 1 (;@4;)
              local.get 5
              local.get 1
              call $fn_564
              local.set 13
              local.get 9
              i32.load offset=8
              local.tee 0
              br_if 1 (;@4;)
              local.get 10
              i32.const 524
              i32.add
              local.set 19
              i32.const 3
              local.set 0
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 10
                    i32.load
                    i32.const 127
                    i32.and
                    br_table 0 (;@8;) 1 (;@7;) 4 (;@4;)
                  end
                  local.get 10
                  local.get 13
                  i32.const 1
                  i32.add
                  i32.store offset=8
                  local.get 9
                  local.get 5
                  local.get 13
                  call $fn_453
                  local.tee 0
                  i32.store offset=8
                  local.get 0
                  br_if 3 (;@4;)
                  block  ;; label = @8
                    local.get 13
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 0
                    local.get 5
                    i32.load offset=32
                    local.set 1
                    local.get 13
                    i32.const 1
                    i32.ne
                    if  ;; label = @9
                      local.get 13
                      i32.const 254
                      i32.and
                      local.set 16
                      i32.const 0
                      local.set 8
                      loop  ;; label = @10
                        local.get 0
                        local.get 12
                        i32.lt_u
                        if  ;; label = @11
                          local.get 19
                          local.get 1
                          i32.load8_u
                          i32.const 1
                          i32.shl
                          local.tee 7
                          i32.add
                          local.get 0
                          i32.store16
                          local.get 7
                          local.get 15
                          i32.add
                          local.get 3
                          i32.load offset=8
                          local.get 0
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          i32.store16
                        end
                        local.get 12
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 7
                        i32.gt_u
                        if  ;; label = @11
                          local.get 19
                          local.get 1
                          i32.load8_u offset=1
                          i32.const 1
                          i32.shl
                          local.tee 20
                          i32.add
                          local.get 7
                          i32.store16
                          local.get 15
                          local.get 20
                          i32.add
                          local.get 3
                          i32.load offset=8
                          local.get 7
                          i32.const 1
                          i32.shl
                          i32.add
                          i32.load16_u
                          i32.store16
                        end
                        local.get 1
                        i32.const 2
                        i32.add
                        local.set 1
                        local.get 0
                        i32.const 2
                        i32.add
                        local.set 0
                        local.get 8
                        i32.const 2
                        i32.add
                        local.tee 8
                        local.get 16
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 13
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 12
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 19
                    local.get 1
                    i32.load8_u
                    i32.const 1
                    i32.shl
                    local.tee 1
                    i32.add
                    local.get 0
                    i32.store16
                    local.get 1
                    local.get 15
                    i32.add
                    local.get 3
                    i32.load offset=8
                    local.get 0
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    i32.store16
                  end
                  local.get 5
                  call $fn_379
                  br 1 (;@6;)
                end
                local.get 10
                i32.const 0
                i32.store offset=8
                local.get 13
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1
                local.set 0
                loop  ;; label = @7
                  local.get 0
                  local.set 1
                  local.get 5
                  local.get 9
                  i32.const 8
                  i32.add
                  local.tee 7
                  call $fn_564
                  local.set 8
                  local.get 9
                  i32.load offset=8
                  local.tee 0
                  br_if 3 (;@4;)
                  local.get 5
                  local.get 7
                  call $fn_564
                  local.set 16
                  local.get 9
                  i32.load offset=8
                  local.tee 0
                  br_if 3 (;@4;)
                  local.get 16
                  i32.const 1
                  i32.add
                  local.set 0
                  local.get 16
                  local.get 10
                  i32.load offset=8
                  local.tee 7
                  i32.ge_u
                  if  ;; label = @8
                    local.get 10
                    local.get 0
                    i32.store offset=8
                    local.get 0
                    local.set 7
                  end
                  block  ;; label = @8
                    local.get 1
                    local.get 0
                    local.get 1
                    i32.add
                    local.tee 0
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 16
                    i32.const 1
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.get 12
                      i32.lt_u
                      if  ;; label = @10
                        local.get 19
                        local.get 8
                        i32.const 1
                        i32.shl
                        local.tee 21
                        i32.add
                        local.get 1
                        i32.store16
                        local.get 15
                        local.get 21
                        i32.add
                        local.get 3
                        i32.load offset=8
                        local.get 1
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        i32.store16
                      end
                      local.get 8
                      i32.const 1
                      i32.add
                      local.set 8
                      local.get 1
                      i32.const 1
                      i32.add
                      local.set 1
                    end
                    local.get 16
                    i32.eqz
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        local.get 12
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 8
                        i32.const 255
                        i32.gt_u
                        br_if 0 (;@10;)
                        local.get 19
                        local.get 8
                        i32.const 1
                        i32.shl
                        local.tee 16
                        i32.add
                        local.get 1
                        i32.store16
                        local.get 15
                        local.get 16
                        i32.add
                        local.get 3
                        i32.load offset=8
                        local.get 1
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        i32.store16
                      end
                      block  ;; label = @10
                        local.get 1
                        i32.const 1
                        i32.add
                        local.tee 16
                        local.get 12
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 8
                        i32.const 1
                        i32.add
                        local.tee 21
                        i32.const 255
                        i32.gt_u
                        br_if 0 (;@10;)
                        local.get 19
                        local.get 21
                        i32.const 1
                        i32.shl
                        local.tee 21
                        i32.add
                        local.get 16
                        i32.store16
                        local.get 15
                        local.get 21
                        i32.add
                        local.get 3
                        i32.load offset=8
                        local.get 16
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u
                        i32.store16
                      end
                      local.get 8
                      i32.const 2
                      i32.add
                      local.set 8
                      local.get 1
                      i32.const 2
                      i32.add
                      local.tee 1
                      local.get 0
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 20
                  i32.const 1
                  i32.add
                  local.tee 20
                  local.get 13
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 7
                i32.const 257
                i32.lt_u
                br_if 0 (;@6;)
                local.get 10
                i32.const 256
                i32.store offset=8
              end
              local.get 10
              i32.load8_u
              i32.const 128
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 9
                i32.load offset=8
                local.set 0
                br 2 (;@4;)
              end
              local.get 5
              local.get 9
              i32.const 8
              i32.add
              call $fn_564
              local.set 1
              local.get 9
              i32.load offset=8
              local.tee 0
              br_if 1 (;@4;)
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 5
                local.get 9
                i32.const 8
                i32.add
                local.tee 7
                call $fn_564
                local.set 10
                local.get 9
                i32.load offset=8
                local.tee 0
                br_if 2 (;@4;)
                local.get 5
                local.get 7
                call $fn_332
                local.set 7
                local.get 9
                i32.load offset=8
                local.tee 0
                br_if 2 (;@4;)
                local.get 15
                local.get 10
                i32.const 1
                i32.shl
                local.tee 10
                i32.add
                local.get 7
                i32.store16
                block  ;; label = @7
                  local.get 12
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=8
                  local.set 13
                  i32.const 0
                  local.set 0
                  loop  ;; label = @8
                    local.get 7
                    local.get 13
                    local.get 0
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    i32.eq
                    if  ;; label = @9
                      local.get 10
                      local.get 19
                      i32.add
                      local.get 0
                      i32.store16
                      br 2 (;@7;)
                    end
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 0
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                i32.const 0
                local.set 0
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 10
            i32.const 12
            i32.add
            local.set 0
            block  ;; label = @5
              local.get 1
              i32.const 1
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 159056
                i32.const 512
                memory.copy
                br 1 (;@5;)
              end
              local.get 0
              i32.const 160672
              i32.const 512
              memory.copy
            end
            local.get 10
            i32.const 0
            i32.store offset=8
            local.get 10
            local.get 1
            i32.store offset=4
            local.get 5
            i32.load offset=28
            local.set 5
            local.get 9
            i32.const 0
            i32.store offset=12
            local.get 3
            i32.load offset=16
            local.tee 8
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 8
              local.get 12
              if  ;; label = @6
                local.get 3
                i32.load offset=8
                local.set 7
                i32.const 0
                local.set 1
                i32.const 0
                local.set 0
                block  ;; label = @7
                  local.get 12
                  i32.const 8
                  i32.ge_u
                  if  ;; label = @8
                    local.get 12
                    i32.const -8
                    i32.and
                    local.set 0
                    loop  ;; label = @9
                      local.get 7
                      local.get 1
                      i32.const 1
                      i32.shl
                      i32.add
                      v128.load align=2
                      local.get 40
                      i16x8.max_u
                      local.set 40
                      local.get 1
                      i32.const 8
                      i32.add
                      local.tee 1
                      local.get 0
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 40
                    local.get 40
                    local.get 40
                    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 0 1 0 1 0 1
                    i16x8.max_u
                    local.tee 40
                    local.get 40
                    local.get 40
                    i8x16.shuffle 4 5 6 7 0 1 0 1 0 1 0 1 0 1 0 1
                    i16x8.max_u
                    local.tee 40
                    local.get 40
                    local.get 40
                    i8x16.shuffle 2 3 0 1 0 1 0 1 0 1 0 1 0 1 0 1
                    i16x8.max_u
                    i16x8.extract_lane_u 0
                    local.set 1
                    local.get 0
                    local.get 12
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 7
                    local.get 0
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    local.tee 8
                    local.get 1
                    i32.const 65535
                    i32.and
                    local.tee 1
                    local.get 1
                    local.get 8
                    i32.lt_u
                    select
                    local.set 1
                    local.get 0
                    i32.const 1
                    i32.add
                    local.tee 0
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 1
                i32.const 65535
                i32.and
                local.set 8
              end
              local.get 3
              local.get 5
              i32.const 2
              i32.const 0
              local.get 8
              i32.const 1
              i32.add
              i32.const 0
              local.get 9
              i32.const 12
              i32.add
              call $fn_365
              local.tee 1
              i32.store offset=12
              local.get 9
              i32.load offset=12
              local.tee 0
              br_if 1 (;@4;)
              local.get 12
              if  ;; label = @6
                local.get 12
                i32.const 1
                i32.sub
                local.set 0
                local.get 3
                i32.load offset=8
                local.set 7
                loop  ;; label = @7
                  local.get 1
                  local.get 7
                  local.get 0
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 0
                  i32.store16
                  local.get 0
                  i32.const 1
                  i32.sub
                  local.tee 0
                  local.get 12
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              local.get 12
              i32.store offset=20
              local.get 3
              local.get 8
              i32.store offset=16
            end
            local.get 10
            i32.const 524
            i32.add
            local.set 1
            local.get 10
            i32.const 12
            i32.add
            local.set 12
            i32.const 0
            local.set 0
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 12
                  local.get 0
                  i32.const 1
                  i32.shl
                  local.tee 7
                  i32.add
                  local.tee 13
                  i32.load16_u
                  local.tee 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 8
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load offset=12
                  local.get 5
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  local.tee 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 7
                  i32.add
                  local.get 5
                  i32.store16
                  local.get 10
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 1
                local.get 7
                i32.add
                i32.const 0
                i32.store16
                local.get 13
                i32.const 0
                i32.store16
                local.get 0
                i32.const 1
                i32.add
                local.set 0
              end
              local.get 0
              i32.const 256
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 0
            local.set 0
          end
          local.get 9
          i32.const 16
          i32.add
          global.set 0
          local.get 11
          local.get 0
          i32.store offset=76
          local.get 0
          br_if 1 (;@2;)
        end
        local.get 6
        local.get 6
        local.get 18
        call $fn_5655
        i32.store offset=1348
      end
      local.get 11
      i32.load offset=40
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.load offset=28
        local.set 1
        local.get 11
        i32.load offset=72
        if  ;; label = @3
          local.get 0
          local.get 11
          i32.const 72
          i32.add
          call $fn_512
        end
        local.get 11
        i32.load offset=68
        local.tee 0
        if  ;; label = @3
          local.get 1
          local.get 0
          local.get 1
          i32.load offset=8
          call_indirect (type 2)
        end
      end
      local.get 11
      i32.load offset=76
      local.set 7
      local.get 11
      i32.const 80
      i32.add
      global.set 0
      local.get 17
      local.get 7
      i32.store offset=12
      local.get 7
      br_if 0 (;@1;)
      local.get 2
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 14
        local.get 6
        i32.load offset=16
        i32.store
        i32.const 0
        local.set 7
        br 1 (;@1;)
      end
      local.get 6
      local.get 26
      i32.store offset=3084
      local.get 6
      local.get 24
      i32.store offset=3080
      local.get 6
      local.get 25
      i32.store offset=3076
      local.get 14
      local.get 2
      i32.const 65535
      i32.and
      local.tee 28
      i32.store offset=4
      local.get 14
      local.get 6
      i32.load offset=20
      i32.store offset=16
      local.get 6
      i32.load offset=1500
      i32.const 65535
      i32.eq
      if  ;; label = @2
        i32.const 11
        local.set 7
        local.get 24
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 14
      i32.load8_u offset=9
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 17
        local.get 14
        local.get 2
        i32.const 16
        i32.shr_u
        call $fn_5675
        local.tee 7
        i32.store offset=12
        local.get 7
        br_if 1 (;@1;)
      end
      local.get 6
      i32.load8_u offset=1432
      i32.eqz
      if  ;; label = @2
        local.get 6
        local.get 22
        if (result i32)  ;; label = @3
          i32.const 1000
        else
          local.get 14
          i32.load16_u offset=68
        end
        i32.store offset=1436
      end
      local.get 6
      block (result i32)  ;; label = @2
        local.get 6
        i32.load offset=1428
        local.tee 7
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.load offset=1424
          local.set 7
        end
        local.get 7
        local.get 7
        i32.const 31
        i32.shr_s
        local.tee 0
        i32.xor
        local.get 0
        i32.sub
        local.tee 0
        i32.const 65536
        i32.eq
        if  ;; label = @3
          local.get 6
          i32.load offset=1444
          br 1 (;@2;)
        end
        local.get 6
        local.get 6
        i32.load offset=1436
        local.get 0
        call $fn_295
        i32.store offset=1436
        local.get 6
        local.get 6
        i32.load offset=1416
        local.get 0
        call $fn_295
        i32.store offset=1416
        local.get 6
        local.get 6
        i32.load offset=1424
        local.get 0
        call $fn_295
        i32.store offset=1424
        local.get 6
        local.get 6
        i32.load offset=1420
        local.get 0
        call $fn_295
        i32.store offset=1420
        local.get 6
        local.get 6
        i32.load offset=1428
        local.get 0
        call $fn_295
        i32.store offset=1428
        local.get 6
        local.get 6
        i32.load offset=1440
        local.get 0
        call $fn_295
        i32.store offset=1440
        local.get 6
        i32.load offset=1444
        local.get 0
        call $fn_295
      end
      i32.const 16
      i32.shr_s
      i32.store offset=1444
      local.get 6
      local.get 6
      i32.load16_s offset=1442
      i32.store offset=1440
      local.get 6
      i32.load offset=2020
      local.tee 3
      if  ;; label = @2
        local.get 6
        i32.const 1416
        i32.add
        local.set 2
        local.get 6
        i32.const 2024
        i32.add
        local.set 29
        loop  ;; label = @3
          block  ;; label = @4
            local.get 29
            local.get 3
            i32.const 1
            i32.sub
            local.tee 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 1
            i32.load8_u offset=60
            if  ;; label = @5
              local.get 6
              i32.load8_u offset=1432
              i32.eqz
              br_if 1 (;@4;)
              i32.const 1
              local.set 0
              local.get 6
              i32.load offset=1436
              local.tee 7
              i32.const 2
              i32.ge_u
              if  ;; label = @6
                i32.const 1
                local.get 7
                local.get 1
                i32.load offset=64
                local.tee 0
                local.get 0
                local.get 7
                i32.gt_u
                select
                local.get 0
                i32.const 1
                i32.le_u
                select
                local.set 0
              end
              local.get 1
              i32.const 44
              i32.add
              local.set 7
              block  ;; label = @6
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 7
                i32.load
                local.set 5
                local.get 2
                i32.load
                local.set 9
                i32.const 2147483647
                local.set 15
                i32.const 2147483647
                local.set 19
                i64.const 0
                local.get 0
                i32.const 16
                i32.shl
                i64.extend_i32_s
                local.tee 37
                i64.sub
                local.get 37
                local.get 0
                i32.const 0
                i32.lt_s
                local.tee 30
                select
                local.tee 37
                i64.eqz
                local.tee 18
                i32.eqz
                if  ;; label = @7
                  i64.const 0
                  local.get 5
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  select
                  i64.const 0
                  local.get 9
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 9
                  i32.const 0
                  i32.lt_s
                  select
                  i64.mul
                  local.get 37
                  i64.const 1
                  i64.shr_u
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                  local.set 19
                end
                i32.const 0
                local.get 9
                i32.const 31
                i32.shr_s
                i32.const 1
                i32.or
                local.tee 12
                i32.sub
                local.tee 16
                local.get 12
                local.get 5
                i32.const 0
                i32.lt_s
                select
                local.set 24
                local.get 7
                i32.load offset=8
                local.set 11
                local.get 2
                i32.load offset=4
                local.set 10
                local.get 18
                i32.eqz
                if  ;; label = @7
                  i64.const 0
                  local.get 11
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 11
                  i32.const 0
                  i32.lt_s
                  select
                  i64.const 0
                  local.get 10
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 10
                  i32.const 0
                  i32.lt_s
                  select
                  i64.mul
                  local.get 37
                  i64.const 1
                  i64.shr_u
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                  local.set 15
                end
                i32.const 0
                i32.const 0
                i32.const -1
                i32.const 1
                local.get 10
                i32.const 0
                i32.lt_s
                local.tee 21
                select
                local.tee 20
                i32.sub
                local.tee 23
                local.get 20
                local.get 11
                i32.const 0
                i32.lt_s
                select
                local.tee 32
                i32.sub
                local.set 33
                local.get 0
                i32.const 0
                i32.lt_s
                local.set 13
                local.get 7
                i32.load offset=4
                local.set 8
                i32.const 0
                local.get 23
                local.get 20
                block (result i32)  ;; label = @7
                  local.get 37
                  i64.eqz
                  if  ;; label = @8
                    i32.const 2147483647
                    local.set 20
                    i32.const 0
                    local.get 16
                    local.get 12
                    local.get 8
                    i32.const 0
                    i32.lt_s
                    select
                    local.tee 9
                    i32.sub
                    local.get 9
                    local.get 13
                    select
                    i32.const 2147483647
                    i32.mul
                    local.set 16
                    local.get 7
                    i32.load offset=12
                    local.tee 12
                    i32.const 31
                    i32.shr_u
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.get 16
                  local.get 12
                  local.get 8
                  i32.const 0
                  i32.lt_s
                  local.tee 12
                  select
                  local.tee 16
                  i32.sub
                  local.get 16
                  local.get 13
                  select
                  local.get 37
                  i64.const 1
                  i64.shr_u
                  local.tee 36
                  i64.const 0
                  local.get 8
                  i64.extend_i32_s
                  local.tee 38
                  i64.sub
                  local.get 38
                  local.get 12
                  select
                  i64.const 0
                  local.get 9
                  i64.extend_i32_s
                  local.tee 38
                  i64.sub
                  local.get 38
                  local.get 9
                  i32.const 0
                  i32.lt_s
                  select
                  i64.mul
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                  i32.mul
                  local.set 16
                  local.get 36
                  i64.const 0
                  local.get 7
                  i32.load offset=12
                  local.tee 12
                  i64.extend_i32_s
                  local.tee 38
                  i64.sub
                  local.get 38
                  local.get 12
                  i32.const 0
                  i32.lt_s
                  select
                  i64.const 0
                  local.get 10
                  i64.extend_i32_s
                  local.tee 38
                  i64.sub
                  local.get 38
                  local.get 21
                  select
                  i64.mul
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                  local.set 20
                  local.get 12
                  i32.const 31
                  i32.shr_u
                end
                local.tee 21
                select
                local.tee 9
                i32.sub
                local.get 9
                local.get 0
                i32.const 0
                i32.lt_s
                local.tee 34
                select
                local.set 35
                local.get 2
                i32.load offset=8
                local.set 9
                i32.const 2147483647
                local.set 23
                i32.const 2147483647
                local.set 25
                local.get 18
                i32.eqz
                if  ;; label = @7
                  i64.const 0
                  local.get 9
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 9
                  i32.const 0
                  i32.lt_s
                  select
                  i64.const 0
                  local.get 5
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  select
                  i64.mul
                  local.get 37
                  i64.const 1
                  i64.shr_u
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                  local.set 25
                end
                local.get 25
                i32.const 0
                i32.const 0
                local.get 9
                i32.const 31
                i32.shr_s
                i32.const 1
                i32.or
                local.tee 10
                i32.sub
                local.tee 26
                local.get 10
                local.get 5
                i32.const 0
                i32.lt_s
                select
                local.tee 5
                i32.sub
                local.get 5
                local.get 34
                select
                i32.mul
                local.get 2
                i32.load offset=12
                local.set 5
                local.get 18
                i32.eqz
                if  ;; label = @7
                  i64.const 0
                  local.get 5
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  select
                  i64.const 0
                  local.get 11
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 11
                  i32.const 0
                  i32.lt_s
                  select
                  i64.mul
                  local.get 37
                  i64.const 1
                  i64.shr_u
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                  local.set 23
                end
                i32.const 0
                local.get 24
                i32.sub
                local.get 24
                local.get 30
                select
                local.get 19
                i32.mul
                local.get 33
                local.get 32
                local.get 13
                select
                local.get 15
                i32.mul
                i32.add
                local.set 13
                local.get 20
                local.get 35
                i32.mul
                local.get 16
                i32.add
                local.set 15
                local.get 23
                i32.const 0
                i32.const 0
                i32.const -1
                i32.const 1
                local.get 5
                i32.const 0
                i32.lt_s
                local.tee 19
                select
                local.tee 18
                i32.sub
                local.tee 16
                local.get 18
                local.get 11
                i32.const 0
                i32.lt_s
                select
                local.tee 11
                i32.sub
                local.get 11
                local.get 0
                i32.const 0
                i32.lt_s
                local.tee 11
                select
                i32.mul
                i32.add
                local.set 24
                block (result i32)  ;; label = @7
                  local.get 37
                  i64.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.get 26
                    local.get 10
                    local.get 8
                    i32.const 0
                    i32.lt_s
                    select
                    local.tee 5
                    i32.sub
                    local.get 5
                    local.get 11
                    select
                    i32.const 2147483647
                    i32.mul
                    local.set 11
                    i32.const 2147483647
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.get 26
                  local.get 10
                  local.get 8
                  i32.const 0
                  i32.lt_s
                  local.tee 10
                  select
                  local.tee 20
                  i32.sub
                  local.get 20
                  local.get 11
                  select
                  local.get 37
                  i64.const 1
                  i64.shr_u
                  local.tee 36
                  i64.const 0
                  local.get 9
                  i64.extend_i32_s
                  local.tee 38
                  i64.sub
                  local.get 38
                  local.get 9
                  i32.const 0
                  i32.lt_s
                  select
                  i64.const 0
                  local.get 8
                  i64.extend_i32_s
                  local.tee 38
                  i64.sub
                  local.get 38
                  local.get 10
                  select
                  i64.mul
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                  i32.mul
                  local.set 11
                  local.get 36
                  i64.const 0
                  local.get 5
                  i64.extend_i32_s
                  local.tee 38
                  i64.sub
                  local.get 38
                  local.get 19
                  select
                  i64.const 0
                  local.get 12
                  i64.extend_i32_s
                  local.tee 38
                  i64.sub
                  local.get 38
                  local.get 21
                  select
                  i64.mul
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                end
                local.set 5
                local.get 7
                local.get 24
                i32.store offset=8
                local.get 7
                local.get 15
                i32.store offset=4
                local.get 7
                local.get 13
                i32.store
                local.get 7
                local.get 5
                i32.const 0
                local.get 16
                local.get 18
                local.get 21
                select
                local.tee 7
                i32.sub
                local.get 7
                local.get 0
                i32.const 0
                i32.lt_s
                select
                i32.mul
                local.get 11
                i32.add
                i32.store offset=12
              end
              block  ;; label = @6
                local.get 1
                i32.const -68
                i32.eq
                br_if 0 (;@6;)
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.load
                local.set 5
                local.get 1
                i32.load offset=68
                local.set 7
                i32.const 2147483647
                local.set 9
                i32.const 2147483647
                local.set 18
                i64.const 0
                local.get 0
                i32.const 16
                i32.shl
                i64.extend_i32_s
                local.tee 37
                i64.sub
                local.get 37
                local.get 0
                i32.const 0
                i32.lt_s
                local.tee 8
                select
                local.tee 37
                i64.eqz
                local.tee 12
                i32.eqz
                if  ;; label = @7
                  i64.const 0
                  local.get 5
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  select
                  i64.const 0
                  local.get 7
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 7
                  i32.const 0
                  i32.lt_s
                  select
                  i64.mul
                  local.get 37
                  i64.const 1
                  i64.shr_u
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                  local.set 18
                end
                local.get 18
                i32.const 0
                i32.const 0
                local.get 7
                i32.const 31
                i32.shr_s
                i32.const 1
                i32.or
                local.tee 11
                i32.sub
                local.tee 10
                local.get 11
                local.get 5
                i32.const 0
                i32.lt_s
                select
                local.tee 5
                i32.sub
                local.get 5
                local.get 8
                select
                i32.mul
                local.get 2
                i32.load offset=4
                local.set 8
                local.get 1
                i32.load offset=72
                local.set 5
                local.get 12
                i32.eqz
                if  ;; label = @7
                  i64.const 0
                  local.get 8
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 8
                  i32.const 0
                  i32.lt_s
                  select
                  i64.const 0
                  local.get 5
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 5
                  i32.const 0
                  i32.lt_s
                  select
                  i64.mul
                  local.get 37
                  i64.const 1
                  i64.shr_u
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                  local.set 9
                end
                local.get 9
                i32.const 0
                i32.const 0
                i32.const -1
                i32.const 1
                local.get 5
                i32.const 0
                i32.lt_s
                local.tee 15
                select
                local.tee 12
                i32.sub
                local.tee 19
                local.get 12
                local.get 8
                i32.const 0
                i32.lt_s
                select
                local.tee 8
                i32.sub
                local.get 8
                local.get 0
                i32.const 0
                i32.lt_s
                local.tee 18
                select
                i32.mul
                i32.add
                local.set 9
                local.get 2
                i32.load offset=8
                local.set 8
                block (result i32)  ;; label = @7
                  local.get 37
                  i64.eqz
                  if  ;; label = @8
                    i32.const 2147483647
                    local.set 7
                    i32.const 0
                    local.get 10
                    local.get 11
                    local.get 8
                    i32.const 0
                    i32.lt_s
                    select
                    local.tee 5
                    i32.sub
                    local.get 5
                    local.get 18
                    select
                    i32.const 2147483647
                    i32.mul
                    local.set 18
                    local.get 2
                    i32.load offset=12
                    i32.const 31
                    i32.shr_u
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.get 10
                  local.get 11
                  local.get 8
                  i32.const 0
                  i32.lt_s
                  local.tee 11
                  select
                  local.tee 10
                  i32.sub
                  local.get 10
                  local.get 18
                  select
                  local.get 37
                  i64.const 1
                  i64.shr_u
                  local.tee 38
                  i64.const 0
                  local.get 8
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 11
                  select
                  i64.const 0
                  local.get 7
                  i64.extend_i32_s
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 7
                  i32.const 0
                  i32.lt_s
                  select
                  i64.mul
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                  i32.mul
                  local.set 18
                  local.get 38
                  i64.const 0
                  local.get 2
                  i64.load32_s offset=12
                  local.tee 36
                  i64.sub
                  local.get 36
                  local.get 36
                  i64.const 0
                  i64.lt_s
                  select
                  i64.const 0
                  local.get 5
                  i64.extend_i32_s
                  local.tee 39
                  i64.sub
                  local.get 39
                  local.get 15
                  select
                  i64.mul
                  i64.add
                  local.get 37
                  i64.div_u
                  i32.wrap_i64
                  local.set 7
                  local.get 36
                  i64.const 63
                  i64.shr_u
                  i32.wrap_i64
                end
                local.set 5
                local.get 1
                local.get 9
                i32.store offset=68
                local.get 1
                local.get 18
                local.get 7
                i32.const 0
                local.get 19
                local.get 12
                local.get 5
                select
                local.tee 5
                i32.sub
                local.get 5
                local.get 0
                i32.const 0
                i32.lt_s
                select
                i32.mul
                i32.add
                i32.store offset=72
              end
              local.get 1
              local.get 1
              i32.load offset=64
              local.get 6
              i32.load offset=1436
              local.get 0
              call $fn_400
              i32.store offset=64
              br 1 (;@4;)
            end
            local.get 1
            local.get 2
            v128.load align=4
            v128.store offset=44 align=4
            local.get 1
            local.get 6
            i64.load offset=1440 align=4
            i64.store offset=68 align=4
            local.get 1
            local.get 6
            i32.load offset=1436
            i32.store offset=64
          end
          local.get 1
          block (result i32)  ;; label = @4
            local.get 1
            i32.load offset=56
            local.tee 0
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.load offset=52
              local.set 0
            end
            local.get 0
            local.get 0
            i32.const 31
            i32.shr_s
            local.tee 7
            i32.xor
            local.get 7
            i32.sub
            local.tee 0
            i32.const 65536
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.load offset=72
              br 1 (;@4;)
            end
            local.get 1
            local.get 1
            i32.load offset=64
            local.get 0
            call $fn_295
            i32.store offset=64
            local.get 1
            local.get 1
            i32.load offset=44
            local.get 0
            call $fn_295
            i32.store offset=44
            local.get 1
            local.get 1
            i32.load offset=52
            local.get 0
            call $fn_295
            i32.store offset=52
            local.get 1
            local.get 1
            i32.load offset=48
            local.get 0
            call $fn_295
            i32.store offset=48
            local.get 1
            local.get 1
            i32.load offset=56
            local.get 0
            call $fn_295
            i32.store offset=56
            local.get 1
            local.get 1
            i32.load offset=68
            local.get 0
            call $fn_295
            i32.store offset=68
            local.get 1
            i32.load offset=72
            local.get 0
            call $fn_295
          end
          i32.const 16
          i32.shr_s
          i32.store offset=72
          local.get 1
          local.get 1
          i32.load16_s offset=70
          i32.store offset=68
          local.get 3
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.load offset=1500
      local.set 2
      local.get 22
      if  ;; label = @2
        local.get 14
        local.get 6
        i32.load offset=16
        i32.store
        local.get 14
        block (result i32)  ;; label = @3
          local.get 2
          i32.const 65535
          i32.ne
          if  ;; label = @4
            local.get 6
            i32.load offset=1196
            i32.const 1
            i32.add
            br 1 (;@3;)
          end
          local.get 6
          i32.load offset=1216
        end
        i32.store offset=16
        local.get 14
        local.get 6
        i32.load16_s offset=1454
        i32.store offset=52
        local.get 14
        local.get 6
        i32.load16_s offset=1458
        local.tee 0
        i32.store offset=56
        local.get 14
        local.get 6
        i32.load offset=1460
        i32.const 65535
        i32.add
        i32.const 16
        i32.shr_s
        i32.store offset=60
        local.get 14
        local.get 6
        i32.load offset=1464
        i32.const 65535
        i32.add
        i32.const 16
        i32.shr_s
        local.tee 1
        i32.store offset=64
        local.get 6
        i32.load offset=1436
        local.set 2
        local.get 14
        local.get 0
        i32.store16 offset=72
        local.get 14
        local.get 1
        i32.store16 offset=70
        local.get 14
        local.get 2
        i32.store16 offset=68
        local.get 14
        local.get 1
        local.get 0
        i32.sub
        local.tee 0
        local.get 2
        i32.const 65535
        i32.and
        i32.const 12
        i32.mul
        i32.const 10
        i32.div_u
        local.tee 1
        local.get 1
        i32.extend16_s
        local.get 0
        i32.lt_s
        select
        i32.store16 offset=74
        local.get 14
        local.get 6
        i32.load16_u offset=1404
        i32.store16 offset=80
        local.get 14
        local.get 6
        i32.load16_u offset=1406
        i32.store16 offset=82
        block  ;; label = @3
          local.get 6
          i32.load offset=1388
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 0
          call $fn_2605
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 14
          local.get 27
          local.get 0
          local.get 17
          call $fn_1791
          i32.store offset=20
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 14
              i32.load offset=20
              i32.eqz
              if  ;; label = @6
                local.get 14
                local.get 6
                local.get 28
                call $fn_5655
                local.tee 0
                i32.store offset=20
                local.get 0
                i32.eqz
                br_if 1 (;@5;)
                i32.const 0
                local.set 2
                block  ;; label = @7
                  local.get 0
                  i32.load8_u
                  i32.const 65
                  i32.sub
                  i32.const 255
                  i32.and
                  i32.const 25
                  i32.gt_u
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      local.get 2
                      i32.add
                      local.tee 1
                      i32.load8_u offset=1
                      i32.const 65
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 25
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load8_u offset=2
                      i32.const 65
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 25
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load8_u offset=3
                      i32.const 65
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 25
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load8_u offset=4
                      i32.const 65
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 25
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load8_u offset=5
                      i32.const 65
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 25
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load8_u offset=6
                      i32.const 43
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      local.get 2
                      i32.const 7
                      i32.add
                      local.tee 2
                      i32.add
                      local.tee 1
                      i32.load8_u
                      i32.const 65
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 26
                      i32.lt_u
                      br_if 1 (;@8;)
                    end
                  end
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  call $fn_218
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 1
                  local.get 2
                  memory.copy
                end
                local.get 14
                i32.load offset=20
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 6
              local.get 6
              i32.load offset=1384
              call $fn_2605
              local.tee 2
              i32.eqz
              br_if 1 (;@4;)
              local.get 14
              i32.load offset=20
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 2
              i32.load8_u
              local.tee 7
              i32.eqz
              br_if 1 (;@4;)
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 7
                        i32.const 255
                        i32.and
                        local.tee 1
                        i32.const 32
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 0 (;@10;) 1 (;@9;)
                      end
                      local.get 1
                      local.get 3
                      i32.load8_u
                      i32.eq
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                    local.get 1
                    local.get 3
                    local.tee 0
                    i32.load8_u
                    local.tee 7
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 7
                          i32.const 255
                          i32.and
                          local.tee 3
                          i32.const 32
                          i32.sub
                          br_table 0 (;@11;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 7 (;@4;) 0 (;@11;) 1 (;@10;)
                        end
                        local.get 0
                        i32.load8_u offset=1
                        local.set 7
                        local.get 0
                        i32.const 1
                        i32.add
                        local.tee 3
                        local.set 0
                        local.get 1
                        local.get 7
                        i32.ne
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                    end
                    local.get 3
                    br_if 4 (;@4;)
                    local.get 27
                    local.get 2
                    local.get 17
                    call $fn_1791
                    local.tee 7
                    i32.eqz
                    br_if 4 (;@4;)
                    local.get 14
                    i32.load offset=20
                    local.tee 1
                    call $fn_218
                    local.get 1
                    i32.add
                    local.set 0
                    local.get 7
                    call $fn_218
                    local.get 7
                    i32.add
                    local.set 2
                    block  ;; label = @9
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          local.get 7
                          i32.le_u
                          if  ;; label = @12
                            local.get 0
                            i32.const 0
                            i32.store8
                            local.get 0
                            local.get 1
                            i32.le_u
                            br_if 3 (;@9;)
                            br 1 (;@11;)
                          end
                          local.get 0
                          local.get 1
                          i32.eq
                          br_if 2 (;@9;)
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.tee 2
                          i32.load8_u
                          local.get 0
                          i32.const 1
                          i32.sub
                          local.tee 0
                          i32.load8_u
                          i32.eq
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                      end
                      loop  ;; label = @10
                        local.get 0
                        i32.const 1
                        i32.sub
                        local.tee 0
                        i32.load8_u
                        local.tee 2
                        i32.const 32
                        i32.sub
                        local.tee 3
                        i32.const 13
                        i32.le_u
                        i32.const 0
                        i32.const 1
                        local.get 3
                        i32.shl
                        i32.const 10241
                        i32.and
                        select
                        i32.eqz
                        local.get 2
                        i32.const 95
                        i32.ne
                        i32.and
                        br_if 1 (;@9;)
                        local.get 0
                        i32.const 0
                        i32.store8
                        local.get 0
                        local.get 1
                        i32.gt_u
                        br_if 0 (;@10;)
                      end
                    end
                    br 5 (;@3;)
                  end
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                end
                local.get 2
                i32.load8_u offset=1
                local.set 7
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                local.get 7
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 6
            local.get 6
            i32.load offset=1540
            call $fn_2605
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 14
            local.get 27
            local.get 0
            local.get 17
            call $fn_1791
            i32.store offset=20
          end
          local.get 27
          i32.const 42553
          local.get 17
          call $fn_1791
          local.set 7
        end
        local.get 14
        local.get 7
        i32.store offset=24
        local.get 14
        local.get 14
        i32.load offset=8
        i32.const 2065
        i32.const 2073
        local.get 31
        select
        local.tee 0
        i32.const 4
        i32.or
        local.get 0
        local.get 6
        i32.load8_u offset=1396
        select
        i32.or
        i32.store offset=8
        local.get 6
        i32.load offset=1400
        i32.const 0
        i32.ne
        local.set 7
        block  ;; label = @3
          local.get 6
          local.get 6
          i32.load offset=1392
          call $fn_2605
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 64275
          call $fn_235
          if  ;; label = @4
            local.get 0
            i32.const 53726
            call $fn_235
            br_if 1 (;@3;)
          end
          local.get 7
          i32.const 2
          i32.or
          local.set 7
        end
        block  ;; label = @3
          local.get 7
          i32.const 2
          i32.and
          br_if 0 (;@3;)
          local.get 14
          i32.load offset=24
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 64275
          i32.const 4
          call $fn_273
          if  ;; label = @4
            local.get 0
            i32.const 53726
            i32.const 5
            call $fn_273
            br_if 1 (;@3;)
          end
          local.get 7
          i32.const 2
          i32.or
          local.set 7
        end
        local.get 14
        local.get 7
        i32.store offset=12
        local.get 6
        i32.load offset=1500
        local.set 2
      end
      block  ;; label = @2
        local.get 4
        local.get 2
        i32.const 65535
        i32.ne
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 14
          local.get 14
          i32.load offset=8
          i32.const 512
          i32.or
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 22
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 65535
        i32.eq
        br_if 0 (;@2;)
        local.get 14
        local.get 14
        i32.load offset=8
        i32.const 4096
        i32.or
        i32.store offset=8
        i32.const 1
        local.set 22
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 14
          i32.load offset=36
          local.tee 0
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 14
            i32.load offset=40
            local.set 1
            i32.const 0
            local.set 7
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 3
                  i32.load16_u offset=8
                  br_table 4 (;@3;) 1 (;@6;) 1 (;@6;) 0 (;@7;) 1 (;@6;)
                end
                local.get 3
                i32.load16_u offset=10
                i32.const 1
                i32.eq
                br_if 3 (;@3;)
              end
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 0
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.const 65535
          i32.ne
          local.get 22
          i32.and
          br_if 1 (;@2;)
          local.get 17
          local.get 14
          i32.store
          local.get 17
          i64.const 281489831782755
          i64.store offset=4 align=4
          local.get 17
          i32.const 919100
          i32.const 0
          local.get 17
          i32.const 0
          call $fn_2620
          local.tee 1
          i32.store offset=12
          block  ;; label = @4
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const 255
            i32.and
            local.tee 1
            i32.const 163
            i32.eq
            br_if 0 (;@4;)
            local.get 1
            i32.const 7
            i32.ne
            br_if 2 (;@2;)
          end
          local.get 17
          i32.const 0
          i32.store offset=12
          local.get 14
          i32.load offset=92
          br_if 0 (;@3;)
          local.get 0
          local.get 14
          i32.load offset=36
          i32.eq
          br_if 0 (;@3;)
          local.get 14
          local.get 14
          i32.load offset=40
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store offset=92
        end
        local.get 6
        i32.load offset=152
        i32.eqz
        br_if 0 (;@2;)
        local.get 17
        i32.const 7
        i32.store16 offset=8
        local.get 17
        local.get 14
        i32.store
        i32.const 1094995778
        local.set 1
        i32.const 0
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load offset=148
              br_table 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            i32.const 1094992453
            local.set 1
            i32.const 1
            local.set 7
            br 1 (;@3;)
          end
          i32.const 1094992451
          local.set 1
          i32.const 2
          local.set 7
        end
        local.get 17
        local.get 1
        i32.store offset=4
        local.get 17
        local.get 7
        i32.store16 offset=10
        local.get 17
        i32.const 919060
        i32.const 0
        local.get 17
        i32.const 0
        call $fn_2620
        i32.store offset=12
      end
      local.get 17
      i32.load offset=12
      local.set 7
    end
    local.get 17
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 10557
  ;; Public source: cff_get_interface | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1585
  (func $fn_10557 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      i32.const 919248
      local.get 1
      call $fn_2096
      local.tee 2
      br_if 0 (;@1;)
      i32.const 0
      local.set 2
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 29691
      call $fn_930
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 3)
      local.set 2
    end
    local.get 2)
  ;; Function 10558
  ;; Public source: cff_driver_init | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1583
  (func $fn_10558 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    v128.const i32x4 0x00000683 0x00000113 0x0000091d 0x00000000
    v128.store offset=52 align=4
    local.get 0
    v128.const i32x4 0x000001f4 0x00000190 0x000003e8 0x00000113
    v128.store offset=36 align=4
    local.get 0
    i32.const 1
    i32.store8 offset=32
    local.get 0
    i32.const 1
    i32.store offset=28
    local.get 0
    local.get 0
    i32.load offset=8
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    i32.const 8
    i32.add
    local.get 1
    i32.const 12
    i32.add
    i32.xor
    i32.xor
    local.tee 1
    i32.const 10
    i32.shr_u
    local.get 1
    i32.const 20
    i32.shr_u
    i32.xor
    local.tee 3
    local.get 1
    i32.xor
    local.tee 2
    i32.store offset=68
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          i32.const 0
          local.get 2
          i32.sub
          local.set 2
          br 1 (;@2;)
        end
        i32.const 123456789
        local.set 2
        local.get 1
        local.get 3
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store offset=68
    end
    i32.const 0)
  ;; Function 10559
  ;; Initial table slot: 1582
  (func $fn_10559 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=752
    i32.load offset=3080
    i32.load offset=12
    call_indirect (type 3))
  ;; Function 10560
  ;; Initial table slot: 1581
  (func $fn_10560 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=752
    i32.load offset=3080
    i32.load offset=8
    call_indirect (type 3))
  ;; Function 10561
  ;; Public source: cff_sid_to_glyph_name | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1572
  (func $fn_10561 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=752
      local.tee 0
      i32.load offset=1188
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 1
      i32.const 65535
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const 391
      i32.ge_u
      if  ;; label = @2
        local.get 1
        i32.const 391
        i32.sub
        local.tee 1
        local.get 0
        i32.load offset=1356
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=1360
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        return
      end
      local.get 0
      i32.load offset=3080
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=20
      call_indirect (type 1)
      local.set 2
    end
    local.get 2)
  ;; Function 10562
  ;; Initial table slot: 1579
  (func $fn_10562 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 1
    i32.load offset=752
    local.tee 2
    i32.load offset=1188
    i32.eqz
    if  ;; label = @1
      i32.const 163
      return
    end
    local.get 2
    i32.load offset=3080
    i32.load offset=4
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 7
      return
    end
    local.get 1
    i32.load offset=100
    local.get 0
    local.get 2
    i32.load offset=20
    i32.const 1572
    i32.const 0
    local.get 1
    local.get 3
    call_indirect (type 12))
  ;; Function 10563
  ;; Public source: cff_cmap_encoding_char_next | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1578
  (func $fn_10563 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 255
    local.get 1
    i32.load
    local.tee 2
    local.get 2
    i32.const 255
    i32.le_u
    select
    local.set 3
    loop  ;; label = @1
      local.get 2
      local.get 3
      i32.eq
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 0
      i32.load offset=16
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
    end
    local.get 1
    local.get 2
    i32.store
    local.get 4)
  ;; Function 10564
  ;; Public source: cff_cmap_encoding_char_index | third_party/externals/freetype/src/cff/cff.c | match: exact
  ;; Initial table slot: 1577
  (func $fn_10564 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.const 255
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=16
      local.get 1
      i32.const 1
      i32.shl
      i32.add
      i32.load16_u
    else
      i32.const 0
    end)
  ;; Function 10565
  ;; Initial table slot: 1576
  (func $fn_10565 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.store offset=16)
  ;; Function 10566
  ;; Initial table slot: 1575
  (func $fn_10566 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=752
    i32.const 668
    i32.add
    i32.store offset=16
    i32.const 0)
  ;; Function 10567
  ;; Initial table slot: 1507
  (func $fn_10567 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load
    i32.load8_u
    local.get 1
    i32.load
    i32.load8_u
    i32.sub)
  ;; Function 10568
  ;; Public source: Dual_Project | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1534
  (func $fn_10568 (type 5) (param i32 i32 i32) (result i32)
    (local i64)
    local.get 0
    i64.load16_s offset=246
    local.get 2
    i64.extend_i32_s
    i64.mul
    local.get 0
    i64.load16_s offset=244
    local.get 1
    i64.extend_i32_s
    i64.mul
    i64.add
    local.tee 3
    local.get 3
    i64.const 63
    i64.shr_s
    i64.add
    i64.const -8192
    i64.sub
    i64.const 14
    i64.shr_u
    i32.wrap_i64)
  ;; Function 10569
  ;; Public source: Project | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1533
  (func $fn_10569 (type 5) (param i32 i32 i32) (result i32)
    (local i64)
    local.get 0
    i64.load16_s offset=250
    local.get 2
    i64.extend_i32_s
    i64.mul
    local.get 0
    i64.load16_s offset=248
    local.get 1
    i64.extend_i32_s
    i64.mul
    i64.add
    local.tee 3
    local.get 3
    i64.const 63
    i64.shr_s
    i64.add
    i64.const -8192
    i64.sub
    i64.const 14
    i64.shr_u
    i32.wrap_i64)
  ;; Function 10570
  ;; Public source: Direct_Move | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1530
  (func $fn_10570 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i64)
    local.get 0
    i32.load offset=468
    local.tee 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=516
        if  ;; label = @3
          local.get 0
          i32.load16_u offset=250
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=8
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 5
        local.get 5
        i32.load
        local.get 4
        i64.extend_i32_s
        local.get 3
        i64.extend_i32_s
        i64.mul
        local.tee 6
        local.get 6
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
      end
      local.get 1
      i32.load offset=16
      local.get 2
      i32.add
      local.tee 4
      local.get 4
      i32.load8_u
      i32.const 8
      i32.or
      i32.store8
    end
    local.get 0
    i32.load offset=472
    local.tee 4
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=516
        i32.const 7
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load16_u offset=250
          br_if 1 (;@2;)
        end
        local.get 1
        i32.load offset=8
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 0
        local.get 0
        i32.load offset=4
        local.get 4
        i64.extend_i32_s
        local.get 3
        i64.extend_i32_s
        i64.mul
        local.tee 6
        local.get 6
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
      local.get 1
      i32.load offset=16
      local.get 2
      i32.add
      local.tee 0
      local.get 0
      i32.load8_u
      i32.const 16
      i32.or
      i32.store8
    end)
  ;; Function 10571
  ;; Public source: Direct_Move_Orig | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1529
  (func $fn_10571 (type 6) (param i32 i32 i32 i32)
    (local i64 i32 i32)
    local.get 0
    i32.load offset=468
    local.tee 5
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      local.tee 6
      local.get 6
      i32.load
      local.get 5
      i64.extend_i32_s
      local.get 3
      i64.extend_i32_s
      i64.mul
      local.tee 4
      local.get 4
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
    end
    local.get 0
    i32.load offset=472
    local.tee 0
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      local.tee 1
      local.get 1
      i32.load offset=4
      local.get 0
      i64.extend_i32_s
      local.get 3
      i64.extend_i32_s
      i64.mul
      local.tee 4
      local.get 4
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
    end)
  ;; Function 10572
  ;; Public source: Direct_Move_Y | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1528
  (func $fn_10572 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.load offset=516
    i32.const 7
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.load offset=8
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      local.tee 0
      local.get 0
      i32.load offset=4
      local.get 3
      i32.add
      i32.store offset=4
    end
    local.get 1
    i32.load offset=16
    local.get 2
    i32.add
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 16
    i32.or
    i32.store8)
  ;; Function 10573
  ;; Public source: Direct_Move_Orig_Y | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1527
  (func $fn_10573 (type 6) (param i32 i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.get 2
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
    local.get 0
    i32.load offset=4
    local.get 3
    i32.add
    i32.store offset=4)
  ;; Function 10574
  ;; Public source: Direct_Move_X | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1526
  (func $fn_10574 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.load offset=516
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load offset=8
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      local.tee 0
      local.get 0
      i32.load
      local.get 3
      i32.add
      i32.store
    end
    local.get 1
    i32.load offset=16
    local.get 2
    i32.add
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 8
    i32.or
    i32.store8)
  ;; Function 10575
  ;; Public source: Direct_Move_Orig_X | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1525
  (func $fn_10575 (type 6) (param i32 i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.get 2
    i32.const 3
    i32.shl
    i32.add
    local.tee 0
    local.get 0
    i32.load
    local.get 3
    i32.add
    i32.store)
  ;; Function 10576
  ;; Initial table slot: 1524
  (func $fn_10576 (type 1) (param i32) (result i32)
    local.get 0
    i32.load16_u offset=228)
  ;; Function 10577
  ;; Initial table slot: 1523
  (func $fn_10577 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=340
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    i32.load)
  ;; Function 10578
  ;; Public source: Write_CVT | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1522
  (func $fn_10578 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=308
      i32.const 3
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=348
      local.tee 5
      local.get 0
      i32.load offset=340
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const 4
      local.get 0
      i32.load offset=344
      local.get 0
      i32.load offset=336
      local.get 5
      local.get 4
      i32.const 12
      i32.add
      call $fn_276
      local.tee 5
      i32.store offset=348
      local.get 0
      local.get 4
      i32.load offset=12
      local.tee 3
      i32.store offset=16
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=336
      local.tee 3
      i32.store offset=344
      local.get 3
      i32.const 2
      i32.shl
      local.tee 3
      if  ;; label = @2
        local.get 5
        local.get 0
        i32.load offset=340
        local.get 3
        memory.copy
      end
      local.get 0
      local.get 0
      i32.load offset=348
      i32.store offset=340
    end
    local.get 0
    i32.load offset=16
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=340
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 2
      i32.store
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10579
  ;; Public source: Move_CVT | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1521
  (func $fn_10579 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=308
      i32.const 3
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=348
      local.tee 5
      local.get 0
      i32.load offset=340
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const 4
      local.get 0
      i32.load offset=344
      local.get 0
      i32.load offset=336
      local.get 5
      local.get 4
      i32.const 12
      i32.add
      call $fn_276
      local.tee 5
      i32.store offset=348
      local.get 0
      local.get 4
      i32.load offset=12
      local.tee 3
      i32.store offset=16
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=336
      local.tee 3
      i32.store offset=344
      local.get 3
      i32.const 2
      i32.shl
      local.tee 3
      if  ;; label = @2
        local.get 5
        local.get 0
        i32.load offset=340
        local.get 3
        memory.copy
      end
      local.get 0
      local.get 0
      i32.load offset=348
      i32.store offset=340
    end
    local.get 0
    i32.load offset=16
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=340
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      local.get 0
      i32.load
      local.get 2
      i32.add
      i32.store
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10580
  ;; Public source: Current_Ppem_Stretched | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1520
  (func $fn_10580 (type 1) (param i32) (result i32)
    (local i64 i64 i64 i32)
    local.get 0
    i64.load16_u offset=228
    local.set 1
    local.get 0
    i32.load offset=220
    local.tee 4
    i32.eqz
    if  ;; label = @1
      local.get 0
      block (result i32)  ;; label = @2
        local.get 0
        i64.load16_s offset=250
        local.tee 2
        i64.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=212
          br 1 (;@2;)
        end
        local.get 0
        i64.load16_s offset=248
        local.tee 3
        i64.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=216
          br 1 (;@2;)
        end
        local.get 0
        i64.load32_s offset=212
        local.get 3
        i64.mul
        local.tee 3
        local.get 3
        i64.const 63
        i64.shr_s
        i64.add
        i64.const -8192
        i64.sub
        i64.const 14
        i64.shr_u
        i32.wrap_i64
        local.get 0
        i64.load32_s offset=216
        local.get 2
        i64.mul
        local.tee 2
        local.get 2
        i64.const 63
        i64.shr_s
        i64.add
        i64.const -8192
        i64.sub
        i64.const 14
        i64.shr_u
        i32.wrap_i64
        call $fn_1792
      end
      local.tee 4
      i32.store offset=220
    end
    local.get 4
    i64.extend_i32_s
    local.get 1
    i64.mul
    local.tee 1
    local.get 1
    i64.const 63
    i64.shr_s
    i64.add
    i64.const 32768
    i64.add
    i64.const 16
    i64.shr_u
    i32.wrap_i64)
  ;; Function 10581
  ;; Public source: Read_CVT_Stretched | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1519
  (func $fn_10581 (type 3) (param i32 i32) (result i32)
    (local i64 i64 i64)
    local.get 0
    i32.load offset=340
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    i64.load32_s
    local.set 2
    local.get 0
    i32.load offset=220
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      block (result i32)  ;; label = @2
        local.get 0
        i64.load16_s offset=250
        local.tee 3
        i64.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=212
          br 1 (;@2;)
        end
        local.get 0
        i64.load16_s offset=248
        local.tee 4
        i64.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=216
          br 1 (;@2;)
        end
        local.get 0
        i64.load32_s offset=212
        local.get 4
        i64.mul
        local.tee 4
        local.get 4
        i64.const 63
        i64.shr_s
        i64.add
        i64.const -8192
        i64.sub
        i64.const 14
        i64.shr_u
        i32.wrap_i64
        local.get 0
        i64.load32_s offset=216
        local.get 3
        i64.mul
        local.tee 3
        local.get 3
        i64.const 63
        i64.shr_s
        i64.add
        i64.const -8192
        i64.sub
        i64.const 14
        i64.shr_u
        i32.wrap_i64
        call $fn_1792
      end
      local.tee 1
      i32.store offset=220
    end
    local.get 1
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
    i32.wrap_i64)
  ;; Function 10582
  ;; Public source: Write_CVT_Stretched | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1518
  (func $fn_10582 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=308
      i32.const 3
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=348
      local.tee 3
      local.get 0
      i32.load offset=340
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const 4
      local.get 0
      i32.load offset=344
      local.get 0
      i32.load offset=336
      local.get 3
      local.get 5
      i32.const 12
      i32.add
      call $fn_276
      local.tee 3
      i32.store offset=348
      local.get 0
      local.get 5
      i32.load offset=12
      local.tee 4
      i32.store offset=16
      local.get 4
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=336
      local.tee 4
      i32.store offset=344
      local.get 4
      i32.const 2
      i32.shl
      local.tee 4
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=340
        local.get 4
        memory.copy
      end
      local.get 0
      local.get 0
      i32.load offset=348
      i32.store offset=340
    end
    local.get 0
    i32.load offset=16
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=220
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        block (result i32)  ;; label = @3
          local.get 0
          i64.load16_s offset=250
          local.tee 6
          i64.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=212
            br 1 (;@3;)
          end
          local.get 0
          i64.load16_s offset=248
          local.tee 7
          i64.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=216
            br 1 (;@3;)
          end
          local.get 0
          i64.load32_s offset=212
          local.get 7
          i64.mul
          local.tee 7
          local.get 7
          i64.const 63
          i64.shr_s
          i64.add
          i64.const -8192
          i64.sub
          i64.const 14
          i64.shr_u
          i32.wrap_i64
          local.get 0
          i64.load32_s offset=216
          local.get 6
          i64.mul
          local.tee 6
          local.get 6
          i64.const 63
          i64.shr_s
          i64.add
          i64.const -8192
          i64.sub
          i64.const 14
          i64.shr_u
          i32.wrap_i64
          call $fn_1792
        end
        local.tee 3
        i32.store offset=220
      end
      local.get 2
      local.get 3
      call $fn_295
      local.set 2
      local.get 0
      i32.load offset=340
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.get 2
      i32.store
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10583
  ;; Public source: Move_CVT_Stretched | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1517
  (func $fn_10583 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=308
      i32.const 3
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=348
      local.tee 4
      local.get 0
      i32.load offset=340
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=8
      i32.const 4
      local.get 0
      i32.load offset=344
      local.get 0
      i32.load offset=336
      local.get 4
      local.get 5
      i32.const 12
      i32.add
      call $fn_276
      local.tee 4
      i32.store offset=348
      local.get 0
      local.get 5
      i32.load offset=12
      local.tee 3
      i32.store offset=16
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=336
      local.tee 3
      i32.store offset=344
      local.get 3
      i32.const 2
      i32.shl
      local.tee 3
      if  ;; label = @2
        local.get 4
        local.get 0
        i32.load offset=340
        local.get 3
        memory.copy
      end
      local.get 0
      local.get 0
      i32.load offset=348
      i32.store offset=340
    end
    local.get 0
    i32.load offset=16
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.const 2
      i32.shl
      local.tee 4
      local.get 0
      i32.load offset=340
      i32.add
      i32.load
      local.set 3
      local.get 0
      i32.load offset=220
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        block (result i32)  ;; label = @3
          local.get 0
          i64.load16_s offset=250
          local.tee 6
          i64.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=212
            br 1 (;@3;)
          end
          local.get 0
          i64.load16_s offset=248
          local.tee 7
          i64.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=216
            br 1 (;@3;)
          end
          local.get 0
          i64.load32_s offset=212
          local.get 7
          i64.mul
          local.tee 7
          local.get 7
          i64.const 63
          i64.shr_s
          i64.add
          i64.const -8192
          i64.sub
          i64.const 14
          i64.shr_u
          i32.wrap_i64
          local.get 0
          i64.load32_s offset=216
          local.get 6
          i64.mul
          local.tee 6
          local.get 6
          i64.const 63
          i64.shr_s
          i64.add
          i64.const -8192
          i64.sub
          i64.const 14
          i64.shr_u
          i32.wrap_i64
          call $fn_1792
        end
        local.tee 1
        i32.store offset=220
      end
      local.get 2
      local.get 1
      call $fn_295
      local.set 1
      local.get 0
      i32.load offset=340
      local.get 4
      i32.add
      local.get 1
      local.get 3
      i32.add
      i32.store
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 10584
  ;; Public source: tt_property_get | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1571
  (func $fn_10584 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 12
    local.set 3
    local.get 1
    i32.const 48983
    call $fn_235
    if (result i32)  ;; label = @1
      i32.const 12
    else
      local.get 2
      local.get 0
      i32.load offset=56
      i32.store
      i32.const 0
    end)
  ;; Function 10585
  ;; Public source: tt_property_set | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1570
  (func $fn_10585 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 1
    i32.const 48983
    call $fn_235
    if  ;; label = @1
      i32.const 12
      return
    end
    block (result i32)  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 2
        i32.const 0
        call $fn_630
        br 1 (;@1;)
      end
      local.get 2
      i32.load
    end
    local.set 1
    i32.const 7
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 35
          i32.sub
          br_table 1 (;@2;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;) 0 (;@3;) 2 (;@1;)
        end
        i32.const 40
        local.set 1
      end
      local.get 0
      local.get 1
      i32.store offset=56
      i32.const 0
      local.set 3
    end
    local.get 3)
  ;; Function 10586
  ;; Public source: tt_size_reset_height | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1568
  (func $fn_10586 (type 0) (param i32)
    (local i64 i64 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.load8_u offset=176
    i32.const 8
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      i64.load32_s offset=56
      local.tee 1
      local.get 3
      i64.load16_s offset=70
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
      i32.store offset=60
      local.get 0
      local.get 1
      local.get 3
      i64.load16_s offset=72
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
      i32.store offset=64
      local.get 0
      local.get 1
      local.get 3
      i64.load16_s offset=74
      i64.mul
      local.tee 1
      local.get 1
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
    end)
  ;; Function 10587
  ;; Initial table slot: 1536
  (func $fn_10587 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load offset=32
    call_indirect (type 0)
    i32.const 0)
  ;; Function 10588
  ;; Initial table slot: 1567
  (func $fn_10588 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=781
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=776
        local.tee 7
        i32.load offset=56
        local.tee 1
        i32.load offset=32
        local.tee 2
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 1
        i32.load16_u
        local.tee 1
        i32.eqz
        if  ;; label = @3
          br 1 (;@2;)
        end
        local.get 2
        local.get 1
        i32.const 12
        i32.mul
        i32.add
        local.set 8
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.load
          call $fn_5662
          local.set 3
          local.get 0
          local.get 7
          i32.load offset=56
          i32.const 4
          i32.add
          local.get 2
          i32.load16_u offset=4
          local.get 2
          i32.load16_u offset=6
          call $fn_2086
          local.set 1
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            i32.load16_u offset=8
            local.get 1
            i32.add
            i32.store16
            local.get 2
            i32.load
            local.tee 3
            i32.const 1751216995
            i32.eq
            if  ;; label = @5
              local.get 1
              local.set 5
              br 1 (;@4;)
            end
            local.get 3
            i32.const 1751934832
            i32.ne
            if  ;; label = @5
              local.get 3
              i32.const 1751413603
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              local.set 4
              br 1 (;@4;)
            end
            local.get 1
            local.set 6
          end
          local.get 2
          i32.const 12
          i32.add
          local.tee 2
          local.get 8
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 0
      i32.load16_s offset=502
      local.tee 1
      i32.store16 offset=82
      local.get 0
      local.get 4
      local.get 0
      i32.load16_u offset=72
      local.tee 4
      i32.add
      local.tee 2
      i32.store16 offset=72
      local.get 0
      local.get 5
      local.get 0
      i32.load16_u offset=70
      local.tee 5
      i32.add
      local.tee 3
      i32.store16 offset=70
      local.get 0
      local.get 0
      i32.load16_u offset=500
      local.get 1
      i32.const -2
      i32.div_s
      i32.add
      i32.store16 offset=80
      local.get 0
      local.get 4
      local.get 0
      i32.load16_u offset=74
      local.get 6
      i32.add
      local.get 5
      i32.sub
      i32.add
      local.get 3
      i32.add
      local.get 2
      i32.sub
      i32.store16 offset=74
      local.get 0
      i32.load offset=596
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=32
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 108
      i32.add
      i32.const 1536
      local.get 1
      call $fn_5697
    end)
  ;; Function 10589
  ;; Public source: tt_vadvance_adjust | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1566
  (func $fn_10589 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=773
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=776
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=44
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 1
        call $fn_5661
        local.set 4
        local.get 0
        i32.load offset=776
        local.tee 3
        local.get 4
        i32.store offset=48
      end
      local.get 3
      i32.load8_u offset=45
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.load offset=48
        return
      end
      local.get 3
      i32.load offset=52
      local.tee 3
      i32.load offset=36
      local.tee 4
      if (result i32)  ;; label = @2
        local.get 4
        local.get 1
        local.get 3
        i32.load offset=28
        local.tee 5
        i32.const 1
        i32.sub
        local.get 1
        local.get 5
        i32.lt_u
        select
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        i32.load
        local.set 1
        local.get 3
        i32.load offset=32
        local.get 5
        i32.add
        i32.load
      else
        i32.const 0
      end
      local.set 4
      local.get 0
      local.get 3
      local.get 4
      local.get 1
      call $fn_2086
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      local.get 0
      i32.add
      i32.store
    end
    i32.const 0)
  ;; Function 10590
  ;; Public source: tt_hadvance_adjust | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1565
  (func $fn_10590 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=773
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=776
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=32
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        call $fn_5661
        local.set 4
        local.get 0
        i32.load offset=776
        local.tee 3
        local.get 4
        i32.store offset=36
      end
      local.get 3
      i32.load8_u offset=33
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.load offset=36
        return
      end
      local.get 3
      i32.load offset=40
      local.tee 3
      i32.load offset=36
      local.tee 4
      if (result i32)  ;; label = @2
        local.get 4
        local.get 1
        local.get 3
        i32.load offset=28
        local.tee 5
        i32.const 1
        i32.sub
        local.get 1
        local.get 5
        i32.lt_u
        select
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        i32.load
        local.set 1
        local.get 3
        i32.load offset=32
        local.get 5
        i32.add
        i32.load
      else
        i32.const 0
      end
      local.set 4
      local.get 0
      local.get 3
      local.get 4
      local.get 1
      call $fn_2086
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      local.get 0
      i32.add
      i32.store
    end
    i32.const 0)
  ;; Function 10591
  ;; Initial table slot: 1535
  (func $fn_10591 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    i32.const -1
    i32.store offset=220
    i32.const 0)
  ;; Function 10592
  ;; Public source: tt_get_var_blend | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1563
  (func $fn_10592 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=776
        local.tee 0
        if  ;; label = @3
          local.get 1
          if  ;; label = @4
            local.get 1
            local.get 0
            i32.load
            i32.store
          end
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.load offset=4
            i32.store
          end
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 0
            i32.load offset=8
            i32.store
          end
          local.get 4
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=12
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        if  ;; label = @3
          local.get 1
          i32.const 0
          i32.store
        end
        local.get 2
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
        end
        i32.const 0
        local.set 2
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 2
      i32.store
    end
    i32.const 0)
  ;; Function 10593
  ;; Public source: tt_var_done_delta_set_index_map | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1562
  (func $fn_10593 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=100
    local.set 0
    local.get 1
    i32.load offset=8
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 2
      local.get 0
      i32.load offset=8
      call_indirect (type 2)
    end
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i32.load offset=4
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 2
      local.get 0
      i32.load offset=8
      call_indirect (type 2)
    end
    local.get 1
    i32.const 0
    i32.store offset=4)
  ;; Function 10594
  ;; Public source: tt_construct_ps_name | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1557
  (func $fn_10594 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=100
    local.set 1
    local.get 0
    i32.load offset=760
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
    i32.store offset=760)
  ;; Function 10595
  ;; Public source: TT_Get_Default_Named_Instance | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1556
  (func $fn_10595 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=776
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        call $fn_1549
        local.tee 2
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 0
      i32.load offset=792
      i32.store
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 10596
  ;; Public source: TT_Set_Named_Instance | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1555
  (func $fn_10596 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=100
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=776
      local.tee 5
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.const 0
        call $fn_1549
        local.tee 2
        i32.store offset=12
        local.get 2
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=776
        local.set 5
      end
      i32.const 6
      local.set 2
      local.get 1
      local.get 0
      i32.load16_u offset=14
      i32.gt_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 0
          local.get 5
          i32.load offset=12
          local.tee 5
          i32.load offset=16
          local.get 1
          i32.const 12
          i32.mul
          i32.add
          local.tee 1
          i32.const 8
          i32.sub
          i32.load16_u
          local.get 3
          i32.const 8
          i32.add
          local.get 0
          i32.load offset=580
          i32.load offset=172
          call_indirect (type 5)
          local.tee 2
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=24
          local.tee 2
          if  ;; label = @4
            local.get 4
            local.get 2
            local.get 4
            i32.load offset=8
            call_indirect (type 2)
          end
          local.get 0
          local.get 3
          i32.load offset=8
          i32.store offset=24
          local.get 0
          local.get 5
          i32.load
          local.get 1
          i32.const 12
          i32.sub
          i32.load
          call $fn_3507
          local.tee 2
          i32.const -3
          i32.gt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=24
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
        i32.store offset=24
        local.get 0
        local.get 4
        local.get 0
        i32.load offset=796
        local.get 3
        i32.const 12
        i32.add
        call $fn_1791
        i32.store offset=24
        local.get 3
        i32.load offset=12
        local.tee 2
        br_if 1 (;@1;)
        local.get 0
        i32.const 0
        i32.const 0
        call $fn_3507
        local.tee 2
        i32.const -2
        i32.lt_u
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 2
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 10597
  ;; Public source: TT_Get_Var_Design | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1554
  (func $fn_10597 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=776
      local.tee 4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        call $fn_1549
        local.tee 5
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=776
        local.set 4
      end
      local.get 4
      i32.load offset=4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.const 0
        i32.const 1
        call $fn_2609
        local.tee 5
        br_if 1 (;@1;)
      end
      local.get 4
      i32.load
      local.tee 3
      local.get 1
      i32.lt_u
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.sub
        i32.const 2
        i32.shl
        local.tee 1
        if  ;; label = @3
          local.get 2
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.const 0
          local.get 1
          memory.fill
        end
        local.get 4
        i32.load
        local.set 1
      end
      local.get 0
      i32.load8_u offset=773
      if  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 4
        i32.load offset=4
        local.set 4
        i32.const 0
        local.set 5
        i32.const 0
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.sub
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.const -4
          i32.and
          local.set 3
          i32.const 0
          local.set 0
          loop  ;; label = @4
            local.get 2
            local.get 0
            i32.const 2
            i32.shl
            local.tee 6
            i32.add
            local.get 4
            local.get 6
            i32.add
            v128.load align=4
            v128.store align=4
            local.get 0
            i32.const 4
            i32.add
            local.tee 0
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
          i32.const 0
          return
        end
        local.get 3
        local.set 0
        local.get 1
        i32.const 3
        i32.and
        local.tee 6
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            local.get 0
            i32.const 2
            i32.shl
            local.tee 7
            i32.add
            local.get 4
            local.get 7
            i32.add
            i32.load
            i32.store
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 5
        local.get 3
        local.get 1
        i32.sub
        i32.const -4
        i32.gt_u
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 3
          local.get 4
          i32.add
          i32.load
          i32.store
          local.get 2
          local.get 3
          i32.const 4
          i32.add
          local.tee 6
          i32.add
          local.get 4
          local.get 6
          i32.add
          i32.load
          i32.store
          local.get 2
          local.get 3
          i32.const 8
          i32.add
          local.tee 6
          i32.add
          local.get 4
          local.get 6
          i32.add
          i32.load
          i32.store
          local.get 2
          local.get 3
          i32.const 12
          i32.add
          local.tee 3
          i32.add
          local.get 3
          local.get 4
          i32.add
          i32.load
          i32.store
          local.get 0
          i32.const 4
          i32.add
          local.tee 0
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 4
      i32.load offset=12
      i32.load offset=12
      local.set 0
      block  ;; label = @2
        local.get 1
        i32.const 13
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.const 8
        i32.add
        local.set 7
        block  ;; label = @3
          local.get 2
          local.get 0
          local.get 1
          i32.const 24
          i32.mul
          i32.add
          i32.const 12
          i32.sub
          i32.ge_u
          br_if 0 (;@3;)
          local.get 7
          local.get 2
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          i32.const 0
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.const 80
        i32.add
        local.set 8
        local.get 0
        i32.const 56
        i32.add
        local.set 9
        local.get 0
        i32.const 32
        i32.add
        local.set 10
        local.get 0
        local.get 1
        local.get 1
        i32.const 3
        i32.and
        local.tee 3
        i32.const 4
        local.get 3
        select
        i32.sub
        local.tee 3
        i32.const 24
        i32.mul
        i32.add
        local.set 0
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 8
          local.get 4
          i32.const 24
          i32.mul
          local.tee 5
          i32.add
          local.get 5
          local.get 9
          i32.add
          local.get 5
          local.get 10
          i32.add
          local.get 5
          local.get 7
          i32.add
          v128.load32_zero
          v128.load32_lane 1
          v128.load32_lane 2
          v128.load32_lane 3
          v128.store align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 1
        local.get 3
        i32.sub
        i32.const 3
        i32.and
        local.tee 5
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.set 4
          br 1 (;@2;)
        end
        local.get 3
        local.set 4
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 0
          i32.load offset=8
          i32.store
          local.get 0
          i32.const 24
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 0
      local.set 5
      local.get 3
      local.get 1
      i32.sub
      i32.const -4
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      i32.const 12
      i32.add
      local.set 6
      local.get 2
      i32.const 8
      i32.add
      local.set 7
      local.get 2
      i32.const 4
      i32.add
      local.set 8
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.const 2
        i32.shl
        local.tee 3
        i32.add
        local.get 0
        i32.load offset=8
        i32.store
        local.get 3
        local.get 8
        i32.add
        local.get 0
        i32.load offset=32
        i32.store
        local.get 3
        local.get 7
        i32.add
        local.get 0
        i32.load offset=56
        i32.store
        local.get 3
        local.get 6
        i32.add
        local.get 0
        i32.load offset=80
        i32.store
        local.get 0
        i32.const 96
        i32.add
        local.set 0
        local.get 4
        i32.const 4
        i32.add
        local.tee 4
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5)
  ;; Function 10598
  ;; Public source: TT_Get_MM_Blend | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1551
  (func $fn_10598 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=776
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        call $fn_1549
        local.tee 5
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=776
        local.set 3
      end
      local.get 3
      i32.load offset=4
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.const 0
        i32.const 1
        call $fn_2609
        local.tee 5
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 3
      i32.load
      local.tee 4
      local.get 1
      local.get 4
      i32.lt_u
      select
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=773
        if  ;; label = @3
          local.get 4
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 4
            br 2 (;@2;)
          end
          local.get 3
          i32.load offset=8
          local.set 5
          i32.const 0
          local.set 3
          block  ;; label = @4
            local.get 4
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            local.get 2
            local.get 5
            i32.sub
            i32.const 16
            i32.lt_u
            br_if 0 (;@4;)
            local.get 4
            i32.const -4
            i32.and
            local.set 3
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 2
              local.get 0
              i32.const 2
              i32.shl
              local.tee 7
              i32.add
              local.get 5
              local.get 7
              i32.add
              v128.load align=4
              v128.store align=4
              local.get 0
              i32.const 4
              i32.add
              local.tee 0
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 3
            local.get 4
            i32.eq
            br_if 2 (;@2;)
          end
          local.get 3
          local.set 0
          local.get 4
          i32.const 3
          i32.and
          local.tee 7
          if  ;; label = @4
            loop  ;; label = @5
              local.get 2
              local.get 0
              i32.const 2
              i32.shl
              local.tee 8
              i32.add
              local.get 5
              local.get 8
              i32.add
              i32.load
              i32.store
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 6
              i32.const 1
              i32.add
              local.tee 6
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 4
          i32.sub
          i32.const -4
          i32.gt_u
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 2
            local.get 0
            i32.const 2
            i32.shl
            local.tee 3
            i32.add
            local.get 3
            local.get 5
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 3
            i32.const 4
            i32.add
            local.tee 6
            i32.add
            local.get 5
            local.get 6
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 3
            i32.const 8
            i32.add
            local.tee 6
            i32.add
            local.get 5
            local.get 6
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 3
            i32.const 12
            i32.add
            local.tee 3
            i32.add
            local.get 3
            local.get 5
            i32.add
            i32.load
            i32.store
            local.get 0
            i32.const 4
            i32.add
            local.tee 0
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 4
        i32.const 2
        i32.shl
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 0
        local.get 0
        memory.fill
      end
      i32.const 0
      local.set 5
      local.get 1
      local.get 4
      i32.le_u
      br_if 0 (;@1;)
      local.get 1
      local.get 4
      i32.sub
      i32.const 2
      i32.shl
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      i32.const 0
      local.get 0
      memory.fill
    end
    local.get 5)
  ;; Function 10599
  ;; Public source: TT_Set_MM_Blend | third_party/externals/freetype/src/truetype/truetype.c | match: exact
  ;; Initial table slot: 1550
  (func $fn_10599 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      i32.const 1
      call $fn_2609
      local.tee 3
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      i32.const -2
      local.set 3
    end
    local.get 3)

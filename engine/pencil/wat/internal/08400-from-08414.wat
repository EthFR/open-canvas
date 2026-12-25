  ;; Function 8414
  ;; Initial table slot: 4474
  (func $fn_8414 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 44032
        i32.sub
        local.tee 0
        i32.const 11171
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 65535
          i32.and
          local.tee 5
          i32.const 28
          i32.rem_u
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 4519
            i32.add
            local.set 0
            local.get 2
            local.get 1
            local.get 4
            i32.sub
            i32.store
            br 2 (;@2;)
          end
          local.get 0
          local.get 5
          i32.const 588
          i32.div_u
          local.tee 1
          i32.const 588
          i32.mul
          i32.sub
          i32.const 65535
          i32.and
          i32.const 28
          i32.div_u
          i32.const 4449
          i32.add
          local.set 0
          local.get 2
          local.get 1
          i32.const 4352
          i32.or
          i32.store
          br 1 (;@2;)
        end
        i32.const 0
        local.set 0
        local.get 1
        i32.const 195101
        i32.gt_u
        br_if 1 (;@1;)
        local.get 1
        i32.const 4
        i32.shr_u
        i32.const 31
        i32.and
        local.get 1
        i32.const 9
        i32.shr_u
        i32.const 703984
        i32.add
        i32.load8_u offset=18567
        i32.const 5
        i32.shl
        i32.or
        i32.const 703984
        i32.add
        i32.load8_u offset=18949
        i32.const 5
        i32.shl
        local.get 1
        i32.const 15
        i32.and
        i32.const 1
        i32.shl
        i32.or
        i32.const 738560
        i32.add
        i32.load16_u
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.const 935
        i32.le_u
        if  ;; label = @3
          local.get 2
          block (result i32)  ;; label = @4
            local.get 1
            i32.const 825
            i32.le_u
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.shl
              i32.const 752334
              i32.add
              i32.load16_u
              br 1 (;@4;)
            end
            local.get 1
            i32.const 1
            i32.shl
            i32.const 752348
            i32.add
            i32.load16_u
            i32.const 131072
            i32.or
          end
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        i32.const 936
        i32.sub
        local.tee 0
        i32.const 637
        i32.le_u
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.const 2
          i32.shl
          i32.const 746512
          i32.add
          i32.load
          local.tee 0
          i32.const 21
          i32.shr_u
          i32.store
          local.get 0
          i32.const 14
          i32.shr_u
          i32.const 127
          i32.and
          i32.const 768
          i32.or
          local.set 0
          br 1 (;@2;)
        end
        local.get 2
        local.get 1
        i32.const 3
        i32.shl
        i32.const 736480
        i32.add
        i64.load
        local.tee 6
        i64.const 42
        i64.shr_u
        i64.store32
        local.get 6
        i64.const 21
        i64.shr_u
        i32.wrap_i64
        i32.const 2097151
        i32.and
        local.set 0
      end
      local.get 3
      local.get 0
      i32.store
      i32.const 1
      local.set 0
    end
    local.get 0)
  ;; Function 8415
  ;; Initial table slot: 4473
  (func $fn_8415 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i64 i64 i64 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 44032
              i32.sub
              local.tee 0
              i32.const 11171
              i32.gt_u
              br_if 0 (;@5;)
              local.get 2
              i32.const 4520
              i32.sub
              i32.const 26
              i32.gt_u
              br_if 0 (;@5;)
              local.get 0
              i32.const 65535
              i32.and
              i32.const 28
              i32.rem_u
              br_if 1 (;@4;)
              local.get 1
              local.get 2
              i32.add
              i32.const 4519
              i32.sub
              local.set 1
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 1
              i32.const 4352
              i32.sub
              i32.const 18
              i32.gt_u
              br_if 0 (;@5;)
              local.get 2
              i32.const 4449
              i32.sub
              i32.const 20
              i32.gt_u
              br_if 0 (;@5;)
              local.get 1
              i32.const 588
              i32.mul
              local.get 2
              i32.const 28
              i32.mul
              i32.add
              i32.const 2639516
              i32.sub
              local.set 1
              br 4 (;@1;)
            end
            local.get 1
            i32.const 2047
            i32.gt_u
            br_if 0 (;@4;)
            local.get 2
            i32.const -128
            i32.and
            i32.const 768
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.const 14
            i32.shl
            i32.const 2080768
            i32.and
            local.get 1
            i32.const 21
            i32.shl
            i32.or
            local.set 0
            i32.const 637
            local.set 1
            i32.const 0
            local.set 2
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  local.get 2
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 4
                  i32.const 2
                  i32.shl
                  i32.const 746512
                  i32.add
                  i32.load
                  local.tee 8
                  i32.const -16384
                  i32.and
                  local.tee 9
                  local.get 0
                  i32.gt_u
                  if  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 9
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 2
                end
                local.get 1
                local.get 2
                i32.ge_s
                br_if 1 (;@5;)
                br 4 (;@2;)
              end
            end
            local.get 8
            i32.const 16383
            i32.and
            br 1 (;@3;)
          end
          local.get 2
          i64.extend_i32_u
          i64.const 21
          i64.shl
          local.get 1
          i64.extend_i32_u
          i64.const 42
          i64.shl
          i64.or
          local.set 5
          i32.const 407
          local.set 1
          i32.const 0
          local.set 2
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 2
                i32.add
                i32.const 1
                i32.shr_u
                local.tee 0
                i32.const 3
                i32.shl
                i32.const 749072
                i32.add
                i64.load
                local.tee 6
                i64.const 9223372036852678656
                i64.and
                local.tee 7
                local.get 5
                i64.gt_u
                if  ;; label = @7
                  local.get 0
                  i32.const 1
                  i32.sub
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 5
                local.get 7
                i64.eq
                br_if 1 (;@5;)
                local.get 0
                i32.const 1
                i32.add
                local.set 2
              end
              local.get 1
              local.get 2
              i32.ge_s
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 6
          i32.wrap_i64
          i32.const 2097151
          i32.and
        end
        local.tee 1
        br_if 1 (;@1;)
      end
      i32.const 0
      return
    end
    local.get 3
    local.get 1
    i32.store
    i32.const 1)
  ;; Function 8416
  ;; Public source: portable::rect_memset16(unsigned short*, unsigned short, int, unsigned long, int) | src/core/SkMemset_opts.cpp | match: exact
  ;; Initial table slot: 188
  (func $fn_8416 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 8
      i32.ge_s
      if  ;; label = @2
        local.get 2
        i32.const -2147483641
        i32.and
        i32.const 8
        i32.or
        i32.const 8
        i32.le_s
        if  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          local.tee 7
          i32.const 8
          i32.and
          local.set 10
          local.get 7
          i32.const 8
          i32.lt_u
          local.set 8
          loop  ;; label = @4
            local.get 2
            local.set 6
            local.get 0
            local.set 5
            local.get 10
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 1
              i32.store16 offset=14 align=1
              local.get 5
              local.get 1
              i32.store16 offset=12 align=1
              local.get 5
              local.get 1
              i32.store16 offset=10 align=1
              local.get 5
              local.get 1
              i32.store16 offset=8 align=1
              local.get 5
              local.get 1
              i32.store16 offset=6 align=1
              local.get 5
              local.get 1
              i32.store16 offset=4 align=1
              local.get 5
              local.get 1
              i32.store16 offset=2 align=1
              local.get 5
              local.get 1
              i32.store16 align=1
              local.get 7
              local.set 6
              local.get 5
              i32.const 16
              i32.add
              local.set 5
            end
            local.get 8
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                local.get 1
                i32.store16 offset=30 align=1
                local.get 5
                local.get 1
                i32.store16 offset=28 align=1
                local.get 5
                local.get 1
                i32.store16 offset=26 align=1
                local.get 5
                local.get 1
                i32.store16 offset=24 align=1
                local.get 5
                local.get 1
                i32.store16 offset=22 align=1
                local.get 5
                local.get 1
                i32.store16 offset=20 align=1
                local.get 5
                local.get 1
                i32.store16 offset=18 align=1
                local.get 5
                local.get 1
                i32.store16 offset=16 align=1
                local.get 5
                local.get 1
                i32.store16 offset=14 align=1
                local.get 5
                local.get 1
                i32.store16 offset=12 align=1
                local.get 5
                local.get 1
                i32.store16 offset=10 align=1
                local.get 5
                local.get 1
                i32.store16 offset=8 align=1
                local.get 5
                local.get 1
                i32.store16 offset=6 align=1
                local.get 5
                local.get 1
                i32.store16 offset=4 align=1
                local.get 5
                local.get 1
                i32.store16 offset=2 align=1
                local.get 5
                local.get 1
                i32.store16 align=1
                local.get 5
                i32.const 32
                i32.add
                local.set 5
                local.get 6
                i32.const 24
                i32.sub
                local.get 6
                i32.const 16
                i32.sub
                local.set 6
                i32.const -16
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 0
            local.get 3
            i32.add
            local.set 0
            local.get 4
            i32.const 1
            i32.gt_u
            local.get 4
            i32.const 1
            i32.sub
            local.set 4
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 2
        local.get 2
        i32.const 7
        i32.and
        i32.const 0
        i32.ne
        i32.sub
        i32.const 7
        i32.sub
        local.tee 5
        local.get 2
        i32.const 2147483640
        i32.and
        i32.sub
        i32.const 8
        i32.add
        local.tee 12
        local.get 5
        i32.const 7
        i32.and
        local.tee 13
        i32.sub
        local.tee 11
        i32.const 1
        i32.shl
        local.set 14
        local.get 2
        i32.const 8
        i32.sub
        local.tee 9
        i32.const 8
        i32.and
        local.set 15
        local.get 1
        i16x8.splat
        local.set 16
        local.get 9
        i32.const 8
        i32.lt_u
        local.set 10
        loop  ;; label = @3
          local.get 2
          local.set 7
          local.get 0
          local.set 5
          local.get 15
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 1
            i32.store16 offset=14 align=1
            local.get 5
            local.get 1
            i32.store16 offset=12 align=1
            local.get 5
            local.get 1
            i32.store16 offset=10 align=1
            local.get 5
            local.get 1
            i32.store16 offset=8 align=1
            local.get 5
            local.get 1
            i32.store16 offset=6 align=1
            local.get 5
            local.get 1
            i32.store16 offset=4 align=1
            local.get 5
            local.get 1
            i32.store16 offset=2 align=1
            local.get 5
            local.get 1
            i32.store16 align=1
            local.get 9
            local.set 7
            local.get 5
            i32.const 16
            i32.add
            local.set 5
          end
          local.get 9
          local.set 6
          local.get 10
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 5
              local.get 1
              i32.store16 offset=30 align=1
              local.get 5
              local.get 1
              i32.store16 offset=28 align=1
              local.get 5
              local.get 1
              i32.store16 offset=26 align=1
              local.get 5
              local.get 1
              i32.store16 offset=24 align=1
              local.get 5
              local.get 1
              i32.store16 offset=22 align=1
              local.get 5
              local.get 1
              i32.store16 offset=20 align=1
              local.get 5
              local.get 1
              i32.store16 offset=18 align=1
              local.get 5
              local.get 1
              i32.store16 offset=16 align=1
              local.get 5
              local.get 1
              i32.store16 offset=14 align=1
              local.get 5
              local.get 1
              i32.store16 offset=12 align=1
              local.get 5
              local.get 1
              i32.store16 offset=10 align=1
              local.get 5
              local.get 1
              i32.store16 offset=8 align=1
              local.get 5
              local.get 1
              i32.store16 offset=6 align=1
              local.get 5
              local.get 1
              i32.store16 offset=4 align=1
              local.get 5
              local.get 1
              i32.store16 offset=2 align=1
              local.get 5
              local.get 1
              i32.store16 align=1
              local.get 5
              i32.const 32
              i32.add
              local.set 5
              local.get 7
              i32.const 24
              i32.sub
              local.get 7
              i32.const 16
              i32.sub
              local.tee 6
              local.set 7
              i32.const -16
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 12
              i32.const 8
              i32.lt_u
              if  ;; label = @6
                local.get 5
                local.set 7
                br 1 (;@5;)
              end
              local.get 5
              local.get 14
              i32.add
              local.set 7
              local.get 6
              local.get 11
              i32.sub
              local.set 6
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 5
                local.get 8
                i32.const 1
                i32.shl
                i32.add
                local.get 16
                v128.store align=2
                local.get 8
                i32.const 8
                i32.add
                local.tee 8
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 13
              i32.eqz
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 7
              local.get 1
              i32.store16
              local.get 7
              i32.const 2
              i32.add
              local.set 7
              local.get 6
              i32.const 1
              i32.gt_u
              local.get 6
              i32.const 1
              i32.sub
              local.set 6
              br_if 0 (;@5;)
            end
          end
          local.get 0
          local.get 3
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.gt_u
          local.get 4
          i32.const 1
          i32.sub
          local.set 4
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 3
        i32.and
        local.tee 9
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 8
          br 1 (;@2;)
        end
        local.get 4
        local.set 8
        loop  ;; label = @3
          local.get 2
          local.set 5
          local.get 0
          local.set 6
          loop  ;; label = @4
            local.get 6
            local.get 1
            i32.store16
            local.get 6
            i32.const 2
            i32.add
            local.set 6
            local.get 5
            i32.const 1
            i32.gt_u
            local.get 5
            i32.const 1
            i32.sub
            local.set 5
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 3
          i32.add
          local.set 0
          local.get 8
          i32.const 1
          i32.sub
          local.set 8
          local.get 10
          i32.const 1
          i32.add
          local.tee 10
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 2
        local.set 5
        local.get 0
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.store16
          local.get 6
          i32.const 2
          i32.add
          local.set 6
          local.get 5
          i32.const 1
          i32.gt_u
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          br_if 0 (;@3;)
        end
        local.get 2
        local.set 5
        local.get 0
        local.get 3
        i32.add
        local.tee 4
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.store16
          local.get 6
          i32.const 2
          i32.add
          local.set 6
          local.get 5
          i32.const 1
          i32.gt_u
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          br_if 0 (;@3;)
        end
        local.get 2
        local.set 5
        local.get 3
        local.get 4
        i32.add
        local.tee 4
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.store16
          local.get 6
          i32.const 2
          i32.add
          local.set 6
          local.get 5
          i32.const 1
          i32.gt_u
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          br_if 0 (;@3;)
        end
        local.get 2
        local.set 5
        local.get 3
        local.get 4
        i32.add
        local.tee 4
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.store16
          local.get 6
          i32.const 2
          i32.add
          local.set 6
          local.get 5
          i32.const 1
          i32.gt_u
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 4
        i32.add
        local.set 0
        local.get 8
        i32.const 4
        i32.gt_s
        local.get 8
        i32.const 4
        i32.sub
        local.set 8
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8417
  ;; Public source: hb_ucd_script(hb_unicode_funcs_t*, unsigned int, void*) | third_party/externals/harfbuzz/src/hb-ucd.cc | match: exact
  ;; Initial table slot: 4472
  (func $fn_8417 (type 5) (param i32 i32 i32) (result i32)
    i32.const 2
    local.set 0
    local.get 1
    i32.const 917999
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 2
      i32.shr_u
      i32.const 30
      i32.and
      local.get 1
      i32.const 7
      i32.shr_u
      i32.const 15
      i32.and
      local.get 1
      i32.const 11
      i32.shr_u
      i32.const 703984
      i32.add
      i32.load8_u offset=11454
      i32.const 4
      i32.shl
      i32.or
      i32.const 703984
      i32.add
      i32.load8_u offset=11903
      i32.const 5
      i32.shl
      i32.or
      i32.const 730432
      i32.add
      i32.load16_u
      local.get 1
      i32.const 7
      i32.and
      i32.add
      i32.const 703984
      i32.add
      i32.load8_u offset=12639
    else
      i32.const 2
    end
    i32.const 2
    i32.shl
    i32.const 745808
    i32.add
    i32.load)
  ;; Function 8418
  ;; Public source: hb_ucd_mirroring(hb_unicode_funcs_t*, unsigned int, void*) | third_party/externals/harfbuzz/src/hb-ucd.cc | match: exact
  ;; Initial table slot: 4471
  (func $fn_8418 (type 5) (param i32 i32 i32) (result i32)
    i32.const 0
    local.set 0
    local.get 1
    i32.const 65379
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 2
      i32.shr_u
      i32.const 7
      i32.and
      local.get 1
      i32.const 5
      i32.shr_u
      i32.const 7
      i32.and
      local.get 1
      i32.const 9
      i32.shr_u
      i32.const 703984
      i32.add
      i32.load8_u offset=10874
      local.get 1
      i32.const 6
      i32.shr_u
      i32.const 4
      i32.and
      i32.shr_u
      i32.const 3
      i32.shl
      i32.const 120
      i32.and
      i32.or
      i32.const 703984
      i32.add
      i32.load8_u offset=11002
      i32.const 3
      i32.shl
      i32.or
      i32.const 703984
      i32.add
      i32.load8_u offset=11118
      local.get 1
      i32.const 3
      i32.and
      i32.add
      i32.const 1
      i32.shl
      i32.const 745408
      i32.add
      i32.load16_s
    else
      i32.const 0
    end
    local.get 1
    i32.add)
  ;; Function 8419
  ;; Public source: hb_ucd_general_category(hb_unicode_funcs_t*, unsigned int, void*) | third_party/externals/harfbuzz/src/hb-ucd.cc | match: exact
  ;; Initial table slot: 4470
  (func $fn_8419 (type 5) (param i32 i32 i32) (result i32)
    i32.const 2
    local.set 0
    local.get 1
    i32.const 1114109
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 1
      i32.and
      local.get 1
      i32.const 3
      i32.shr_u
      i32.const 62
      i32.and
      local.get 1
      i32.const 9
      i32.shr_u
      i32.const 703984
      i32.add
      i32.load8_u
      i32.const 6
      i32.shl
      i32.or
      i32.const 723840
      i32.add
      i32.load16_u
      local.get 1
      i32.const 1
      i32.shr_u
      i32.const 7
      i32.and
      i32.add
      i32.const 706160
      i32.add
      i32.load8_u
      i32.const 1
      i32.shl
      i32.or
      i32.const 711896
      i32.add
      i32.load8_u
    else
      i32.const 2
    end)
  ;; Function 8420
  ;; Public source: hb_ucd_combining_class(hb_unicode_funcs_t*, unsigned int, void*) | third_party/externals/harfbuzz/src/hb-ucd.cc | match: exact
  ;; Initial table slot: 4469
  (func $fn_8420 (type 5) (param i32 i32 i32) (result i32)
    i32.const 0
    local.set 0
    local.get 1
    i32.const 125258
    i32.le_u
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 3
      i32.and
      local.get 1
      i32.const 2
      i32.shr_u
      i32.const 7
      i32.and
      local.get 1
      i32.const 5
      i32.shr_u
      i32.const 15
      i32.and
      local.get 1
      i32.const 9
      i32.shr_u
      i32.const 703984
      i32.add
      i32.load8_u offset=8294
      i32.const 4
      i32.shl
      i32.or
      i32.const 703984
      i32.add
      i32.load8_u offset=8539
      i32.const 3
      i32.shl
      i32.or
      i32.const 703984
      i32.add
      i32.load8_u offset=9270
      i32.const 2
      i32.shl
      i32.or
      i32.const 703984
      i32.add
      i32.load8_u offset=10370
    else
      i32.const 0
    end)
  ;; Function 8421
  ;; Public source: std::__2::__function::__func<SkUnicode_icu::computeCodeUnitFlags(char*, int, bool, skia_private::TArray<SkUnicode::CodeUnitFlags, true>*)::'lambda0'(int, int), std::__2::allocator<SkUnicode_icu::computeCodeUnitFlags(char*, int, bool, skia_private::TArray<SkUnicode::CodeUnitFlags, true>*)::'lambda0'(int, int)>, void (int, int)>::operator()(int&&, int&&) | modules/skunicode/src/SkUnicode_icu.cpp | match: exact
  ;; Initial table slot: 4468
  (func $fn_8421 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=4
        i32.load
        local.tee 0
        i32.load offset=4
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    i32.load
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 0
    local.get 0
    i32.load
    i32.const 2
    i32.or
    i32.store)
  ;; Function 8422
  ;; Initial table slot: 4465
  (func $fn_8422 (type 2) (param i32 i32)
    local.get 1
    i32.const 1824748
    i32.store
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4)
  ;; Function 8423
  ;; Initial table slot: 4464
  (func $fn_8423 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1824748
    i32.store
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1)
  ;; Function 8424
  ;; Public source: std::__2::__function::__func<SkUnicode_icu::computeCodeUnitFlags(char*, int, bool, skia_private::TArray<SkUnicode::CodeUnitFlags, true>*)::'lambda'(int, int), std::__2::allocator<SkUnicode_icu::computeCodeUnitFlags(char*, int, bool, skia_private::TArray<SkUnicode::CodeUnitFlags, true>*)::'lambda'(int, int)>, void (int, int)>::operator()(int&&, int&&) | modules/skunicode/src/SkUnicode_icu.cpp | match: exact
  ;; Initial table slot: 4462
  (func $fn_8424 (type 4) (param i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 1
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=4
        i32.load
        local.tee 0
        i32.load offset=4
        i32.lt_s
        br_if 1 (;@1;)
      end
      unreachable
    end
    local.get 0
    i32.load
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.tee 0
    local.get 0
    i32.load
    i32.const 8
    i32.const 4
    local.get 2
    i32.load
    i32.const 100
    i32.eq
    select
    i32.or
    i32.store)
  ;; Function 8425
  ;; Initial table slot: 4459
  (func $fn_8425 (type 2) (param i32 i32)
    local.get 1
    i32.const 1824712
    i32.store
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4)
  ;; Function 8426
  ;; Initial table slot: 4458
  (func $fn_8426 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1824712
    i32.store
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1)
  ;; Function 8427
  ;; Initial table slot: 4456
  (func $fn_8427 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load
      local.set 5
      local.get 0
      i32.load offset=4
      i32.load
      local.tee 0
      i32.load offset=4
      local.tee 1
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.lt_u
      if  ;; label = @2
        local.get 1
        local.get 5
        i32.store
        local.get 0
        local.get 1
        i32.const 4
        i32.add
        i32.store offset=4
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        local.get 0
        i32.load
        local.tee 1
        i32.sub
        local.tee 2
        i32.const 2
        i32.shr_s
        local.tee 7
        i32.const 1
        i32.add
        local.tee 4
        i32.const 1073741824
        i32.lt_u
        if  ;; label = @3
          local.get 2
          i32.const 1073741823
          local.get 3
          local.get 1
          i32.sub
          local.tee 3
          i32.const 1
          i32.shr_s
          local.tee 6
          local.get 4
          local.get 4
          local.get 6
          i32.lt_u
          select
          local.get 3
          i32.const 2147483644
          i32.ge_u
          select
          local.tee 4
          if (result i32)  ;; label = @4
            local.get 4
            i32.const 1073741824
            i32.ge_u
            br_if 2 (;@2;)
            local.get 4
            i32.const 2
            i32.shl
            call $allocate_or_abort_207
          else
            i32.const 0
          end
          local.tee 6
          i32.add
          local.tee 3
          local.get 5
          i32.store
          local.get 3
          local.get 7
          i32.const 2
          i32.shl
          i32.sub
          local.set 5
          local.get 2
          if  ;; label = @4
            local.get 5
            local.get 1
            local.get 2
            memory.copy
          end
          local.get 0
          local.get 6
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.store offset=8
          local.get 0
          local.get 3
          i32.const 4
          i32.add
          local.tee 2
          i32.store offset=4
          local.get 0
          local.get 5
          i32.store
          local.get 1
          if  ;; label = @4
            local.get 1
            call $free
          end
          local.get 0
          local.get 2
          i32.store offset=4
          br 2 (;@1;)
        end
        call $fn_225
        unreachable
      end
      call $fn_237
      unreachable
    end)
  ;; Function 8428
  ;; Initial table slot: 4453
  (func $fn_8428 (type 2) (param i32 i32)
    local.get 1
    i32.const 1824676
    i32.store
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4)
  ;; Function 8429
  ;; Initial table slot: 4452
  (func $fn_8429 (type 1) (param i32) (result i32)
    (local i32)
    i32.const 8
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1824676
    i32.store
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1)
  ;; Function 8430
  ;; Initial table slot: 4449
  (func $fn_8430 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    i32.const 0
    local.get 1
    local.get 2
    i64.extend_i32_s
    local.get 3
    i32.const 12
    i32.add
    i32.const 1858360
    i32.load
    i32.load offset=112
    call_indirect (type 68)
    local.set 1
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      block  ;; label = @2
        i32.const 1858364
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1858364
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1858360
        call $fn_335
        i32.store
        i32.const 1858364
        i32.const 257
        i32.store16 align=1
      end
      local.get 1
      local.get 3
      i32.const 12
      i32.add
      i32.const 1858360
      i32.load
      i32.load offset=92
      call_indirect (type 4)
      local.get 3
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=8
      i32.const 1
      local.set 4
    end
    local.get 1
    if  ;; label = @1
      block  ;; label = @2
        i32.const 1858364
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1858364
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1858360
        call $fn_335
        i32.store
        i32.const 1858364
        i32.const 257
        i32.store16 align=1
      end
      local.get 1
      i32.const 1858360
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      drop
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 8431
  ;; Initial table slot: 4448
  (func $fn_8431 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    i32.const 0
    local.get 1
    local.get 2
    i64.extend_i32_s
    local.get 3
    i32.const 12
    i32.add
    i32.const 1858360
    i32.load
    i32.load offset=116
    call_indirect (type 68)
    local.set 1
    block  ;; label = @1
      local.get 3
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      block  ;; label = @2
        i32.const 1858364
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1858364
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1858360
        call $fn_335
        i32.store
        i32.const 1858364
        i32.const 257
        i32.store16 align=1
      end
      local.get 1
      local.get 3
      i32.const 12
      i32.add
      i32.const 1858360
      i32.load
      i32.load offset=92
      call_indirect (type 4)
      local.get 3
      i32.load offset=12
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=8
      i32.const 1
      local.set 4
    end
    local.get 1
    if  ;; label = @1
      block  ;; label = @2
        i32.const 1858364
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1858364
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1858360
        call $fn_335
        i32.store
        i32.const 1858364
        i32.const 257
        i32.store16 align=1
      end
      local.get 1
      i32.const 1858360
      i32.load
      i32.load offset=108
      call_indirect (type 1)
      drop
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 8432
  ;; Initial table slot: 4447
  (func $fn_8432 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    i32.const -1
    i32.eq)
  ;; Function 8433
  ;; Initial table slot: 4446
  (func $fn_8433 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1858360
    i32.load
    i32.load offset=72
    call_indirect (type 1))
  ;; Function 8434
  ;; Initial table slot: 4445
  (func $fn_8434 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.set 1
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    local.get 1
    i32.const 1858360
    i32.load
    i32.load offset=76
    call_indirect (type 1)
    local.tee 0
    i32.store offset=8
    local.get 0)
  ;; Function 8435
  ;; Initial table slot: 4444
  (func $fn_8435 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.set 1
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    local.get 1
    i32.const 1858360
    i32.load
    i32.load offset=60
    call_indirect (type 1)
    local.tee 0
    i32.store offset=8
    local.get 0)
  ;; Function 8436
  ;; Public source: portable::memset32(unsigned int*, unsigned int, int) | src/core/SkMemset_opts.cpp | match: exact
  ;; Initial table slot: 186
  (func $fn_8436 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 2
      i32.const 4
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.sub
      local.tee 4
      i32.const 12
      i32.and
      i32.const 12
      i32.ne
      if  ;; label = @2
        local.get 4
        i32.const 2
        i32.shr_u
        i32.const 1
        i32.add
        i32.const 3
        i32.and
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=12 align=1
          local.get 0
          local.get 1
          i32.store offset=8 align=1
          local.get 0
          local.get 1
          i32.store offset=4 align=1
          local.get 0
          local.get 1
          i32.store align=1
          local.get 2
          i32.const 4
          i32.sub
          local.set 2
          local.get 0
          i32.const 16
          i32.add
          local.set 0
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 11
      i32.le_u
      br_if 0 (;@1;)
      local.get 2
      local.set 3
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.store offset=60 align=1
        local.get 0
        local.get 1
        i32.store offset=56 align=1
        local.get 0
        local.get 1
        i32.store offset=52 align=1
        local.get 0
        local.get 1
        i32.store offset=48 align=1
        local.get 0
        local.get 1
        i32.store offset=44 align=1
        local.get 0
        local.get 1
        i32.store offset=40 align=1
        local.get 0
        local.get 1
        i32.store offset=36 align=1
        local.get 0
        local.get 1
        i32.store offset=32 align=1
        local.get 0
        local.get 1
        i32.store offset=28 align=1
        local.get 0
        local.get 1
        i32.store offset=24 align=1
        local.get 0
        local.get 1
        i32.store offset=20 align=1
        local.get 0
        local.get 1
        i32.store offset=16 align=1
        local.get 0
        local.get 1
        i32.store offset=12 align=1
        local.get 0
        local.get 1
        i32.store offset=8 align=1
        local.get 0
        local.get 1
        i32.store offset=4 align=1
        local.get 0
        local.get 1
        i32.store align=1
        local.get 0
        i32.const -64
        i32.sub
        local.set 0
        local.get 3
        i32.const 20
        i32.sub
        local.get 3
        i32.const 16
        i32.sub
        local.tee 2
        local.set 3
        i32.const -8
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 2
          local.set 5
          local.get 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 2
        i32.const 3
        i32.and
        local.set 5
        local.get 0
        local.get 2
        i32.const 2147483644
        i32.and
        local.tee 6
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 1
        i32x4.splat
        local.set 7
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 7
          v128.store align=4
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 6
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 1
      i32.store
      local.get 5
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.store offset=4
      local.get 5
      i32.const 3
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.store offset=8
    end)
  ;; Function 8437
  ;; Initial table slot: 4443
  (func $fn_8437 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.set 1
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    local.get 1
    i32.const 1858360
    i32.load
    i32.load offset=64
    call_indirect (type 1)
    local.tee 0
    i32.store offset=8
    local.get 0)
  ;; Function 8438
  ;; Initial table slot: 4442
  (func $fn_8438 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 1824632
    i32.store
    local.get 1
    if  ;; label = @1
      block  ;; label = @2
        i32.const 1858364
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1858364
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1858360
        call $fn_335
        i32.store
        i32.const 1858364
        i32.const 257
        i32.store16 align=1
      end
      local.get 1
      i32.const 1858360
      i32.load
      i32.load offset=56
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 8439
  ;; Initial table slot: 4441
  (func $fn_8439 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.const 1824632
    i32.store
    local.get 1
    if  ;; label = @1
      block  ;; label = @2
        i32.const 1858364
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1858364
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1858360
        call $fn_335
        i32.store
        i32.const 1858364
        i32.const 257
        i32.store16 align=1
      end
      local.get 1
      i32.const 1858360
      i32.load
      i32.load offset=56
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 8440
  ;; Initial table slot: 4440
  (func $fn_8440 (type 6) (param i32 i32 i32 i32)
    local.get 2
    if  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 0
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=40
      call_indirect (type 6)
    end)
  ;; Function 8441
  ;; Initial table slot: 4439
  (func $fn_8441 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 1
    i32.store offset=28
    local.get 4
    i32.const 0
    i32.store offset=4
    local.get 4
    local.get 2
    i32.const 1
    i32.add
    call $fn_408
    local.set 5
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.shl
      i32.const 4
      i32.add
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 0
      local.get 7
      memory.fill
    end
    local.get 6
    local.get 3
    i32.store8 offset=20
    local.get 6
    local.get 4
    i32.store offset=16
    local.get 6
    local.get 0
    i32.store offset=12
    local.get 6
    local.get 6
    i32.const 28
    i32.add
    i32.store offset=24
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    local.get 1
    i32.store offset=12
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.set 12
          local.get 1
          local.set 3
          loop  ;; label = @4
            i32.const 65533
            local.get 9
            i32.const 12
            i32.add
            local.get 12
            call $fn_4138
            local.tee 5
            local.get 5
            i32.const 0
            i32.lt_s
            select
            local.set 7
            local.get 3
            local.get 1
            i32.sub
            local.tee 8
            i32.const 1
            i32.shr_s
            local.set 3
            local.get 9
            i32.load offset=12
            local.get 6
            i32.load offset=12
            local.set 5
            block  ;; label = @5
              local.get 6
              i32.load8_u offset=20
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              local.get 7
              local.get 5
              i32.load
              i32.load offset=32
              call_indirect (type 3)
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 3
              local.get 6
              i32.load offset=16
              local.tee 7
              i32.load offset=4
              i32.ge_s
              br_if 3 (;@2;)
              local.get 7
              i32.load
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.tee 7
              local.get 7
              i32.load
              i32.const 64
              i32.or
              i32.store
              i32.const 32
              local.set 7
              local.get 6
              i32.load offset=24
              i32.load
              local.get 8
              i32.add
              i32.const 32
              i32.store16
            end
            local.get 5
            local.get 7
            local.get 5
            i32.load
            i32.load offset=28
            call_indirect (type 3)
            local.set 8
            local.get 5
            local.get 7
            local.get 5
            i32.load
            i32.load offset=24
            call_indirect (type 3)
            local.set 11
            local.get 5
            local.get 7
            local.get 5
            i32.load
            i32.load offset=20
            call_indirect (type 3)
            local.set 13
            local.get 5
            local.get 7
            local.get 5
            i32.load
            i32.load offset=40
            call_indirect (type 3)
            local.set 5
            local.get 1
            i32.sub
            i32.const 1
            i32.shr_s
            local.tee 7
            local.get 3
            i32.gt_s
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              i32.const 16
              i32.const 0
              local.get 8
              select
              local.get 11
              i32.or
              local.tee 8
              i32.const 32
              i32.or
              local.get 8
              local.get 13
              select
              local.tee 8
              i32.const 4096
              i32.or
              local.get 8
              local.get 5
              select
              local.set 5
              local.get 6
              i32.load offset=16
              local.tee 8
              i32.load offset=4
              local.tee 10
              local.get 3
              local.get 3
              local.get 10
              i32.lt_s
              select
              local.set 10
              loop  ;; label = @6
                local.get 3
                local.get 10
                i32.eq
                br_if 4 (;@2;)
                local.get 8
                i32.load
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.tee 11
                local.get 11
                i32.load
                local.get 5
                i32.or
                i32.store
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 9
            i32.load offset=12
            local.tee 3
            local.get 12
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 9
        i32.const 16
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 6
    i32.load offset=28
    local.set 3
    local.get 0
    i32.const 1
    local.get 0
    i32.load
    i32.load offset=80
    call_indirect (type 3)
    local.tee 1
    local.get 3
    local.get 2
    local.get 1
    i32.load
    i32.load offset=32
    call_indirect (type 5)
    drop
    local.get 1
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 1)
    local.set 3
    block  ;; label = @1
      loop  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        drop
        local.get 3
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 3
        local.get 4
        i32.load offset=4
        i32.ge_s
        br_if 1 (;@1;)
        local.get 4
        i32.load
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 3
        local.get 3
        i32.load
        i32.const 2
        i32.or
        i32.store
        local.get 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        local.set 3
        local.get 1
        local.get 1
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
      local.get 6
      i32.load offset=28
      local.set 1
      local.get 0
      i32.const 2
      local.get 0
      i32.load
      i32.load offset=80
      call_indirect (type 3)
      local.tee 0
      local.get 1
      local.get 2
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 5)
      drop
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 1)
      local.set 3
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        local.set 2
        local.get 4
        i32.load offset=4
        local.set 1
        block  ;; label = @3
          local.get 2
          i32.const 100
          i32.eq
          if  ;; label = @4
            local.get 3
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 1
            local.get 3
            i32.lt_s
            br_if 3 (;@1;)
            local.get 4
            i32.load
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            i32.const 8
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 1
          local.get 3
          i32.le_s
          br_if 2 (;@1;)
          local.get 4
          i32.load
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.tee 1
          local.get 1
          i32.load
          i32.const 4
          i32.or
          i32.store
        end
        local.get 0
        local.get 0
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        local.set 3
        local.get 0
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 0)
      local.get 6
      i32.const 32
      i32.add
      global.set 0
      i32.const 1
      return
    end
    unreachable)
  ;; Function 8442
  ;; Public source: portable::memset16(unsigned short*, unsigned short, int) | src/core/SkMemset_opts.cpp | match: exact
  ;; Initial table slot: 185
  (func $fn_8442 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 2
      i32.const 8
      i32.lt_s
      if  ;; label = @2
        local.get 2
        local.set 3
        br 1 (;@1;)
      end
      local.get 2
      i32.const 8
      i32.sub
      local.tee 3
      i32.const 8
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.store16 offset=14 align=1
        local.get 0
        local.get 1
        i32.store16 offset=12 align=1
        local.get 0
        local.get 1
        i32.store16 offset=10 align=1
        local.get 0
        local.get 1
        i32.store16 offset=8 align=1
        local.get 0
        local.get 1
        i32.store16 offset=6 align=1
        local.get 0
        local.get 1
        i32.store16 offset=4 align=1
        local.get 0
        local.get 1
        i32.store16 offset=2 align=1
        local.get 0
        local.get 1
        i32.store16 align=1
        local.get 3
        local.set 2
        local.get 0
        i32.const 16
        i32.add
        local.set 0
      end
      local.get 3
      i32.const 7
      i32.le_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.store16 offset=30 align=1
        local.get 0
        local.get 1
        i32.store16 offset=28 align=1
        local.get 0
        local.get 1
        i32.store16 offset=26 align=1
        local.get 0
        local.get 1
        i32.store16 offset=24 align=1
        local.get 0
        local.get 1
        i32.store16 offset=22 align=1
        local.get 0
        local.get 1
        i32.store16 offset=20 align=1
        local.get 0
        local.get 1
        i32.store16 offset=18 align=1
        local.get 0
        local.get 1
        i32.store16 offset=16 align=1
        local.get 0
        local.get 1
        i32.store16 offset=14 align=1
        local.get 0
        local.get 1
        i32.store16 offset=12 align=1
        local.get 0
        local.get 1
        i32.store16 offset=10 align=1
        local.get 0
        local.get 1
        i32.store16 offset=8 align=1
        local.get 0
        local.get 1
        i32.store16 offset=6 align=1
        local.get 0
        local.get 1
        i32.store16 offset=4 align=1
        local.get 0
        local.get 1
        i32.store16 offset=2 align=1
        local.get 0
        local.get 1
        i32.store16 align=1
        local.get 0
        i32.const 32
        i32.add
        local.set 0
        local.get 2
        i32.const 24
        i32.sub
        local.get 2
        i32.const 16
        i32.sub
        local.tee 3
        local.set 2
        i32.const -16
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 3
          local.set 5
          local.get 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 3
        i32.const 7
        i32.and
        local.set 5
        local.get 0
        local.get 3
        i32.const 2147483640
        i32.and
        local.tee 6
        i32.const 1
        i32.shl
        i32.add
        local.set 4
        local.get 1
        i16x8.splat
        local.set 7
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 7
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 6
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 1
      i32.store16
      local.get 5
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.store16 offset=2
      local.get 5
      i32.const 3
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.store16 offset=4
      local.get 5
      i32.const 6
      i32.and
      local.tee 0
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.store16 offset=6
      local.get 5
      i32.const 5
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.store16 offset=8
      local.get 0
      i32.const 4
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.store16 offset=10
      local.get 5
      i32.const 7
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 1
      i32.store16 offset=12
    end)
  ;; Function 8443
  ;; Initial table slot: 4438
  (func $fn_8443 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 4
    i32.store offset=28
    local.get 4
    i32.const 0
    i32.store offset=4
    local.get 4
    local.get 2
    i32.const 1
    i32.add
    call $fn_408
    local.set 4
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.shl
      i32.const 4
      i32.add
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      local.get 6
      memory.fill
    end
    local.get 5
    i32.const 1824712
    i32.store
    local.get 5
    local.get 5
    i32.store offset=16
    local.get 5
    local.get 5
    i32.const 28
    i32.add
    i32.store offset=4
    local.get 1
    local.get 2
    i32.const 2
    local.get 5
    call $fn_3172
    block  ;; label = @1
      local.get 5
      local.get 5
      i32.load offset=16
      local.tee 4
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 6
      local.get 4
      local.get 4
      i32.load
      local.get 6
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 5
    i32.const 1824748
    i32.store
    local.get 5
    local.get 5
    i32.store offset=16
    local.get 5
    local.get 5
    i32.const 28
    i32.add
    i32.store offset=4
    local.get 1
    local.get 2
    i32.const 1
    local.get 5
    call $fn_3172
    block  ;; label = @1
      local.get 5
      local.get 5
      i32.load offset=16
      local.tee 4
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 6
      local.get 4
      local.get 4
      i32.load
      local.get 6
      i32.add
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      i32.const 1858888
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858888
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 4
        i32.const 2
        i32.shl
        i32.const 1858376
        i32.add
        local.get 4
        call $fn_3171
        i32.store
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        i32.const 128
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 1858888
      i32.const 257
      i32.store16 align=1
    end
    local.get 5
    local.get 1
    i32.store
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.add
      local.set 6
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 1
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.get 1
            i32.sub
            local.set 3
            local.get 5
            local.get 6
            call $fn_573
            local.set 2
            local.get 5
            i32.load
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.const 65533
                local.get 2
                local.get 2
                i32.const 0
                i32.lt_s
                select
                local.tee 4
                local.get 0
                i32.load
                i32.load offset=32
                call_indirect (type 3)
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.const 128
                  i32.lt_u
                  br_if 1 (;@6;)
                  local.get 4
                  call $fn_3171
                  br 2 (;@5;)
                end
                local.get 3
                i32.const 0
                i32.lt_s
                br_if 4 (;@2;)
                local.get 3
                local.get 5
                i32.load offset=28
                local.tee 2
                i32.load offset=4
                i32.ge_s
                br_if 4 (;@2;)
                local.get 2
                i32.load
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.tee 2
                local.get 2
                i32.load
                i32.const 64
                i32.or
                i32.store
                i32.const 32
                local.set 2
                local.get 1
                local.get 3
                i32.add
                i32.const 32
                i32.store8
              end
              local.get 2
              i32.const 2
              i32.shl
              i32.const 1858376
              i32.add
              i32.load
            end
            local.set 4
            local.get 1
            i32.sub
            local.tee 7
            local.get 3
            i32.gt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=28
              local.tee 8
              i32.load offset=4
              local.set 9
              local.get 3
              local.set 2
              loop  ;; label = @6
                local.get 3
                i32.const 0
                i32.lt_s
                br_if 4 (;@2;)
                local.get 2
                local.get 9
                i32.ge_s
                br_if 4 (;@2;)
                local.get 8
                i32.load
                local.get 2
                i32.const 2
                i32.shl
                i32.add
                local.tee 10
                local.get 10
                i32.load
                local.get 4
                i32.or
                i32.store
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            i32.load
            local.tee 2
            local.get 6
            i32.lt_u
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 1
        local.set 4
        loop  ;; label = @3
          local.get 5
          local.get 6
          call $fn_573
          local.set 0
          local.get 5
          i32.load
          local.get 1
          i32.sub
          local.set 3
          block (result i32)  ;; label = @4
            i32.const 65533
            local.get 0
            local.get 0
            i32.const 0
            i32.lt_s
            select
            local.tee 0
            i32.const 128
            i32.lt_u
            if  ;; label = @5
              local.get 0
              i32.const 2
              i32.shl
              i32.const 1858376
              i32.add
              i32.load
              br 1 (;@4;)
            end
            local.get 0
            call $fn_3171
          end
          local.set 7
          local.get 3
          local.get 4
          local.get 1
          i32.sub
          local.tee 0
          i32.gt_s
          if  ;; label = @4
            local.get 5
            i32.load offset=28
            local.tee 4
            i32.load offset=4
            local.set 8
            local.get 0
            local.set 2
            loop  ;; label = @5
              local.get 0
              i32.const 0
              i32.lt_s
              br_if 3 (;@2;)
              local.get 2
              local.get 8
              i32.ge_s
              br_if 3 (;@2;)
              local.get 4
              i32.load
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              local.tee 9
              local.get 9
              i32.load
              local.get 7
              i32.or
              i32.store
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 6
          local.get 5
          i32.load
          local.tee 4
          i32.gt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 8444
  ;; Initial table slot: 4437
  (func $fn_8444 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    local.get 4
    i32.store offset=28
    local.get 0
    i32.const 1824676
    i32.store
    local.get 0
    local.get 0
    i32.store offset=16
    local.get 0
    local.get 0
    i32.const 28
    i32.add
    i32.store offset=4
    local.get 1
    local.get 2
    i32.const 3
    local.get 0
    call $fn_3172
    block  ;; label = @1
      local.get 0
      local.get 0
      i32.load offset=16
      local.tee 1
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 2
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.const 32
    i32.add
    global.set 0
    i32.const 1)
  ;; Function 8445
  ;; Initial table slot: 4436
  (func $fn_8445 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 0
    global.set 0
    local.get 0
    i32.const 52
    i32.add
    local.tee 9
    local.get 1
    local.get 2
    call $fn_2401
    local.get 0
    i64.const 0
    i64.store offset=40 align=4
    local.get 0
    i32.const 0
    i32.store offset=48
    block  ;; label = @1
      local.get 0
      i32.load offset=52
      local.get 9
      local.get 0
      i32.load8_s offset=63
      local.tee 9
      i32.const 0
      i32.lt_s
      local.tee 5
      select
      local.get 0
      i32.load offset=56
      local.get 9
      local.get 5
      select
      local.get 3
      local.get 0
      i32.const 40
      i32.add
      call $fn_4879
      local.tee 16
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.store offset=24
      local.get 0
      local.get 1
      i32.store offset=20
      local.get 0
      i32.const 0
      i32.store offset=36
      local.get 0
      i64.const 0
      i64.store offset=28 align=4
      local.get 0
      local.get 0
      i64.load offset=20 align=4
      i64.store
      local.get 0
      local.get 0
      i32.const 28
      i32.add
      i32.store offset=16
      i32.const 0
      local.set 1
      global.get 0
      i32.const 16
      i32.sub
      local.tee 9
      global.set 0
      local.get 9
      local.get 0
      i32.load
      local.tee 2
      i32.store offset=12
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 12
              if  ;; label = @6
                local.get 2
                local.get 12
                i32.add
                local.set 15
                local.get 2
                local.set 3
                loop  ;; label = @7
                  local.get 9
                  i32.const 12
                  i32.add
                  local.get 15
                  call $fn_573
                  local.get 1
                  local.get 9
                  i32.load offset=12
                  local.tee 8
                  i32.add
                  local.get 3
                  i32.sub
                  local.get 1
                  local.get 3
                  local.get 2
                  i32.sub
                  local.tee 6
                  local.get 8
                  local.get 2
                  i32.sub
                  local.tee 3
                  i32.lt_u
                  select
                  local.get 3
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 9
                  i32.const 8
                  i32.add
                  call $fn_1071
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=16
                    local.tee 5
                    i32.load offset=4
                    local.tee 1
                    local.get 5
                    i32.load offset=8
                    local.tee 10
                    i32.lt_u
                    if  ;; label = @9
                      local.get 1
                      local.get 6
                      i32.store
                      local.get 1
                      i32.const 4
                      i32.add
                      local.set 1
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 5
                    i32.load
                    local.tee 8
                    i32.sub
                    local.tee 1
                    i32.const 2
                    i32.shr_s
                    local.tee 11
                    i32.const 1
                    i32.add
                    local.tee 7
                    i32.const 1073741824
                    i32.ge_u
                    br_if 4 (;@4;)
                    local.get 1
                    i32.const 1073741823
                    local.get 10
                    local.get 8
                    i32.sub
                    local.tee 10
                    i32.const 1
                    i32.shr_s
                    local.tee 14
                    local.get 7
                    local.get 7
                    local.get 14
                    i32.lt_u
                    select
                    local.get 10
                    i32.const 2147483644
                    i32.ge_u
                    select
                    local.tee 7
                    if (result i32)  ;; label = @9
                      local.get 7
                      i32.const 1073741824
                      i32.ge_u
                      br_if 6 (;@3;)
                      local.get 7
                      i32.const 2
                      i32.shl
                      call $allocate_or_abort_207
                    else
                      i32.const 0
                    end
                    local.tee 14
                    i32.add
                    local.tee 10
                    local.get 6
                    i32.store
                    local.get 10
                    local.get 11
                    i32.const 2
                    i32.shl
                    i32.sub
                    local.set 11
                    local.get 1
                    if  ;; label = @9
                      local.get 11
                      local.get 8
                      local.get 1
                      memory.copy
                    end
                    local.get 5
                    local.get 14
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.store offset=8
                    local.get 5
                    local.get 10
                    i32.const 4
                    i32.add
                    local.tee 1
                    i32.store offset=4
                    local.get 5
                    local.get 11
                    i32.store
                    local.get 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    call $free
                  end
                  local.get 5
                  local.get 1
                  i32.store offset=4
                  i32.const 2
                  i32.ge_u
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=16
                      local.tee 5
                      i32.load offset=4
                      local.tee 1
                      local.get 5
                      i32.load offset=8
                      local.tee 10
                      i32.lt_u
                      if  ;; label = @10
                        local.get 1
                        local.get 6
                        i32.store
                        local.get 1
                        i32.const 4
                        i32.add
                        local.set 1
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 5
                      i32.load
                      local.tee 8
                      i32.sub
                      local.tee 1
                      i32.const 2
                      i32.shr_s
                      local.tee 11
                      i32.const 1
                      i32.add
                      local.tee 7
                      i32.const 1073741824
                      i32.ge_u
                      br_if 5 (;@4;)
                      local.get 1
                      i32.const 1073741823
                      local.get 10
                      local.get 8
                      i32.sub
                      local.tee 10
                      i32.const 1
                      i32.shr_s
                      local.tee 13
                      local.get 7
                      local.get 7
                      local.get 13
                      i32.lt_u
                      select
                      local.get 10
                      i32.const 2147483644
                      i32.ge_u
                      select
                      local.tee 7
                      if (result i32)  ;; label = @10
                        local.get 7
                        i32.const 1073741824
                        i32.ge_u
                        br_if 7 (;@3;)
                        local.get 7
                        i32.const 2
                        i32.shl
                        call $allocate_or_abort_207
                      else
                        i32.const 0
                      end
                      local.tee 13
                      i32.add
                      local.tee 10
                      local.get 6
                      i32.store
                      local.get 10
                      local.get 11
                      i32.const 2
                      i32.shl
                      i32.sub
                      local.set 6
                      local.get 1
                      if  ;; label = @10
                        local.get 6
                        local.get 8
                        local.get 1
                        memory.copy
                      end
                      local.get 5
                      local.get 13
                      local.get 7
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.store offset=8
                      local.get 5
                      local.get 10
                      i32.const 4
                      i32.add
                      local.tee 1
                      i32.store offset=4
                      local.get 5
                      local.get 6
                      i32.store
                      local.get 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 8
                      call $free
                    end
                    local.get 5
                    local.get 1
                    i32.store offset=4
                  end
                  local.get 3
                  local.set 1
                  local.get 9
                  i32.load offset=12
                  local.tee 3
                  local.get 15
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              block  ;; label = @6
                local.get 0
                i32.load offset=16
                local.tee 2
                i32.load offset=4
                local.tee 1
                local.get 2
                i32.load offset=8
                local.tee 6
                i32.lt_u
                if  ;; label = @7
                  local.get 1
                  local.get 12
                  i32.store
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 1
                local.get 2
                i32.load
                local.tee 3
                i32.sub
                local.tee 1
                i32.const 2
                i32.shr_s
                local.tee 8
                i32.const 1
                i32.add
                local.tee 5
                i32.const 1073741824
                i32.ge_u
                br_if 2 (;@4;)
                local.get 1
                i32.const 1073741823
                local.get 6
                local.get 3
                i32.sub
                local.tee 6
                i32.const 1
                i32.shr_s
                local.tee 7
                local.get 5
                local.get 5
                local.get 7
                i32.lt_u
                select
                local.get 6
                i32.const 2147483644
                i32.ge_u
                select
                local.tee 5
                if (result i32)  ;; label = @7
                  local.get 5
                  i32.const 1073741824
                  i32.ge_u
                  br_if 4 (;@3;)
                  local.get 5
                  i32.const 2
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 7
                i32.add
                local.tee 6
                local.get 12
                i32.store
                local.get 6
                local.get 8
                i32.const 2
                i32.shl
                i32.sub
                local.set 8
                local.get 1
                if  ;; label = @7
                  local.get 8
                  local.get 3
                  local.get 1
                  memory.copy
                end
                local.get 2
                local.get 7
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                i32.store offset=8
                local.get 2
                local.get 6
                i32.const 4
                i32.add
                local.tee 1
                i32.store offset=4
                local.get 2
                local.get 8
                i32.store
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                call $free
              end
              local.get 2
              local.get 1
              i32.store offset=4
            end
            local.get 9
            i32.const 16
            i32.add
            global.set 0
            br 2 (;@2;)
          end
          call $fn_225
          unreachable
        end
        call $fn_237
        unreachable
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=40
        local.tee 1
        local.get 0
        i32.load offset=44
        local.tee 8
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=4
        local.set 2
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=28
              local.get 1
              i32.load
              i32.const 2
              i32.shl
              i32.add
              local.set 5
              block  ;; label = @6
                local.get 4
                i32.load offset=8
                local.tee 6
                local.get 2
                i32.gt_u
                if  ;; label = @7
                  local.get 2
                  local.get 5
                  i32.load
                  i32.store
                  local.get 2
                  i32.const 4
                  i32.add
                  local.set 2
                  br 1 (;@6;)
                end
                local.get 2
                local.get 4
                i32.load
                local.tee 3
                i32.sub
                local.tee 2
                i32.const 2
                i32.shr_s
                local.tee 12
                i32.const 1
                i32.add
                local.tee 9
                i32.const 1073741824
                i32.ge_u
                br_if 1 (;@5;)
                local.get 2
                i32.const 1073741823
                local.get 6
                local.get 3
                i32.sub
                local.tee 6
                i32.const 1
                i32.shr_s
                local.tee 7
                local.get 9
                local.get 7
                local.get 9
                i32.gt_u
                select
                local.get 6
                i32.const 2147483644
                i32.ge_u
                select
                local.tee 9
                if (result i32)  ;; label = @7
                  local.get 9
                  i32.const 1073741824
                  i32.ge_u
                  br_if 4 (;@3;)
                  local.get 9
                  i32.const 2
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 7
                i32.add
                local.tee 6
                local.get 5
                i32.load
                i32.store
                local.get 6
                local.get 12
                i32.const 2
                i32.shl
                i32.sub
                local.set 5
                local.get 2
                if  ;; label = @7
                  local.get 5
                  local.get 3
                  local.get 2
                  memory.copy
                end
                local.get 4
                local.get 7
                local.get 9
                i32.const 2
                i32.shl
                i32.add
                i32.store offset=8
                local.get 4
                local.get 6
                i32.const 4
                i32.add
                local.tee 2
                i32.store offset=4
                local.get 4
                local.get 5
                i32.store
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                call $free
              end
              local.get 4
              local.get 2
              i32.store offset=4
              local.get 1
              i32.const 4
              i32.add
              local.tee 1
              local.get 8
              i32.ne
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          call $fn_225
          unreachable
        end
        call $fn_237
        unreachable
      end
      local.get 0
      i32.load offset=28
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.store offset=32
      local.get 0
      i32.load offset=36
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=40
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=44
      local.get 0
      i32.load offset=48
      drop
      local.get 1
      call $free
    end
    local.get 0
    i32.load8_s offset=63
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=60
      drop
      local.get 0
      i32.load offset=52
      call $free
    end
    local.get 0
    i32.const -64
    i32.sub
    global.set 0
    local.get 16)
  ;; Function 8446
  ;; Public source: SkUnicode_icu::getWords(char const*, int, char const*, std::__2::vector<unsigned long, std::__2::allocator<unsigned long>>*) | modules/skunicode/src/SkUnicode_icu.cpp | match: exact
  ;; Initial table slot: 4435
  (func $fn_8446 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 4
    i32.add
    local.tee 5
    local.get 1
    local.get 2
    call $fn_2401
    local.get 0
    i32.load offset=4
    local.get 5
    local.get 0
    i32.load8_s offset=15
    local.tee 1
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.get 0
    i32.load offset=8
    local.get 1
    local.get 2
    select
    local.get 3
    local.get 4
    call $fn_4879
    local.get 0
    i32.load8_s offset=15
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      drop
      local.get 0
      i32.load offset=4
      call $free
    end
    local.get 0
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 8447
  ;; Initial table slot: 4434
  (func $fn_8447 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=8
      local.set 5
      global.get 0
      i32.const 32
      i32.sub
      local.tee 6
      global.set 0
      local.get 6
      i32.const 20
      i32.add
      local.tee 0
      local.get 1
      local.tee 8
      local.get 2
      call $fn_2401
      local.get 6
      i32.const 0
      i32.store offset=16
      local.get 5
      local.get 6
      i32.load offset=24
      local.get 6
      i32.load8_s offset=31
      local.tee 1
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i32.const 0
      local.get 6
      i32.const 16
      i32.add
      local.tee 1
      local.get 5
      i32.load
      i32.load offset=32
      call_indirect (type 8)
      local.set 10
      local.get 5
      local.get 5
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.set 15
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 0
            local.get 6
            i32.load offset=16
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            drop
            local.get 5
            local.get 10
            local.get 6
            i32.load offset=20
            local.get 0
            local.get 6
            i32.load8_s offset=31
            local.tee 0
            i32.const 0
            i32.lt_s
            local.tee 7
            select
            local.get 6
            i32.load offset=24
            local.get 0
            local.get 7
            select
            local.get 3
            i32.const 0
            i32.ne
            i32.const 0
            local.get 1
            local.get 5
            i32.load
            i32.load offset=36
            call_indirect (type 13)
            i32.const 0
            local.get 6
            i32.load offset=16
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            drop
            local.get 6
            local.get 8
            i32.store offset=12
            block  ;; label = @5
              local.get 5
              local.get 10
              local.get 5
              i32.load
              i32.load offset=24
              call_indirect (type 3)
              local.tee 16
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              local.get 10
              local.get 5
              i32.load
              i32.load offset=20
              call_indirect (type 3)
              i32.const 2
              i32.eq
              if  ;; label = @6
                local.get 2
                local.get 8
                i32.add
                local.set 17
                i32.const 0
                local.set 0
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 5
                  local.get 10
                  local.get 9
                  local.get 5
                  i32.load
                  i32.load offset=28
                  call_indirect (type 5)
                  local.set 3
                  block  ;; label = @8
                    local.get 9
                    if  ;; label = @9
                      local.get 3
                      local.get 0
                      i32.const 255
                      i32.and
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 6
                      i32.load offset=12
                      local.get 8
                      i32.sub
                      local.set 2
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=4
                        local.tee 7
                        local.get 4
                        i32.load offset=8
                        local.tee 11
                        i32.lt_u
                        if  ;; label = @11
                          local.get 7
                          local.get 0
                          i32.store8 offset=8
                          local.get 7
                          local.get 2
                          i32.store offset=4
                          local.get 7
                          local.get 1
                          i32.store
                          local.get 7
                          i32.const 12
                          i32.add
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 7
                        local.get 4
                        i32.load
                        local.tee 7
                        i32.sub
                        local.tee 13
                        i32.const 12
                        i32.div_s
                        i32.const 1
                        i32.add
                        local.tee 12
                        i32.const 357913942
                        i32.ge_u
                        br_if 7 (;@3;)
                        i32.const 357913941
                        local.get 11
                        local.get 7
                        i32.sub
                        i32.const 12
                        i32.div_s
                        local.tee 11
                        i32.const 1
                        i32.shl
                        local.tee 14
                        local.get 12
                        local.get 12
                        local.get 14
                        i32.lt_u
                        select
                        local.get 11
                        i32.const 178956970
                        i32.ge_u
                        select
                        local.tee 11
                        if (result i32)  ;; label = @11
                          local.get 11
                          i32.const 357913942
                          i32.ge_u
                          br_if 9 (;@2;)
                          local.get 11
                          i32.const 12
                          i32.mul
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 14
                        local.get 13
                        i32.add
                        local.tee 12
                        local.get 0
                        i32.store8 offset=8
                        local.get 12
                        local.get 2
                        i32.store offset=4
                        local.get 12
                        local.get 1
                        i32.store
                        local.get 12
                        local.get 13
                        i32.const -12
                        i32.div_s
                        i32.const 12
                        i32.mul
                        i32.add
                        local.set 1
                        local.get 13
                        if  ;; label = @11
                          local.get 1
                          local.get 7
                          local.get 13
                          memory.copy
                        end
                        local.get 4
                        local.get 14
                        local.get 11
                        i32.const 12
                        i32.mul
                        i32.add
                        i32.store offset=8
                        local.get 4
                        local.get 12
                        i32.const 12
                        i32.add
                        local.tee 0
                        i32.store offset=4
                        local.get 4
                        local.get 1
                        i32.store
                        local.get 7
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 7
                        call $free
                      end
                      local.get 4
                      local.get 0
                      i32.store offset=4
                      local.get 2
                      local.set 1
                    end
                    local.get 3
                    local.set 0
                  end
                  i32.const 65533
                  local.get 6
                  i32.const 12
                  i32.add
                  local.get 17
                  call $fn_573
                  local.tee 2
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  select
                  i32.const 0
                  call $fn_1071
                  local.get 9
                  i32.add
                  local.tee 9
                  local.get 16
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                local.get 6
                i32.load offset=12
                local.get 8
                i32.sub
                local.tee 7
                local.get 1
                i32.eq
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 4
                  i32.load offset=4
                  local.tee 2
                  local.get 4
                  i32.load offset=8
                  local.tee 5
                  i32.lt_u
                  if  ;; label = @8
                    local.get 2
                    local.get 0
                    i32.store8 offset=8
                    local.get 2
                    local.get 7
                    i32.store offset=4
                    local.get 2
                    local.get 1
                    i32.store
                    local.get 2
                    i32.const 12
                    i32.add
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 4
                  i32.load
                  local.tee 2
                  i32.sub
                  local.tee 3
                  i32.const 12
                  i32.div_s
                  i32.const 1
                  i32.add
                  local.tee 8
                  i32.const 357913942
                  i32.ge_u
                  br_if 4 (;@3;)
                  local.get 3
                  i32.const 357913941
                  local.get 5
                  local.get 2
                  i32.sub
                  i32.const 12
                  i32.div_s
                  local.tee 5
                  i32.const 1
                  i32.shl
                  local.tee 9
                  local.get 8
                  local.get 8
                  local.get 9
                  i32.lt_u
                  select
                  local.get 5
                  i32.const 178956970
                  i32.ge_u
                  select
                  local.tee 5
                  if (result i32)  ;; label = @8
                    local.get 5
                    i32.const 357913942
                    i32.ge_u
                    br_if 6 (;@2;)
                    local.get 5
                    i32.const 12
                    i32.mul
                    call $allocate_or_abort_207
                  else
                    i32.const 0
                  end
                  local.tee 9
                  i32.add
                  local.tee 8
                  local.get 0
                  i32.store8 offset=8
                  local.get 8
                  local.get 7
                  i32.store offset=4
                  local.get 8
                  local.get 1
                  i32.store
                  local.get 8
                  local.get 3
                  i32.const -12
                  i32.div_s
                  i32.const 12
                  i32.mul
                  i32.add
                  local.set 1
                  local.get 3
                  if  ;; label = @8
                    local.get 1
                    local.get 2
                    local.get 3
                    memory.copy
                  end
                  local.get 4
                  local.get 9
                  local.get 5
                  i32.const 12
                  i32.mul
                  i32.add
                  i32.store offset=8
                  local.get 4
                  local.get 8
                  i32.const 12
                  i32.add
                  local.tee 0
                  i32.store offset=4
                  local.get 4
                  local.get 1
                  i32.store
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  call $free
                end
                local.get 4
                local.get 0
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 5
              local.get 10
              i32.const 0
              local.get 5
              i32.load
              i32.load offset=28
              call_indirect (type 5)
              local.set 7
              local.get 4
              i32.load offset=4
              local.tee 0
              local.get 4
              i32.load offset=8
              local.tee 5
              i32.lt_u
              if  ;; label = @6
                local.get 0
                local.get 7
                i32.store8 offset=8
                local.get 0
                local.get 2
                i32.store offset=4
                local.get 0
                i32.const 0
                i32.store
                local.get 4
                local.get 0
                i32.const 12
                i32.add
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 0
              local.get 4
              i32.load
              local.tee 0
              i32.sub
              local.tee 1
              i32.const 12
              i32.div_s
              i32.const 1
              i32.add
              local.tee 3
              i32.const 357913942
              i32.ge_u
              br_if 2 (;@3;)
              i32.const 0
              local.set 8
              i32.const 357913941
              local.get 5
              local.get 0
              i32.sub
              i32.const 12
              i32.div_s
              local.tee 5
              i32.const 1
              i32.shl
              local.tee 9
              local.get 3
              local.get 3
              local.get 9
              i32.lt_u
              select
              local.get 5
              i32.const 178956970
              i32.ge_u
              select
              local.tee 5
              if  ;; label = @6
                local.get 5
                i32.const 357913942
                i32.ge_u
                br_if 4 (;@2;)
                local.get 5
                i32.const 12
                i32.mul
                call $allocate_or_abort_207
                local.set 8
              end
              local.get 1
              local.get 8
              i32.add
              local.tee 3
              local.get 7
              i32.store8 offset=8
              local.get 3
              local.get 2
              i32.store offset=4
              local.get 3
              i32.const 0
              i32.store
              local.get 3
              local.get 1
              i32.const -12
              i32.div_s
              i32.const 12
              i32.mul
              i32.add
              local.set 2
              local.get 1
              if  ;; label = @6
                local.get 2
                local.get 0
                local.get 1
                memory.copy
              end
              local.get 4
              local.get 8
              local.get 5
              i32.const 12
              i32.mul
              i32.add
              i32.store offset=8
              local.get 4
              local.get 3
              i32.const 12
              i32.add
              local.tee 1
              i32.store offset=4
              local.get 4
              local.get 2
              i32.store
              local.get 0
              if  ;; label = @6
                local.get 0
                call $free
              end
              local.get 4
              local.get 1
              i32.store offset=4
            end
            i32.const 1
          end
          local.get 10
          if  ;; label = @4
            local.get 10
            local.get 15
            call_indirect (type 0)
          end
          local.get 6
          i32.load8_s offset=31
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 6
            i32.load offset=28
            drop
            local.get 6
            i32.load offset=20
            call $free
          end
          local.get 6
          i32.const 32
          i32.add
          global.set 0
          br 2 (;@1;)
        end
        call $fn_225
        unreachable
      end
      call $fn_237
      unreachable
    end)
  ;; Function 8448
  ;; Initial table slot: 4433
  (func $fn_8448 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1858360
    i32.load
    i32.load offset=100
    call_indirect (type 19)
    local.get 1
    local.get 0
    i32.load
    i32.load offset=76
    call_indirect (type 5))
  ;; Function 8449
  ;; Public source: portable::blit_row_s32a_opaque(unsigned int*, unsigned int const*, int, unsigned int) | src/core/SkBlitRow_opts.cpp | match: close
  ;; Initial table slot: 184
  (func $fn_8449 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.get 0
          i32.gt_u
          local.get 1
          local.get 0
          local.get 3
          i32.add
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 2
          i32.const 3
          i32.and
          local.set 5
          local.get 1
          local.get 2
          i32.const 2147483644
          i32.and
          local.tee 6
          i32.const 2
          i32.shl
          local.tee 3
          i32.add
          local.set 7
          local.get 0
          local.get 3
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 0
            local.get 4
            i32.const 2
            i32.shl
            local.tee 8
            i32.add
            local.tee 9
            local.get 9
            v128.load align=4
            local.tee 11
            i32.const 8
            i32x4.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 1
            local.get 8
            i32.add
            v128.load align=4
            local.tee 10
            v128.not
            i32.const 24
            i32x4.shr_u
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            i32x4.add
            local.tee 12
            i32x4.mul
            v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
            v128.and
            local.get 10
            v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
            v128.and
            i32x4.add
            local.tee 13
            v128.const i32x4 0x0001ff00 0x0001ff00 0x0001ff00 0x0001ff00
            v128.and
            v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
            i32x4.min_u
            local.get 13
            v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
            v128.and
            v128.or
            local.get 11
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 12
            i32x4.mul
            i32.const 8
            i32x4.shr_u
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            local.get 10
            v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
            v128.and
            i32x4.add
            local.tee 10
            v128.const i32x4 0x000001ff 0x000001ff 0x000001ff 0x000001ff
            v128.and
            v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
            i32x4.min_u
            v128.or
            local.get 10
            v128.const i32x4 0x01ff0000 0x01ff0000 0x01ff0000 0x01ff0000
            v128.and
            v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
            i32x4.min_u
            v128.or
            v128.store align=4
            local.get 4
            i32.const 4
            i32.add
            local.tee 4
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 2
          local.get 6
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 0
        local.set 3
        local.get 2
        local.set 5
        local.get 1
        local.set 7
      end
      loop  ;; label = @2
        local.get 3
        i32.const 65280
        local.get 7
        i32.load
        local.tee 0
        i32.const -1
        i32.xor
        i32.const 24
        i32.shr_u
        i32.const 1
        i32.add
        local.tee 1
        local.get 3
        i32.load
        local.tee 2
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        i32.mul
        i32.const -16711936
        i32.and
        local.get 0
        i32.const -16711936
        i32.and
        i32.add
        local.tee 4
        i32.const 130816
        i32.and
        local.tee 6
        local.get 6
        i32.const 65280
        i32.ge_u
        select
        local.get 4
        i32.const -16777216
        i32.and
        i32.or
        i32.const 255
        local.get 2
        i32.const 16711935
        i32.and
        local.get 1
        i32.mul
        i32.const 8
        i32.shr_u
        i32.const 16711935
        i32.and
        local.get 0
        i32.const 16711935
        i32.and
        i32.add
        local.tee 0
        i32.const 511
        i32.and
        local.tee 1
        local.get 1
        i32.const 255
        i32.ge_u
        select
        i32.or
        i32.const 16711680
        local.get 0
        i32.const 33488896
        i32.and
        local.tee 0
        local.get 0
        i32.const 16711680
        i32.ge_u
        select
        i32.or
        i32.store
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 7
        i32.const 4
        i32.add
        local.set 7
        local.get 5
        i32.const 1
        i32.gt_u
        local.get 5
        i32.const 1
        i32.sub
        local.set 5
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8450
  ;; Initial table slot: 4413
  (func $fn_8450 (type 0) (param i32)
    (local i32 i32 i32 i32)
    i32.const 1824612
    call $fn_339
    drop
    i32.const 1824608
    i32.load
    local.set 1
    i32.const 1824608
    i32.const 0
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.const 4
      i32.sub
      local.tee 3
      i32.load
      local.tee 0
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 20
        i32.mul
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 0
          i32.const 20
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 0
            i32.const 4
            i32.sub
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              call $fn_1192
            end
            local.get 0
            i32.const 12
            i32.sub
            call $fn_209
            drop
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.tee 0
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      call $free
    end)
  ;; Function 8451
  ;; Initial table slot: 4432
  (func $fn_8451 (type 5) (param i32 i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858372
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858372
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858372
      i32.const 257
      i32.store16 align=1
    end
    local.get 2
    local.get 1
    call $fn_3173
    local.tee 1
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    i32.const 12
    call $allocate_or_abort_207
    local.tee 0
    i32.const 0
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 1824632
    i32.store
    local.get 0)
  ;; Function 8452
  ;; Initial table slot: 4431
  (func $fn_8452 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    i32.const 0
    i32.const 0
    local.get 1
    local.get 2
    call $fn_1836
    local.tee 6
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.shl
      call $allocate_or_abort_207
      local.tee 7
      local.get 6
      local.get 1
      local.get 2
      call $fn_1836
      drop
      local.get 5
      i32.const 0
      i32.store offset=12
      local.get 0
      local.get 6
      i32.const 0
      local.get 5
      i32.const 12
      i32.add
      local.tee 8
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 8)
      local.set 1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.load offset=12
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          local.get 7
          local.get 6
          local.get 3
          i32.const 0
          i32.ne
          i32.const 0
          local.get 8
          local.get 0
          i32.load
          i32.load offset=36
          call_indirect (type 13)
          local.get 5
          i32.load offset=12
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
          i32.const 16
          call $allocate_or_abort_207
          local.set 4
          local.get 0
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
          local.get 4
          local.get 0
          i32.store offset=12
          local.get 4
          local.get 2
          i32.store offset=8
          local.get 4
          local.get 1
          i32.store offset=4
          local.get 4
          i32.const 1824464
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        call_indirect (type 0)
      end
      local.get 7
      call $free
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 8453
  ;; Initial table slot: 4430
  (func $fn_8453 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 2
    i32.const 0
    local.get 5
    i32.const 12
    i32.add
    local.tee 8
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 8)
    local.set 6
    local.get 0
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.load offset=12
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 6
        local.get 1
        local.get 2
        local.get 3
        i32.const 0
        i32.ne
        i32.const 0
        local.get 8
        local.get 0
        i32.load
        i32.load offset=36
        call_indirect (type 13)
        local.get 5
        i32.load offset=12
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        i32.const 16
        call $allocate_or_abort_207
        local.set 4
        local.get 0
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 4
        local.get 0
        i32.store offset=12
        local.get 4
        local.get 7
        i32.store offset=8
        local.get 4
        local.get 6
        i32.store offset=4
        local.get 4
        i32.const 1824464
        i32.store
        br 1 (;@1;)
      end
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 7
      call_indirect (type 0)
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 8454
  ;; Initial table slot: 4429
  (func $fn_8454 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.const 17
    i32.const 1858360
    i32.load
    i32.load offset=4
    call_indirect (type 3)
    i32.const 0
    i32.ne)
  ;; Function 8455
  ;; Initial table slot: 4428
  (func $fn_8455 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.const 62
    i32.const 1858360
    i32.load
    i32.load offset=4
    call_indirect (type 3)
    i32.const 0
    i32.ne)
  ;; Function 8456
  ;; Initial table slot: 4427
  (func $fn_8456 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.const 59
    i32.const 1858360
    i32.load
    i32.load offset=4
    call_indirect (type 3)
    i32.const 0
    i32.ne)
  ;; Function 8457
  ;; Initial table slot: 4426
  (func $fn_8457 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.const 60
    i32.const 1858360
    i32.load
    i32.load offset=4
    call_indirect (type 3)
    i32.const 0
    i32.ne)
  ;; Function 8458
  ;; Initial table slot: 4425
  (func $fn_8458 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.const 61
    i32.const 1858360
    i32.load
    i32.load offset=4
    call_indirect (type 3)
    i32.const 0
    i32.ne)
  ;; Function 8459
  ;; Initial table slot: 4424
  (func $fn_8459 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.const 57
    i32.const 1858360
    i32.load
    i32.load offset=4
    call_indirect (type 3)
    i32.const 0
    i32.ne)
  ;; Function 8460
  ;; Public source: portable::blit_row_color32(unsigned int*, int, unsigned int) | src/core/SkBlitRow_opts.cpp | match: close
  ;; Initial table slot: 183
  (func $fn_8460 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 v128 v128 v128 v128 v128 v128 v128 v128)
    block  ;; label = @1
      local.get 1
      i32.const 4
      i32.lt_s
      if  ;; label = @2
        local.get 1
        local.set 3
        br 1 (;@1;)
      end
      local.get 2
      i32.const 24
      i32.shr_u
      local.set 5
      local.get 2
      i32.const 16
      i32.shr_u
      local.set 6
      local.get 2
      i32.const 65280
      i32.and
      i32.const 8
      i32.shr_u
      local.set 7
      local.get 2
      i32.const -1
      i32.xor
      i32.const 24
      i32.shr_u
      i32.const 1
      i32.add
      i32.const 255
      i32.and
      local.tee 4
      i32.const 16
      i32.shl
      local.set 8
      local.get 4
      i64.extend_i32_u
      local.tee 10
      i64.const 32
      i64.shl
      local.set 11
      local.get 10
      i64.const 48
      i64.shl
      local.set 10
      loop  ;; label = @2
        local.get 0
        local.get 11
        local.get 0
        i32.load offset=12 align=1
        local.tee 3
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i64.extend_i32_u
        i64.mul
        i64.const 40
        i64.shr_u
        i32.wrap_i64
        local.get 6
        i32.add
        i32.const 255
        i32.and
        local.get 10
        local.get 3
        i32.const 24
        i32.shr_u
        i64.extend_i32_u
        i64.mul
        i64.const 56
        i64.shr_u
        i32.wrap_i64
        local.get 5
        i32.add
        i32.const 8
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 48
        i64.shl
        local.get 3
        i32.const 255
        i32.and
        local.get 4
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 2
        i32.add
        i32.const 255
        i32.and
        local.get 7
        local.get 3
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 24
        i32.shr_u
        i32.add
        i32.const 8
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 65535
        i64.and
        i64.const 32
        i64.shl
        i64.or
        local.get 11
        local.get 0
        i32.load offset=8 align=1
        local.tee 3
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i64.extend_i32_u
        i64.mul
        i64.const 40
        i64.shr_u
        i32.wrap_i64
        local.get 6
        i32.add
        i32.const 255
        i32.and
        local.get 10
        local.get 3
        i32.const 24
        i32.shr_u
        i64.extend_i32_u
        i64.mul
        i64.const 56
        i64.shr_u
        i32.wrap_i64
        local.get 5
        i32.add
        i32.const 8
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 65535
        i64.and
        i64.const 16
        i64.shl
        local.get 3
        i32.const 255
        i32.and
        local.get 4
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 2
        i32.add
        i32.const 255
        i32.and
        local.get 7
        local.get 3
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 24
        i32.shr_u
        i32.add
        i32.const 8
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 65535
        i64.and
        i64.or
        i64.or
        i64.store offset=8 align=1
        local.get 0
        local.get 11
        local.get 0
        i32.load offset=4 align=1
        local.tee 3
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i64.extend_i32_u
        i64.mul
        i64.const 40
        i64.shr_u
        i32.wrap_i64
        local.get 6
        i32.add
        i32.const 255
        i32.and
        local.get 10
        local.get 3
        i32.const 24
        i32.shr_u
        i64.extend_i32_u
        i64.mul
        i64.const 56
        i64.shr_u
        i32.wrap_i64
        local.get 5
        i32.add
        i32.const 8
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 48
        i64.shl
        local.get 3
        i32.const 255
        i32.and
        local.get 4
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 2
        i32.add
        i32.const 255
        i32.and
        local.get 7
        local.get 3
        i32.const 8
        i32.shr_u
        i32.const 255
        i32.and
        local.get 8
        i32.mul
        i32.const 24
        i32.shr_u
        i32.add
        i32.const 8
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 65535
        i64.and
        i64.const 32
        i64.shl
        i64.or
        local.get 11
        local.get 0
        i32.load align=1
        local.tee 3
        i32.const 16
        i32.shr_u
        i32.const 255
        i32.and
        i64.extend_i32_u
        i64.mul
        i64.const 40
        i64.shr_u
        i32.wrap_i64
        local.get 6
        i32.add
        i32.const 255
        i32.and
        local.get 10
        local.get 3
        i32.const 24
        i32.shr_u
        i64.extend_i32_u
        i64.mul
        i64.const 56
        i64.shr_u
        i32.wrap_i64
        local.get 5
        i32.add
        i32.const 8
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 65535
        i64.and
        i64.const 16
        i64.shl
        local.get 3
        i32.const 255
        i32.and
        local.get 4
        i32.mul
        i32.const 8
        i32.shr_u
        local.get 2
        i32.add
        i32.const 255
        i32.and
        local.get 7
        local.get 3
        i32.const 8
        i32.shl
        i32.const 16711680
        i32.and
        local.get 4
        i32.mul
        i32.const 24
        i32.shr_u
        i32.add
        i32.const 8
        i32.shl
        i32.or
        i64.extend_i32_u
        i64.const 65535
        i64.and
        i64.or
        i64.or
        i64.store align=1
        local.get 0
        i32.const 16
        i32.add
        local.set 0
        local.get 1
        i32.const 7
        i32.gt_u
        local.get 1
        i32.const 4
        i32.sub
        local.tee 3
        local.set 1
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.xor
      i32.const 24
      i32.shr_u
      i32.const 1
      i32.add
      i32.const 255
      i32.and
      local.tee 5
      i64.extend_i32_u
      local.tee 11
      i64.const 48
      i64.shl
      local.set 10
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 0
          local.set 4
          local.get 3
          local.set 1
          br 1 (;@2;)
        end
        local.get 3
        i32.const 3
        i32.and
        local.set 1
        local.get 0
        local.get 3
        i32.const 2147483644
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 10
        i64x2.splat
        local.set 14
        local.get 11
        i64x2.splat
        local.set 15
        local.get 2
        i32x4.splat
        local.set 16
        local.get 2
        i16x8.splat
        local.set 17
        local.get 5
        i32x4.splat
        local.set 18
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.tee 8
          local.get 14
          local.get 8
          v128.load align=4
          local.tee 13
          i64x2.extend_low_i32x4_u
          local.tee 19
          i32.const 24
          i64x2.shr_u
          i64x2.mul
          i32.const 32
          i64x2.shr_u
          local.get 14
          local.get 13
          i64x2.extend_high_i32x4_u
          local.tee 20
          i32.const 24
          i64x2.shr_u
          i64x2.mul
          i32.const 32
          i64x2.shr_u
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
          v128.and
          local.get 16
          i32x4.add
          v128.const i32x4 0xff000000 0xff000000 0xff000000 0xff000000
          v128.and
          local.get 19
          i32.const 16
          i64x2.shl
          v128.const i32x4 0x00000000 0x000000ff 0x00000000 0x000000ff
          v128.and
          local.get 15
          i64x2.mul
          i32.const 24
          i64x2.shr_u
          local.get 20
          i32.const 16
          i64x2.shl
          v128.const i32x4 0x00000000 0x000000ff 0x00000000 0x000000ff
          v128.and
          local.get 15
          i64x2.mul
          i32.const 24
          i64x2.shr_u
          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 16
          i32x4.add
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          v128.or
          local.get 13
          i32.const 8
          i32x4.shl
          v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
          v128.and
          local.get 18
          i32x4.mul
          i32.const 16
          i32x4.shr_u
          local.get 13
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 17
          i16x8.add
          v128.const i32x4 0xff00ff00 0xff00ff00 0xff00ff00 0xff00ff00
          v128.and
          local.get 13
          v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
          v128.and
          local.get 18
          i32x4.mul
          local.get 13
          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
          i32.const 8
          i16x8.shr_u
          local.get 17
          i16x8.add
          v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
          v128.and
          v128.or
          i32x4.extend_low_i16x8_u
          v128.or
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 10
      local.get 4
      i32.load
      local.tee 0
      i64.extend_i32_u
      local.tee 12
      i64.const 24
      i64.shr_u
      i64.mul
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const -16777216
      i32.and
      local.get 2
      i32.add
      i32.const -16777216
      i32.and
      local.get 12
      i64.const 16
      i64.shl
      i64.const 1095216660480
      i64.and
      local.get 11
      i64.mul
      i64.const 24
      i64.shr_u
      i32.wrap_i64
      i32.const 16711680
      i32.and
      local.get 2
      i32.add
      i32.const 16711680
      i32.and
      i32.or
      local.get 0
      i32.const 8
      i32.shl
      i32.const 16711680
      i32.and
      local.get 5
      i32.mul
      i32.const 16
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 2
      i32.add
      i32.const 65280
      i32.and
      local.get 0
      i32.const 255
      i32.and
      local.get 5
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 2
      i32.add
      i32.const 255
      i32.and
      i32.or
      i32.or
      i32.store
      local.get 1
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 10
      local.get 4
      i32.load offset=4
      local.tee 0
      i64.extend_i32_u
      local.tee 12
      i64.const 24
      i64.shr_u
      i64.mul
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const -16777216
      i32.and
      local.get 2
      i32.add
      i32.const -16777216
      i32.and
      local.get 12
      i64.const 16
      i64.shl
      i64.const 1095216660480
      i64.and
      local.get 11
      i64.mul
      i64.const 24
      i64.shr_u
      i32.wrap_i64
      i32.const 16711680
      i32.and
      local.get 2
      i32.add
      i32.const 16711680
      i32.and
      i32.or
      local.get 0
      i32.const 8
      i32.shl
      i32.const 16711680
      i32.and
      local.get 5
      i32.mul
      i32.const 16
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 2
      i32.add
      i32.const 65280
      i32.and
      local.get 0
      i32.const 255
      i32.and
      local.get 5
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 2
      i32.add
      i32.const 255
      i32.and
      i32.or
      i32.or
      i32.store offset=4
      local.get 1
      i32.const 3
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 10
      local.get 4
      i32.load offset=8
      local.tee 0
      i64.extend_i32_u
      local.tee 12
      i64.const 24
      i64.shr_u
      i64.mul
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const -16777216
      i32.and
      local.get 2
      i32.add
      i32.const -16777216
      i32.and
      local.get 12
      i64.const 16
      i64.shl
      i64.const 1095216660480
      i64.and
      local.get 11
      i64.mul
      i64.const 24
      i64.shr_u
      i32.wrap_i64
      i32.const 16711680
      i32.and
      local.get 2
      i32.add
      i32.const 16711680
      i32.and
      i32.or
      local.get 0
      i32.const 8
      i32.shl
      i32.const 16711680
      i32.and
      local.get 5
      i32.mul
      i32.const 16
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 2
      i32.add
      i32.const 65280
      i32.and
      local.get 0
      i32.const 255
      i32.and
      local.get 5
      i32.mul
      i32.const 8
      i32.shr_u
      local.get 2
      i32.add
      i32.const 255
      i32.and
      i32.or
      i32.or
      i32.store offset=8
    end)
  ;; Function 8461
  ;; Initial table slot: 4423
  (func $fn_8461 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.const 5
    i32.const 1858360
    i32.load
    i32.load offset=4
    call_indirect (type 3)
    i32.const 0
    i32.ne)
  ;; Function 8462
  ;; Initial table slot: 4422
  (func $fn_8462 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.const 4104
    i32.const 1858360
    i32.load
    i32.load offset=8
    call_indirect (type 3)
    local.tee 0
    i32.const 17
    i32.eq
    local.get 0
    i32.const 6
    i32.eq
    i32.or)
  ;; Function 8463
  ;; Initial table slot: 4421
  (func $fn_8463 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.const 9
    i32.eq)
  ;; Function 8464
  ;; Initial table slot: 4420
  (func $fn_8464 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.const 1858360
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    i32.const 0
    i32.ne)
  ;; Function 8465
  ;; Initial table slot: 4419
  (func $fn_8465 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.const 1858360
    i32.load
    i32.load offset=20
    call_indirect (type 1)
    i32.const 0
    i32.ne)
  ;; Function 8466
  ;; Initial table slot: 4418
  (func $fn_8466 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    local.get 1
    i32.const 1858360
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    i32.const 0
    i32.ne)
  ;; Function 8467
  ;; Initial table slot: 4417
  (func $fn_8467 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 288
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 276
    i32.add
    local.tee 5
    local.get 2
    i32.load
    local.tee 2
    i32.const 8
    i32.add
    local.get 2
    i32.load
    call $fn_2401
    local.get 1
    i32.const 0
    i32.store offset=272
    local.get 1
    i32.load offset=280
    local.get 1
    i32.load8_s offset=287
    local.tee 2
    local.get 2
    i32.const 0
    i32.lt_s
    local.tee 2
    select
    local.set 4
    local.get 1
    i32.load offset=276
    local.get 5
    local.get 2
    select
    local.set 2
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        i32.const 0
        i32.const 0
        local.get 2
        local.get 4
        local.get 3
        local.get 1
        i32.const 272
        i32.add
        i32.const 1858360
        i32.load
        i32.load offset=24
        call_indirect (type 12)
        local.tee 2
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 1
          i32.load offset=272
          i32.const 15
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 1853300
        i32.store
        br 1 (;@1;)
      end
      i32.const 0
      call $free_if_nonzero_208
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 131
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 2
          call $fn_277
          br 1 (;@2;)
        end
        local.get 1
        i32.const 8
        i32.add
      end
      local.set 5
      local.get 1
      local.get 2
      i32.store offset=268
      local.get 1
      local.get 5
      i32.store offset=4
      local.get 1
      i32.const 0
      i32.store offset=272
      local.get 1
      i32.load offset=280
      local.get 1
      i32.load8_s offset=287
      local.tee 4
      local.get 4
      i32.const 0
      i32.lt_s
      local.tee 4
      select
      local.set 6
      local.get 1
      i32.load offset=276
      local.get 1
      i32.const 276
      i32.add
      local.get 4
      select
      local.set 4
      block  ;; label = @2
        i32.const 1858364
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1858364
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1858360
        call $fn_335
        i32.store
        i32.const 1858364
        i32.const 257
        i32.store16 align=1
      end
      local.get 5
      local.get 2
      local.get 4
      local.get 6
      local.get 3
      local.get 1
      i32.const 272
      i32.add
      i32.const 1858360
      i32.load
      i32.load offset=24
      call_indirect (type 12)
      drop
      block  ;; label = @2
        i32.const 0
        i32.const 0
        local.get 1
        i32.load offset=4
        local.tee 3
        local.get 1
        i32.load offset=268
        local.tee 5
        call $fn_2715
        local.tee 2
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.const 1853300
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        call $via_image_encode_to_bytes_2124
        call $fn_364
        local.get 2
        local.get 3
        local.get 5
        call $fn_2715
        drop
      end
      local.get 1
      i32.load offset=268
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 0
      local.get 1
      i32.const 8
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $free_if_nonzero_208
    end
    local.get 1
    i32.load8_s offset=287
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.load offset=284
      drop
      local.get 1
      i32.load offset=276
      call $free
    end
    local.get 1
    i32.const 288
    i32.add
    global.set 0)
  ;; Function 8468
  ;; Initial table slot: 4416
  (func $fn_8468 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    i32.const 0
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 6))
  ;; Function 8469
  ;; Initial table slot: 4415
  (func $fn_8469 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1824488
    i32.store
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
    local.get 0
    call $free)
  ;; Function 8470
  ;; Initial table slot: 4414
  (func $fn_8470 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1824488
    i32.store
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
    local.get 0)
  ;; Function 8471
  ;; Public source: __cxx_global_array_dtor | match: exact
  ;; Initial table slot: 4412
  (func $fn_8471 (type 0) (param i32)
    i32.const 1858360
    i32.load
    local.set 0
    i32.const 1858360
    i32.const 0
    i32.store
    local.get 0
    if  ;; label = @1
      local.get 0
      call $free
    end)
  ;; Function 8472
  ;; Initial table slot: 4411
  (func $fn_8472 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 2
    local.get 0
    i32.load offset=4
    local.get 1
    local.get 2
    i32.load
    i32.load offset=28
    call_indirect (type 5))
  ;; Function 8473
  ;; Initial table slot: 4410
  (func $fn_8473 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    local.get 0
    i32.load offset=4
    local.get 1
    i32.load
    i32.load offset=24
    call_indirect (type 3))
  ;; Function 8474
  ;; Initial table slot: 4409
  (func $fn_8474 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 1824464
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=12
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
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    call $free)
  ;; Function 8475
  ;; Initial table slot: 4408
  (func $fn_8475 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1824464
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=12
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
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 8476
  ;; Initial table slot: 4407
  (func $fn_8476 (type 6) (param i32 i32 i32 i32)
    local.get 2
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 3
      call $fn_1323
      i32.load offset=48
      call_indirect (type 4)
    end)
  ;; Function 8477
  ;; Initial table slot: 4406
  (func $fn_8477 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    call $fn_1323
    i32.load offset=52
    call_indirect (type 11))
  ;; Function 8478
  ;; Initial table slot: 4405
  (func $fn_8478 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    local.get 3
    call $fn_1323
    i32.load offset=44
    call_indirect (type 5))
  ;; Function 8479
  ;; Initial table slot: 4404
  (func $fn_8479 (type 5) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    call $fn_1323
    i32.load offset=40
    call_indirect (type 3))
  ;; Function 8480
  ;; Initial table slot: 4403
  (func $fn_8480 (type 3) (param i32 i32) (result i32)
    local.get 1
    call $fn_1323
    i32.load offset=36
    call_indirect (type 1))
  ;; Function 8481
  ;; Initial table slot: 4402
  (func $fn_8481 (type 3) (param i32 i32) (result i32)
    local.get 1
    call $fn_1323
    i32.load offset=32
    call_indirect (type 1))
  ;; Function 8482
  ;; Initial table slot: 4401
  (func $fn_8482 (type 1) (param i32) (result i32)
    call $fn_1323
    i32.load offset=28)
  ;; Function 8483
  ;; Initial table slot: 4400
  (func $fn_8483 (type 3) (param i32 i32) (result i32)
    local.get 1
    call $fn_1323
    i32.load
    call_indirect (type 1))
  ;; Function 8484
  ;; Public source: ubrk_clone | third_party/externals/icu/source/common/ubrk.cpp | match: exact
  ;; Initial table slot: 4368
  (func $fn_8484 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        if (result i32)  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=16
          call_indirect (type 1)
          local.tee 2
          br_if 2 (;@1;)
          i32.const 7
        else
          i32.const 1
        end
        i32.store
      end
      i32.const 0
      local.set 2
    end
    local.get 2)
  ;; Function 8485
  ;; Initial table slot: 4367
  (func $fn_8485 (type 5) (param i32 i32 i32) (result i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.get 2
        i32.load
        i32.const 0
        i32.gt_s
        br_if 1 (;@1;)
        drop
        local.get 2
        i32.const 1
        i32.store
        i32.const 0
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      call $fn_4887
    end)
  ;; Function 8486
  ;; Initial table slot: 4392
  (func $fn_8486 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 4
    i32.eqz
    if  ;; label = @1
      call $fn_777
      local.set 4
    end
    local.get 4
    i32.load8_u
    local.tee 7
    if (result i32)  ;; label = @1
      i32.const 1
      local.set 6
      block  ;; label = @2
        local.get 7
        i32.const 122
        i32.eq
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 7
          i32.const 101
          i32.eq
          if  ;; label = @4
            local.get 4
            i32.load8_u offset=1
            i32.const 223
            i32.and
            i32.const 76
            i32.ne
            br_if 1 (;@3;)
            i32.const 4
            local.set 6
            local.get 4
            i32.load8_u offset=2
            local.tee 7
            i32.const 223
            i32.and
            i32.const 76
            i32.eq
            if (result i32)  ;; label = @5
              local.get 4
              i32.load8_u offset=3
            else
              local.get 7
            end
            i32.const 255
            i32.and
            local.tee 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            i32.const 45
            i32.eq
            br_if 2 (;@2;)
            local.get 4
            i32.const 95
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 7
          i32.extend8_s
          i32.const 97
          i32.ge_s
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      i32.const 97
                      i32.sub
                      br_table 1 (;@8;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 4 (;@5;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 2 (;@7;) 6 (;@3;) 3 (;@6;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 0 (;@9;) 6 (;@3;)
                    end
                    local.get 4
                    i32.load8_u offset=1
                    local.tee 6
                    i32.const 223
                    i32.and
                    i32.const 85
                    i32.ne
                    if (result i32)  ;; label = @9
                      local.get 4
                      i32.const 2
                      i32.add
                    else
                      local.get 4
                      i32.load8_u offset=2
                      local.set 6
                      local.get 4
                      i32.const 3
                      i32.add
                    end
                    local.get 6
                    i32.const 223
                    i32.and
                    i32.const 82
                    i32.ne
                    br_if 5 (;@3;)
                    i32.const 2
                    local.set 6
                    i32.load8_u
                    local.tee 4
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 4
                    i32.const 45
                    i32.eq
                    br_if 6 (;@2;)
                    local.get 4
                    i32.const 95
                    i32.ne
                    br_if 5 (;@3;)
                    br 6 (;@2;)
                  end
                  local.get 4
                  i32.load8_u offset=1
                  i32.const 223
                  i32.and
                  i32.const 90
                  i32.ne
                  br_if 4 (;@3;)
                  i32.const 2
                  local.set 6
                  local.get 4
                  i32.load8_u offset=2
                  local.tee 7
                  i32.const 223
                  i32.and
                  i32.const 69
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 4
                    i32.load8_u offset=3
                  else
                    local.get 7
                  end
                  i32.const 255
                  i32.and
                  local.tee 4
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 4
                  i32.const 45
                  i32.eq
                  br_if 5 (;@2;)
                  local.get 4
                  i32.const 95
                  i32.ne
                  br_if 4 (;@3;)
                  br 5 (;@2;)
                end
                local.get 4
                i32.load8_u offset=1
                local.tee 6
                i32.const 223
                i32.and
                i32.const 73
                i32.ne
                if (result i32)  ;; label = @7
                  local.get 4
                  i32.const 2
                  i32.add
                else
                  local.get 4
                  i32.load8_u offset=2
                  local.set 6
                  local.get 4
                  i32.const 3
                  i32.add
                end
                local.get 6
                i32.const 223
                i32.and
                i32.const 84
                i32.ne
                br_if 3 (;@3;)
                i32.const 3
                local.set 6
                i32.load8_u
                local.tee 4
                i32.eqz
                br_if 4 (;@2;)
                local.get 4
                i32.const 45
                i32.eq
                br_if 4 (;@2;)
                local.get 4
                i32.const 95
                i32.ne
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 4
              i32.load8_u offset=1
              i32.const 223
              i32.and
              i32.const 76
              i32.ne
              br_if 2 (;@3;)
              i32.const 5
              local.set 6
              local.get 4
              i32.load8_u offset=2
              local.tee 7
              i32.const 223
              i32.and
              i32.const 68
              i32.eq
              if (result i32)  ;; label = @6
                local.get 4
                i32.load8_u offset=3
              else
                local.get 7
              end
              i32.const 255
              i32.and
              local.tee 4
              i32.eqz
              br_if 3 (;@2;)
              local.get 4
              i32.const 45
              i32.eq
              br_if 3 (;@2;)
              local.get 4
              i32.const 95
              i32.ne
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 4
            i32.load8_u offset=1
            i32.const 223
            i32.and
            i32.const 89
            i32.ne
            br_if 1 (;@3;)
            i32.const 6
            local.set 6
            local.get 4
            i32.load8_u offset=2
            local.tee 7
            i32.const 223
            i32.and
            i32.const 69
            i32.eq
            if (result i32)  ;; label = @5
              local.get 4
              i32.load8_u offset=3
            else
              local.get 7
            end
            i32.const 255
            i32.and
            local.tee 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            i32.const 45
            i32.eq
            br_if 2 (;@2;)
            local.get 4
            i32.const 95
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      i32.const 65
                      i32.sub
                      br_table 1 (;@8;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 3 (;@6;) 6 (;@3;) 6 (;@3;) 5 (;@4;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 2 (;@7;) 6 (;@3;) 4 (;@5;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 6 (;@3;) 0 (;@9;) 6 (;@3;)
                    end
                    local.get 4
                    i32.load8_u offset=1
                    local.tee 6
                    i32.const 223
                    i32.and
                    i32.const 85
                    i32.ne
                    if (result i32)  ;; label = @9
                      local.get 4
                      i32.const 2
                      i32.add
                    else
                      local.get 4
                      i32.load8_u offset=2
                      local.set 6
                      local.get 4
                      i32.const 3
                      i32.add
                    end
                    local.get 6
                    i32.const 223
                    i32.and
                    i32.const 82
                    i32.ne
                    br_if 5 (;@3;)
                    i32.const 2
                    local.set 6
                    i32.load8_u
                    local.tee 4
                    i32.eqz
                    br_if 6 (;@2;)
                    local.get 4
                    i32.const 45
                    i32.eq
                    br_if 6 (;@2;)
                    local.get 4
                    i32.const 95
                    i32.ne
                    br_if 5 (;@3;)
                    br 6 (;@2;)
                  end
                  local.get 4
                  i32.load8_u offset=1
                  i32.const 223
                  i32.and
                  i32.const 90
                  i32.ne
                  br_if 4 (;@3;)
                  i32.const 2
                  local.set 6
                  local.get 4
                  i32.load8_u offset=2
                  local.tee 7
                  i32.const 223
                  i32.and
                  i32.const 69
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 4
                    i32.load8_u offset=3
                  else
                    local.get 7
                  end
                  i32.const 255
                  i32.and
                  local.tee 4
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 4
                  i32.const 45
                  i32.eq
                  br_if 5 (;@2;)
                  local.get 4
                  i32.const 95
                  i32.ne
                  br_if 4 (;@3;)
                  br 5 (;@2;)
                end
                local.get 4
                i32.load8_u offset=1
                local.tee 6
                i32.const 223
                i32.and
                i32.const 73
                i32.ne
                if (result i32)  ;; label = @7
                  local.get 4
                  i32.const 2
                  i32.add
                else
                  local.get 4
                  i32.load8_u offset=2
                  local.set 6
                  local.get 4
                  i32.const 3
                  i32.add
                end
                local.get 6
                i32.const 223
                i32.and
                i32.const 84
                i32.ne
                br_if 3 (;@3;)
                i32.const 3
                local.set 6
                i32.load8_u
                local.tee 4
                i32.eqz
                br_if 4 (;@2;)
                local.get 4
                i32.const 45
                i32.eq
                br_if 4 (;@2;)
                local.get 4
                i32.const 95
                i32.ne
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 4
              i32.load8_u offset=1
              i32.const 223
              i32.and
              i32.const 76
              i32.ne
              br_if 2 (;@3;)
              i32.const 4
              local.set 6
              local.get 4
              i32.load8_u offset=2
              local.tee 7
              i32.const 223
              i32.and
              i32.const 76
              i32.eq
              if (result i32)  ;; label = @6
                local.get 4
                i32.load8_u offset=3
              else
                local.get 7
              end
              i32.const 255
              i32.and
              local.tee 4
              i32.eqz
              br_if 3 (;@2;)
              local.get 4
              i32.const 45
              i32.eq
              br_if 3 (;@2;)
              local.get 4
              i32.const 95
              i32.ne
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            local.get 4
            i32.load8_u offset=1
            i32.const 223
            i32.and
            i32.const 76
            i32.ne
            br_if 1 (;@3;)
            i32.const 5
            local.set 6
            local.get 4
            i32.load8_u offset=2
            local.tee 7
            i32.const 223
            i32.and
            i32.const 68
            i32.eq
            if (result i32)  ;; label = @5
              local.get 4
              i32.load8_u offset=3
            else
              local.get 7
            end
            i32.const 255
            i32.and
            local.tee 4
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            i32.const 45
            i32.eq
            br_if 2 (;@2;)
            local.get 4
            i32.const 95
            i32.ne
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 4
          i32.load8_u offset=1
          i32.const 223
          i32.and
          i32.const 89
          i32.ne
          br_if 0 (;@3;)
          i32.const 6
          local.set 6
          local.get 4
          i32.load8_u offset=2
          local.tee 7
          i32.const 223
          i32.and
          i32.const 69
          i32.eq
          if (result i32)  ;; label = @4
            local.get 4
            i32.load8_u offset=3
          else
            local.get 7
          end
          i32.const 255
          i32.and
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          i32.const 45
          i32.eq
          br_if 1 (;@2;)
          local.get 4
          i32.const 95
          i32.eq
          br_if 1 (;@2;)
        end
        i32.const 1
        local.set 6
      end
      local.get 6
    else
      i32.const 1
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    i32.const 4366
    local.get 5
    call $fn_4928)
  ;; Function 8487
  ;; Public source: ubidi_getLength | third_party/externals/icu/source/common/ubidi.cpp | match: exact
  ;; Initial table slot: 4389
  (func $fn_8487 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load
        local.get 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.set 2
    end
    local.get 2)
  ;; Function 8488
  ;; Public source: ubidi_getDirection | third_party/externals/icu/source/common/ubidi.cpp | match: exact
  ;; Initial table slot: 4390
  (func $fn_8488 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.ne
      if  ;; label = @2
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load
        local.get 1
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=116
      local.set 2
    end
    local.get 2)
  ;; Function 8489
  ;; Public source: ubidi_openSized | third_party/externals/icu/source/common/ubidi.cpp | match: exact
  ;; Initial table slot: 4387
  (func $fn_8489 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.or
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.store
          i32.const 0
          return
        end
        i32.const 360
        call $fn_228
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 7
          i32.store
          i32.const 0
          return
        end
        local.get 3
        i32.const 0
        i32.const 360
        memory.fill
        block  ;; label = @3
          local.get 0
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 3
            local.get 0
            call $fn_228
            local.tee 4
            i32.store offset=44
            block  ;; label = @5
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 0
              i32.store offset=20
              local.get 3
              local.get 0
              call $fn_228
              local.tee 4
              i32.store offset=48
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 0
              i32.store offset=24
              br 2 (;@3;)
            end
            local.get 2
            i32.const 7
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          i32.const 1
          i32.store8 offset=68
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 0
              i32.gt_s
              if  ;; label = @6
                local.get 1
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 3
                  i32.const 12
                  i32.store offset=36
                  br 2 (;@5;)
                end
                local.get 3
                local.get 1
                i32.const 12
                i32.mul
                local.tee 0
                call $fn_228
                local.tee 1
                i32.store offset=60
                local.get 1
                i32.eqz
                br_if 2 (;@4;)
                local.get 3
                local.get 0
                i32.store offset=36
                br 1 (;@5;)
              end
              local.get 3
              i32.const 1
              i32.store8 offset=69
            end
            local.get 2
            i32.load
            i32.const 0
            i32.gt_s
            br_if 1 (;@3;)
            local.get 3
            return
          end
          local.get 2
          i32.const 7
          i32.store
        end
        local.get 3
        call $fn_4885
      end
    end
    i32.const 0)
  ;; Function 8490
  ;; Public source: ubidi_reorderVisual | third_party/externals/icu/source/common/ubidiln.cpp | match: exact
  ;; Initial table slot: 4386
  (func $fn_8490 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 126
      local.set 5
      local.get 1
      local.set 4
      loop  ;; label = @2
        local.get 0
        local.get 4
        i32.const 1
        i32.sub
        local.tee 6
        i32.add
        i32.load8_u
        local.tee 3
        i32.const 126
        i32.gt_u
        br_if 1 (;@1;)
        local.get 3
        local.get 7
        i32.const 255
        i32.and
        local.tee 7
        local.get 3
        local.get 7
        i32.gt_u
        select
        local.set 7
        local.get 3
        local.get 5
        i32.const 255
        i32.and
        local.tee 5
        local.get 3
        local.get 5
        i32.lt_u
        select
        local.set 5
        local.get 4
        i32.const 1
        i32.gt_u
        local.get 6
        local.set 4
        br_if 0 (;@2;)
      end
      local.get 1
      local.set 4
      block  ;; label = @2
        local.get 1
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.sub
          local.set 8
          local.get 1
          i32.const 3
          i32.and
          local.set 4
          local.get 1
          i32.const 2147483644
          i32.and
          local.set 6
          local.get 1
          i32x4.splat
          v128.const i32x4 0x00000000 0xffffffff 0xfffffffe 0xfffffffd
          i32x4.add
          local.set 12
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 8
            local.get 12
            v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
            i32x4.add
            local.tee 13
            i32x4.extract_lane 0
            i32.const 2
            i32.shl
            i32.add
            local.get 13
            local.get 12
            i8x16.shuffle 12 13 14 15 8 9 10 11 4 5 6 7 0 1 2 3
            v128.store align=4
            local.get 12
            v128.const i32x4 0xfffffffc 0xfffffffc 0xfffffffc 0xfffffffc
            i32x4.add
            local.set 12
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 1
          local.get 6
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 2
        local.get 4
        i32.const 1
        i32.sub
        local.tee 6
        i32.const 2
        i32.shl
        i32.add
        local.get 6
        i32.store
        local.get 4
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.const 2
        i32.sub
        local.tee 3
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        i32.store
        local.get 6
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.const 3
        i32.sub
        local.tee 4
        i32.const 2
        i32.shl
        i32.add
        local.get 4
        i32.store
      end
      local.get 5
      i32.const 1
      i32.and
      i32.eqz
      local.get 5
      local.get 7
      i32.eq
      i32.and
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.or
      local.set 10
      loop  ;; label = @2
        i32.const 0
        local.set 3
        local.get 7
        i32.const 255
        i32.and
        local.set 8
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            local.set 4
            block  ;; label = @5
              local.get 8
              local.get 0
              local.get 3
              i32.add
              i32.load8_u
              i32.le_u
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  local.get 4
                  local.tee 6
                  i32.const 1
                  i32.add
                  local.tee 4
                  i32.gt_s
                  if  ;; label = @8
                    local.get 0
                    local.get 4
                    i32.add
                    i32.load8_u
                    local.get 8
                    i32.ge_u
                    br_if 1 (;@7;)
                  end
                end
                local.get 6
                local.tee 5
                local.get 3
                i32.le_s
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 9
                  i32.load
                  local.set 11
                  local.get 9
                  local.get 2
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 9
                  i32.load
                  i32.store
                  local.get 9
                  local.get 11
                  i32.store
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 5
                  i32.const 1
                  i32.sub
                  local.tee 5
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 3
              i32.const 1
              i32.add
              local.tee 3
              local.get 1
              i32.lt_s
              br_if 2 (;@3;)
              br 1 (;@4;)
            end
            local.get 1
            local.get 4
            i32.eq
            br_if 0 (;@4;)
            local.get 6
            i32.const 2
            i32.add
            local.tee 3
            local.get 1
            i32.lt_s
            br_if 1 (;@3;)
          end
        end
        local.get 7
        i32.const 1
        i32.sub
        local.tee 7
        i32.const 255
        i32.and
        local.get 10
        i32.ge_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8491
  ;; Initial table slot: 4388
  (func $fn_8491 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        local.tee 2
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 2
          i32.load
          local.get 2
          i32.eq
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      local.get 1
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=116
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=128
          i32.lt_s
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=94
          if  ;; label = @4
            local.get 1
            local.get 0
            i32.load offset=136
            i32.load
            i32.ge_s
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load8_u offset=93
          local.set 3
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=136
        local.set 2
        block  ;; label = @3
          local.get 0
          i32.load offset=132
          local.tee 3
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 1
              local.get 2
              local.get 0
              i32.const 3
              i32.shl
              i32.add
              i32.load
              i32.lt_s
              br_if 2 (;@3;)
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const 1
          i32.sub
          local.set 0
        end
        local.get 2
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        i32.load8_u offset=4
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=76
      local.get 1
      i32.add
      i32.load8_u
      local.set 3
    end
    local.get 3)
  ;; Function 8492
  ;; Initial table slot: 4380
  (func $fn_8492 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=76
    call_indirect (type 1))
  ;; Function 8493
  ;; Initial table slot: 4381
  (func $fn_8493 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=60
    call_indirect (type 3))
  ;; Function 8494
  ;; Initial table slot: 182
  (func $fn_8494 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      local.get 4
      i32.const -16777216
      i32.eq
      if  ;; label = @2
        local.get 6
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.const -4
        i32.and
        local.set 17
        loop  ;; label = @3
          local.get 6
          local.tee 14
          i32.const 1
          i32.sub
          local.set 6
          local.get 5
          local.set 1
          local.get 2
          local.set 10
          local.get 0
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 7
              i32.le_u
              if  ;; label = @6
                local.get 1
                i32.const 4
                i32.ge_u
                if  ;; label = @7
                  local.get 7
                  local.get 4
                  v128.load align=4
                  v128.store offset=48
                  local.get 7
                  local.get 10
                  i32.load align=1
                  local.tee 8
                  i32.const 16
                  i32.shr_u
                  i32.const 255
                  i32.and
                  i64.extend_i32_u
                  local.tee 47
                  i64.const 16843008
                  i64.mul
                  local.get 8
                  i32.const 24
                  i32.shr_u
                  i64.extend_i32_u
                  local.tee 46
                  i64.const 32
                  i64.shl
                  i64.or
                  local.get 46
                  i64.const 40
                  i64.shl
                  i64.or
                  local.get 46
                  i64.const 72339069014638592
                  i64.mul
                  i64.or
                  local.get 47
                  i64.or
                  i64.store offset=40
                  local.get 7
                  local.get 8
                  i32.const 8
                  i32.shr_u
                  i32.const 255
                  i32.and
                  i64.extend_i32_u
                  i64.const 72340172821233664
                  i64.mul
                  local.get 8
                  i32.const 255
                  i32.and
                  i64.extend_i32_u
                  local.tee 46
                  i64.const 24
                  i64.shl
                  i64.or
                  local.get 46
                  i64.const 16
                  i64.shl
                  i64.or
                  local.get 46
                  i64.const 8
                  i64.shl
                  i64.or
                  local.get 46
                  i64.or
                  i64.store offset=32
                  local.get 7
                  i32.const -64
                  i32.sub
                  local.get 7
                  i32.const 48
                  i32.add
                  local.get 7
                  i32.const 32
                  i32.add
                  call $fn_3176
                  local.get 4
                  local.get 7
                  v128.load offset=64
                  v128.store align=4
                  local.get 10
                  i32.const 4
                  i32.add
                  local.set 10
                  local.get 4
                  i32.const 16
                  i32.add
                  local.set 4
                  local.get 1
                  i32.const 4
                  i32.sub
                  local.set 1
                end
                local.get 1
                i32.const 2
                i32.ge_u
                if (result i32)  ;; label = @7
                  local.get 7
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=48
                  local.get 7
                  local.get 4
                  i64.load align=4
                  i64.store offset=48
                  local.get 10
                  i32.load16_u align=1
                  local.set 8
                  local.get 7
                  i64.const 0
                  i64.store offset=40
                  local.get 7
                  local.get 8
                  i32.const 8
                  i32.shr_u
                  i64.extend_i32_u
                  i64.const 72340172821233664
                  i64.mul
                  local.get 8
                  i32.const 255
                  i32.and
                  i64.extend_i32_u
                  local.tee 46
                  i64.const 16843008
                  i64.mul
                  i64.or
                  local.get 46
                  i64.or
                  i64.store offset=32
                  local.get 7
                  i32.const -64
                  i32.sub
                  local.get 7
                  i32.const 48
                  i32.add
                  local.get 7
                  i32.const 32
                  i32.add
                  call $fn_3176
                  local.get 4
                  local.get 7
                  i64.load offset=64
                  i64.store align=4
                  local.get 10
                  i32.const 2
                  i32.add
                  local.set 10
                  local.get 4
                  i32.const 8
                  i32.add
                  local.set 4
                  local.get 1
                  i32.const 2
                  i32.sub
                else
                  local.get 1
                end
                i32.eqz
                br_if 1 (;@5;)
                local.get 7
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=48
                local.get 7
                local.get 4
                i32.load
                i32.store offset=48
                local.get 7
                local.get 10
                i32.load8_u
                local.tee 1
                i32.store8 offset=47
                local.get 7
                local.get 1
                i32.store8 offset=46
                local.get 7
                local.get 1
                i32.store8 offset=45
                local.get 7
                local.get 1
                i32.store8 offset=44
                local.get 7
                local.get 1
                i32.store8 offset=43
                local.get 7
                local.get 1
                i32.store8 offset=42
                local.get 7
                local.get 1
                i32.store8 offset=41
                local.get 7
                local.get 1
                i32.store8 offset=40
                local.get 7
                local.get 1
                i32.store8 offset=39
                local.get 7
                local.get 1
                i32.store8 offset=38
                local.get 7
                local.get 1
                i32.store8 offset=37
                local.get 7
                local.get 1
                i32.store8 offset=36
                local.get 7
                local.get 1
                i32.store8 offset=35
                local.get 7
                local.get 1
                i32.store8 offset=34
                local.get 7
                local.get 1
                i32.store8 offset=33
                local.get 7
                local.get 1
                i32.store8 offset=32
                local.get 7
                i32.const -64
                i32.sub
                local.get 7
                i32.const 48
                i32.add
                local.get 7
                i32.const 32
                i32.add
                call $fn_3176
                local.get 4
                local.get 7
                i32.load offset=64
                i32.store
                br 1 (;@5;)
              end
              local.get 4
              i32.load8_u offset=3
              local.set 18
              local.get 4
              i64.load8_u offset=2
              local.set 47
              local.get 4
              i32.load8_u offset=1
              local.set 19
              local.get 4
              i32.load8_u
              local.set 20
              local.get 4
              i32.load8_u offset=5
              local.set 21
              local.get 4
              i64.load8_u offset=4
              local.set 52
              local.get 4
              i64.load8_u offset=6
              local.set 53
              local.get 4
              i64.load8_u offset=7
              local.set 54
              local.get 4
              i32.load8_u offset=13
              local.set 22
              local.get 4
              i64.load8_u offset=12
              local.set 55
              local.get 4
              i64.load8_u offset=14
              local.set 49
              local.get 4
              i64.load8_u offset=15
              local.set 56
              local.get 4
              i64.load8_u offset=11
              local.set 50
              local.get 4
              i64.load8_u offset=10
              local.set 57
              local.get 4
              i32.load8_u offset=9
              local.set 23
              local.get 4
              i32.load8_u offset=8
              local.set 24
              local.get 10
              i32.load align=1
              local.set 8
              local.get 4
              i32.load8_u offset=19
              local.set 25
              local.get 4
              i64.load8_u offset=18
              local.set 46
              local.get 4
              i32.load8_u offset=17
              local.set 26
              local.get 4
              i32.load8_u offset=16
              local.set 27
              local.get 4
              i32.load8_u offset=21
              local.set 28
              local.get 4
              i64.load8_u offset=20
              local.set 51
              local.get 4
              i64.load8_u offset=22
              local.set 58
              local.get 4
              i64.load8_u offset=23
              local.set 59
              local.get 4
              local.get 4
              i64.load8_u offset=26
              local.get 10
              i32.load offset=4 align=1
              local.tee 9
              i32.const 16
              i32.shr_u
              i32.const 255
              i32.and
              local.tee 11
              i32.const 16843008
              i32.mul
              local.tee 13
              local.get 11
              i32.or
              i32.const -1
              i32.xor
              local.tee 11
              i32.const 16
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 1
              i32.add
              i64.extend_i32_u
              i64.mul
              i64.const 8
              i64.shl
              i64.const 16711680
              i64.and
              local.get 4
              i32.load8_u offset=25
              local.get 11
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.const 1
              i32.add
              i32.mul
              i32.const 65280
              i32.and
              local.get 4
              i32.load8_u offset=24
              local.get 11
              i32.const 255
              i32.and
              i32.const 1
              i32.add
              i32.mul
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.or
              i64.extend_i32_u
              i64.or
              local.get 13
              i32.const 24
              i32.shr_u
              i64.extend_i32_u
              local.get 4
              i64.load8_u offset=27
              local.get 11
              i32.const 24
              i32.shr_u
              i32.const 1
              i32.add
              i64.extend_i32_u
              i64.mul
              i64.const 8
              i64.shr_u
              i64.add
              i64.const 24
              i64.shl
              i64.const 4278190080
              i64.and
              i64.or
              local.get 4
              i64.load8_u offset=30
              local.get 9
              i32.const 24
              i32.shr_u
              local.tee 11
              i64.extend_i32_u
              i64.const 72339069014638592
              i64.mul
              local.tee 48
              i64.const 32
              i64.shr_u
              i64.const 16711680
              i64.and
              local.get 48
              i64.const 56
              i64.shr_u
              local.tee 48
              i64.const 24
              i64.shl
              i64.or
              local.get 11
              i32.const 257
              i32.mul
              i32.const 65535
              i32.xor
              local.tee 13
              i64.extend_i32_u
              i64.or
              i64.const 32
              i64.shl
              i64.const -281474976710656
              i64.xor
              local.tee 60
              i64.const 48
              i64.shr_u
              i64.const 255
              i64.and
              i64.const 1
              i64.add
              i64.mul
              i64.const 8
              i64.shl
              i64.const 16711680
              i64.and
              local.get 4
              i64.load8_u offset=31
              local.get 60
              i64.const 56
              i64.shr_u
              i64.const 1
              i64.add
              i64.mul
              i64.const 8
              i64.shr_u
              local.get 48
              i64.add
              i64.const 24
              i64.shl
              i64.or
              local.get 4
              i32.load8_u offset=29
              local.get 13
              i32.const 8
              i32.shr_u
              i32.const 1
              i32.add
              i32.mul
              i64.extend_i32_u
              i64.const 65280
              i64.and
              local.get 4
              i64.load8_u offset=28
              i32.const 256
              local.get 11
              i32.sub
              i64.extend_i32_u
              i64.mul
              i64.const 8
              i64.shr_u
              i64.or
              i64.or
              i64.const 32
              i64.shl
              i64.or
              i64.store offset=24 align=4
              local.get 4
              local.get 46
              i32.const 256
              local.get 9
              i32.const 255
              i32.and
              local.tee 11
              i32.sub
              i64.extend_i32_u
              i64.mul
              i64.const 8
              i64.shl
              i64.const 16711680
              i64.and
              local.get 9
              local.get 25
              local.get 9
              i32.const -1
              i32.xor
              i32.const 255
              i32.and
              i32.const 1
              i32.add
              i32.mul
              i32.const 8
              i32.shr_u
              i32.add
              i64.extend_i32_u
              i64.const 255
              i64.and
              i64.const 24
              i64.shl
              i64.or
              local.get 26
              local.get 9
              i32.const 8
              i32.shl
              local.get 11
              i32.or
              i32.const -1
              i32.xor
              local.tee 11
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.const 1
              i32.add
              i32.mul
              i32.const 65280
              i32.and
              local.get 27
              local.get 11
              i32.const 255
              i32.and
              i32.const 1
              i32.add
              i32.mul
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.or
              i64.extend_i32_u
              i64.or
              local.get 58
              local.get 9
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i64.extend_i32_u
              i64.const 72340172821233664
              i64.mul
              local.tee 46
              i64.const 32
              i64.shr_u
              i64.const 16777215
              i64.and
              local.get 46
              i64.const 56
              i64.shr_u
              local.tee 48
              i64.const 24
              i64.shl
              i64.or
              i64.const 4294967295
              i64.xor
              local.tee 46
              i64.const 16
              i64.shr_u
              i64.const 255
              i64.and
              i64.const 1
              i64.add
              i64.mul
              i64.const 8
              i64.shl
              i64.const 16711680
              i64.and
              local.get 59
              local.get 46
              i64.const 24
              i64.shr_u
              i64.const 1
              i64.add
              i64.mul
              i64.const 8
              i64.shr_u
              local.get 48
              i64.add
              i64.const 24
              i64.shl
              i64.or
              local.get 28
              local.get 46
              i32.wrap_i64
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.const 1
              i32.add
              i32.mul
              i64.extend_i32_u
              i64.const 65280
              i64.and
              local.get 51
              local.get 46
              i64.const 255
              i64.and
              i64.const 1
              i64.add
              i64.mul
              i64.const 8
              i64.shr_u
              i64.or
              i64.or
              i64.const 32
              i64.shl
              i64.or
              i64.store offset=16 align=4
              local.get 4
              local.get 57
              local.get 8
              i32.const 16
              i32.shr_u
              i32.const 255
              i32.and
              local.tee 9
              i32.const 16843008
              i32.mul
              local.tee 11
              local.get 9
              i32.or
              i32.const -1
              i32.xor
              local.tee 9
              i32.const 16
              i32.shr_u
              i32.const 255
              i32.and
              i32.const 1
              i32.add
              i64.extend_i32_u
              i64.mul
              i64.const 8
              i64.shl
              i64.const 16711680
              i64.and
              local.get 23
              local.get 9
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.const 1
              i32.add
              i32.mul
              i32.const 65280
              i32.and
              local.get 24
              local.get 9
              i32.const 255
              i32.and
              i32.const 1
              i32.add
              i32.mul
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.or
              i64.extend_i32_u
              i64.or
              local.get 11
              i32.const 24
              i32.shr_u
              i64.extend_i32_u
              local.get 50
              local.get 9
              i32.const 24
              i32.shr_u
              i32.const 1
              i32.add
              i64.extend_i32_u
              i64.mul
              i64.const 8
              i64.shr_u
              i64.add
              i64.const 24
              i64.shl
              i64.const 4278190080
              i64.and
              i64.or
              local.get 49
              local.get 8
              i32.const 24
              i32.shr_u
              local.tee 9
              i64.extend_i32_u
              i64.const 72339069014638592
              i64.mul
              local.tee 46
              i64.const 32
              i64.shr_u
              i64.const 16711680
              i64.and
              local.get 46
              i64.const 56
              i64.shr_u
              local.tee 46
              i64.const 24
              i64.shl
              i64.or
              local.get 9
              i32.const 257
              i32.mul
              i32.const 65535
              i32.xor
              local.tee 11
              i64.extend_i32_u
              i64.or
              i64.const 32
              i64.shl
              i64.const -281474976710656
              i64.xor
              local.tee 50
              i64.const 48
              i64.shr_u
              i64.const 255
              i64.and
              i64.const 1
              i64.add
              i64.mul
              i64.const 8
              i64.shl
              i64.const 16711680
              i64.and
              local.get 56
              local.get 50
              i64.const 56
              i64.shr_u
              i64.const 1
              i64.add
              i64.mul
              i64.const 8
              i64.shr_u
              local.get 46
              i64.add
              i64.const 24
              i64.shl
              i64.or
              local.get 22
              local.get 11
              i32.const 8
              i32.shr_u
              i32.const 1
              i32.add
              i32.mul
              i64.extend_i32_u
              i64.const 65280
              i64.and
              local.get 55
              i32.const 256
              local.get 9
              i32.sub
              i64.extend_i32_u
              i64.mul
              i64.const 8
              i64.shr_u
              i64.or
              i64.or
              i64.const 32
              i64.shl
              i64.or
              i64.store offset=8 align=4
              local.get 4
              local.get 47
              i32.const 256
              local.get 8
              i32.const 255
              i32.and
              local.tee 9
              i32.sub
              i64.extend_i32_u
              i64.mul
              i64.const 8
              i64.shl
              i64.const 16711680
              i64.and
              local.get 8
              local.get 18
              local.get 8
              i32.const -1
              i32.xor
              i32.const 255
              i32.and
              i32.const 1
              i32.add
              i32.mul
              i32.const 8
              i32.shr_u
              i32.add
              i64.extend_i32_u
              i64.const 255
              i64.and
              i64.const 24
              i64.shl
              i64.or
              local.get 19
              local.get 8
              i32.const 8
              i32.shl
              local.get 9
              i32.or
              i32.const -1
              i32.xor
              local.tee 9
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.const 1
              i32.add
              i32.mul
              i32.const 65280
              i32.and
              local.get 20
              local.get 9
              i32.const 255
              i32.and
              i32.const 1
              i32.add
              i32.mul
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.or
              i64.extend_i32_u
              i64.or
              local.get 53
              local.get 8
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i64.extend_i32_u
              i64.const 72340172821233664
              i64.mul
              local.tee 46
              i64.const 32
              i64.shr_u
              i64.const 16777215
              i64.and
              local.get 46
              i64.const 56
              i64.shr_u
              local.tee 47
              i64.const 24
              i64.shl
              i64.or
              i64.const 4294967295
              i64.xor
              local.tee 46
              i64.const 16
              i64.shr_u
              i64.const 255
              i64.and
              i64.const 1
              i64.add
              i64.mul
              i64.const 8
              i64.shl
              i64.const 16711680
              i64.and
              local.get 54
              local.get 46
              i64.const 24
              i64.shr_u
              i64.const 1
              i64.add
              i64.mul
              i64.const 8
              i64.shr_u
              local.get 47
              i64.add
              i64.const 24
              i64.shl
              i64.or
              local.get 21
              local.get 46
              i32.wrap_i64
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.const 1
              i32.add
              i32.mul
              i64.extend_i32_u
              i64.const 65280
              i64.and
              local.get 52
              local.get 46
              i64.const 255
              i64.and
              i64.const 1
              i64.add
              i64.mul
              i64.const 8
              i64.shr_u
              i64.or
              i64.or
              i64.const 32
              i64.shl
              i64.or
              i64.store align=4
              local.get 10
              i32.const 8
              i32.add
              local.set 10
              local.get 4
              i32.const 32
              i32.add
              local.set 4
              local.get 1
              i32.const 8
              i32.gt_s
              local.get 1
              i32.const 8
              i32.sub
              local.set 1
              br_if 1 (;@4;)
            end
          end
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 0
          local.get 17
          i32.add
          local.set 0
          local.get 14
          i32.const 1
          i32.gt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.const -16777216
      i32.ge_u
      if  ;; label = @2
        local.get 7
        local.get 4
        call $fn_1969
        local.tee 4
        i32.store offset=12
        local.get 7
        local.get 4
        i32.store offset=8
        local.get 7
        local.get 4
        i32.store offset=4
        local.get 7
        local.get 4
        i32.store
        local.get 6
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.const -4
        i32.and
        local.set 9
        loop  ;; label = @3
          local.get 6
          local.tee 14
          i32.const 1
          i32.sub
          local.set 6
          local.get 5
          local.set 1
          local.get 2
          local.set 10
          local.get 0
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 7
              i32.le_u
              if  ;; label = @6
                local.get 1
                i32.const 4
                i32.ge_u
                if  ;; label = @7
                  local.get 7
                  local.get 4
                  v128.load align=4
                  v128.store offset=48
                  local.get 7
                  local.get 10
                  i32.load align=1
                  local.tee 8
                  i32.const 16
                  i32.shr_u
                  i32.const 255
                  i32.and
                  i64.extend_i32_u
                  local.tee 47
                  i64.const 16843008
                  i64.mul
                  local.get 8
                  i32.const 24
                  i32.shr_u
                  i64.extend_i32_u
                  local.tee 46
                  i64.const 32
                  i64.shl
                  i64.or
                  local.get 46
                  i64.const 40
                  i64.shl
                  i64.or
                  local.get 46
                  i64.const 72339069014638592
                  i64.mul
                  i64.or
                  local.get 47
                  i64.or
                  i64.store offset=40
                  local.get 7
                  local.get 8
                  i32.const 8
                  i32.shr_u
                  i32.const 255
                  i32.and
                  i64.extend_i32_u
                  i64.const 72340172821233664
                  i64.mul
                  local.get 8
                  i32.const 255
                  i32.and
                  i64.extend_i32_u
                  local.tee 46
                  i64.const 24
                  i64.shl
                  i64.or
                  local.get 46
                  i64.const 16
                  i64.shl
                  i64.or
                  local.get 46
                  i64.const 8
                  i64.shl
                  i64.or
                  local.get 46
                  i64.or
                  i64.store offset=32
                  local.get 7
                  i32.const -64
                  i32.sub
                  local.get 7
                  local.get 7
                  i32.const 48
                  i32.add
                  local.get 7
                  i32.const 32
                  i32.add
                  call $fn_1966
                  local.get 4
                  local.get 7
                  v128.load offset=64
                  v128.store align=4
                  local.get 10
                  i32.const 4
                  i32.add
                  local.set 10
                  local.get 4
                  i32.const 16
                  i32.add
                  local.set 4
                  local.get 1
                  i32.const 4
                  i32.sub
                  local.set 1
                end
                local.get 1
                i32.const 2
                i32.ge_u
                if (result i32)  ;; label = @7
                  local.get 7
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=48
                  local.get 7
                  local.get 4
                  i64.load align=4
                  i64.store offset=48
                  local.get 10
                  i32.load16_u align=1
                  local.set 8
                  local.get 7
                  i64.const 0
                  i64.store offset=40
                  local.get 7
                  local.get 8
                  i32.const 8
                  i32.shr_u
                  i64.extend_i32_u
                  i64.const 72340172821233664
                  i64.mul
                  local.get 8
                  i32.const 255
                  i32.and
                  i64.extend_i32_u
                  local.tee 46
                  i64.const 16843008
                  i64.mul
                  i64.or
                  local.get 46
                  i64.or
                  i64.store offset=32
                  local.get 7
                  i32.const -64
                  i32.sub
                  local.get 7
                  local.get 7
                  i32.const 48
                  i32.add
                  local.get 7
                  i32.const 32
                  i32.add
                  call $fn_1966
                  local.get 4
                  local.get 7
                  i64.load offset=64
                  i64.store align=4
                  local.get 10
                  i32.const 2
                  i32.add
                  local.set 10
                  local.get 4
                  i32.const 8
                  i32.add
                  local.set 4
                  local.get 1
                  i32.const 2
                  i32.sub
                else
                  local.get 1
                end
                i32.eqz
                br_if 1 (;@5;)
                local.get 7
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=48
                local.get 7
                local.get 4
                i32.load
                i32.store offset=48
                local.get 7
                local.get 10
                i32.load8_u
                local.tee 1
                i32.store8 offset=47
                local.get 7
                local.get 1
                i32.store8 offset=46
                local.get 7
                local.get 1
                i32.store8 offset=45
                local.get 7
                local.get 1
                i32.store8 offset=44
                local.get 7
                local.get 1
                i32.store8 offset=43
                local.get 7
                local.get 1
                i32.store8 offset=42
                local.get 7
                local.get 1
                i32.store8 offset=41
                local.get 7
                local.get 1
                i32.store8 offset=40
                local.get 7
                local.get 1
                i32.store8 offset=39
                local.get 7
                local.get 1
                i32.store8 offset=38
                local.get 7
                local.get 1
                i32.store8 offset=37
                local.get 7
                local.get 1
                i32.store8 offset=36
                local.get 7
                local.get 1
                i32.store8 offset=35
                local.get 7
                local.get 1
                i32.store8 offset=34
                local.get 7
                local.get 1
                i32.store8 offset=33
                local.get 7
                local.get 1
                i32.store8 offset=32
                local.get 7
                i32.const -64
                i32.sub
                local.get 7
                local.get 7
                i32.const 48
                i32.add
                local.get 7
                i32.const 32
                i32.add
                call $fn_1966
                local.get 4
                local.get 7
                i32.load offset=64
                i32.store
                br 1 (;@5;)
              end
              local.get 7
              local.get 4
              v128.load align=4
              v128.store offset=48
              local.get 7
              local.get 10
              i32.load align=1
              local.tee 8
              i32.const 16
              i32.shr_u
              i32.const 255
              i32.and
              i64.extend_i32_u
              local.tee 47
              i64.const 16843008
              i64.mul
              local.get 8
              i32.const 24
              i32.shr_u
              i64.extend_i32_u
              local.tee 46
              i64.const 32
              i64.shl
              i64.or
              local.get 46
              i64.const 40
              i64.shl
              i64.or
              local.get 46
              i64.const 72339069014638592
              i64.mul
              i64.or
              local.get 47
              i64.or
              i64.store offset=40
              local.get 7
              local.get 8
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i64.extend_i32_u
              i64.const 72340172821233664
              i64.mul
              local.get 8
              i32.const 255
              i32.and
              i64.extend_i32_u
              local.tee 46
              i64.const 24
              i64.shl
              i64.or
              local.get 46
              i64.const 16
              i64.shl
              i64.or
              local.get 46
              i64.const 8
              i64.shl
              i64.or
              local.get 46
              i64.or
              i64.store offset=32
              local.get 7
              i32.const -64
              i32.sub
              local.get 7
              local.get 7
              i32.const 48
              i32.add
              local.tee 11
              local.get 7
              i32.const 32
              i32.add
              local.tee 12
              call $fn_1966
              local.get 7
              local.get 4
              v128.load offset=16 align=4
              v128.store offset=32
              local.get 7
              local.get 10
              i32.load offset=4 align=1
              local.tee 8
              i32.const 16
              i32.shr_u
              i32.const 255
              i32.and
              i64.extend_i32_u
              local.tee 47
              i64.const 16843008
              i64.mul
              local.get 8
              i32.const 24
              i32.shr_u
              i64.extend_i32_u
              local.tee 46
              i64.const 32
              i64.shl
              i64.or
              local.get 46
              i64.const 40
              i64.shl
              i64.or
              local.get 46
              i64.const 72339069014638592
              i64.mul
              i64.or
              local.get 47
              i64.or
              i64.store offset=24
              local.get 7
              local.get 8
              i32.const 8
              i32.shr_u
              i32.const 255
              i32.and
              i64.extend_i32_u
              i64.const 72340172821233664
              i64.mul
              local.get 8
              i32.const 255
              i32.and
              i64.extend_i32_u
              local.tee 46
              i64.const 24
              i64.shl
              i64.or
              local.get 46
              i64.const 16
              i64.shl
              i64.or
              local.get 46
              i64.const 8
              i64.shl
              i64.or
              local.get 46
              i64.or
              i64.store offset=16
              local.get 11
              local.get 7
              local.get 12
              local.get 7
              i32.const 16
              i32.add
              call $fn_1966
              local.get 4
              local.get 7
              v128.load offset=64
              v128.store align=4
              local.get 4
              local.get 7
              v128.load offset=48
              v128.store offset=16 align=4
              local.get 10
              i32.const 8
              i32.add
              local.set 10
              local.get 4
              i32.const 32
              i32.add
              local.set 4
              local.get 1
              i32.const 8
              i32.gt_s
              local.get 1
              i32.const 8
              i32.sub
              local.set 1
              br_if 1 (;@4;)
            end
          end
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 0
          local.get 9
          i32.add
          local.set 0
          local.get 14
          i32.const 1
          i32.gt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 7
      local.get 4
      call $fn_1969
      local.tee 4
      i32.store offset=28
      local.get 7
      local.get 4
      i32.store offset=24
      local.get 7
      local.get 4
      i32.store offset=20
      local.get 7
      local.get 4
      i32.store offset=16
      local.get 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const -4
      i32.and
      local.set 37
      loop  ;; label = @2
        local.get 6
        local.tee 14
        i32.const 1
        i32.sub
        local.set 6
        local.get 7
        i32.load8_u offset=31
        local.set 17
        local.get 7
        i32.load8_u offset=30
        local.set 18
        local.get 7
        i32.load8_u offset=29
        local.set 19
        local.get 7
        i32.load8_u offset=28
        local.set 20
        local.get 7
        i32.load8_u offset=27
        local.set 21
        local.get 7
        i32.load8_u offset=26
        local.set 22
        local.get 7
        i32.load8_u offset=25
        local.set 23
        local.get 7
        i32.load8_u offset=24
        local.set 24
        local.get 7
        i32.load8_u offset=23
        local.set 25
        local.get 7
        i32.load8_u offset=22
        local.set 26
        local.get 7
        i32.load8_u offset=21
        local.set 27
        local.get 7
        i32.load8_u offset=20
        local.set 28
        local.get 7
        i32.load8_u offset=19
        local.set 13
        local.get 7
        i32.load8_u offset=18
        local.set 34
        local.get 7
        i32.load8_u offset=17
        local.set 35
        local.get 7
        i32.load8_u offset=16
        local.set 36
        local.get 5
        local.set 10
        local.get 2
        local.set 1
        local.get 0
        local.set 4
        loop  ;; label = @3
          block  ;; label = @4
            local.get 10
            i32.const 7
            i32.le_u
            if  ;; label = @5
              local.get 10
              i32.const 4
              i32.ge_u
              if  ;; label = @6
                local.get 7
                local.get 4
                v128.load align=4
                v128.store offset=48
                local.get 7
                local.get 1
                i32.load align=1
                local.tee 8
                i32.const 16
                i32.shr_u
                i32.const 255
                i32.and
                i64.extend_i32_u
                local.tee 47
                i64.const 16843008
                i64.mul
                local.get 8
                i32.const 24
                i32.shr_u
                i64.extend_i32_u
                local.tee 46
                i64.const 32
                i64.shl
                i64.or
                local.get 46
                i64.const 40
                i64.shl
                i64.or
                local.get 46
                i64.const 72339069014638592
                i64.mul
                i64.or
                local.get 47
                i64.or
                i64.store offset=40
                local.get 7
                local.get 8
                i32.const 8
                i32.shr_u
                i32.const 255
                i32.and
                i64.extend_i32_u
                i64.const 72340172821233664
                i64.mul
                local.get 8
                i32.const 255
                i32.and
                i64.extend_i32_u
                local.tee 46
                i64.const 24
                i64.shl
                i64.or
                local.get 46
                i64.const 16
                i64.shl
                i64.or
                local.get 46
                i64.const 8
                i64.shl
                i64.or
                local.get 46
                i64.or
                i64.store offset=32
                local.get 7
                i32.const -64
                i32.sub
                local.get 7
                i32.const 16
                i32.add
                local.get 7
                i32.const 48
                i32.add
                local.get 7
                i32.const 32
                i32.add
                call $fn_3174
                local.get 4
                local.get 7
                v128.load offset=64
                v128.store align=4
                local.get 10
                i32.const 4
                i32.sub
                local.set 10
                local.get 4
                i32.const 16
                i32.add
                local.set 4
                local.get 1
                i32.const 4
                i32.add
                local.set 1
              end
              local.get 10
              i32.const 2
              i32.ge_u
              if  ;; label = @6
                local.get 7
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=48
                local.get 7
                local.get 4
                i64.load align=4
                i64.store offset=48
                local.get 1
                i32.load16_u align=1
                local.set 8
                local.get 7
                i64.const 0
                i64.store offset=40
                local.get 7
                local.get 8
                i32.const 8
                i32.shr_u
                i64.extend_i32_u
                i64.const 72340172821233664
                i64.mul
                local.get 8
                i32.const 255
                i32.and
                i64.extend_i32_u
                local.tee 46
                i64.const 16843008
                i64.mul
                i64.or
                local.get 46
                i64.or
                i64.store offset=32
                local.get 7
                i32.const -64
                i32.sub
                local.get 7
                i32.const 16
                i32.add
                local.get 7
                i32.const 48
                i32.add
                local.get 7
                i32.const 32
                i32.add
                call $fn_3174
                local.get 4
                local.get 7
                i64.load offset=64
                i64.store align=4
                local.get 10
                i32.const 2
                i32.sub
                local.set 10
                local.get 4
                i32.const 8
                i32.add
                local.set 4
                local.get 1
                i32.const 2
                i32.add
                local.set 1
              end
              local.get 10
              i32.eqz
              br_if 1 (;@4;)
              local.get 7
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=48
              local.get 7
              local.get 4
              i32.load
              i32.store offset=48
              local.get 7
              local.get 1
              i32.load8_u
              local.tee 1
              i32.store8 offset=47
              local.get 7
              local.get 1
              i32.store8 offset=46
              local.get 7
              local.get 1
              i32.store8 offset=45
              local.get 7
              local.get 1
              i32.store8 offset=44
              local.get 7
              local.get 1
              i32.store8 offset=43
              local.get 7
              local.get 1
              i32.store8 offset=42
              local.get 7
              local.get 1
              i32.store8 offset=41
              local.get 7
              local.get 1
              i32.store8 offset=40
              local.get 7
              local.get 1
              i32.store8 offset=39
              local.get 7
              local.get 1
              i32.store8 offset=38
              local.get 7
              local.get 1
              i32.store8 offset=37
              local.get 7
              local.get 1
              i32.store8 offset=36
              local.get 7
              local.get 1
              i32.store8 offset=35
              local.get 7
              local.get 1
              i32.store8 offset=34
              local.get 7
              local.get 1
              i32.store8 offset=33
              local.get 7
              local.get 1
              i32.store8 offset=32
              local.get 7
              i32.const -64
              i32.sub
              local.get 7
              i32.const 16
              i32.add
              local.get 7
              i32.const 48
              i32.add
              local.get 7
              i32.const 32
              i32.add
              call $fn_3174
              local.get 4
              local.get 7
              i32.load offset=64
              i32.store
              br 1 (;@4;)
            end
            local.get 4
            i64.load8_u offset=12
            local.set 52
            local.get 4
            i64.load8_u offset=13
            local.set 53
            local.get 4
            i64.load8_u offset=15
            local.set 54
            local.get 4
            i64.load8_u offset=14
            local.set 55
            local.get 4
            i32.load8_u offset=9
            local.set 38
            local.get 4
            i32.load8_u offset=8
            local.set 39
            local.get 4
            i32.load8_u offset=11
            local.set 40
            local.get 4
            i32.load8_u offset=10
            local.set 41
            local.get 4
            i64.load8_u offset=28
            local.set 49
            local.get 4
            i64.load8_u offset=29
            local.set 56
            local.get 4
            i64.load8_u offset=31
            local.set 50
            local.get 4
            i64.load8_u offset=30
            local.set 57
            local.get 4
            i32.load8_u offset=25
            local.set 29
            local.get 4
            i32.load8_u offset=24
            local.set 30
            local.get 4
            i32.load8_u offset=27
            local.set 42
            local.get 4
            i32.load8_u offset=26
            local.set 43
            local.get 4
            i32.load8_u
            local.set 31
            local.get 4
            i32.load8_u offset=1
            local.set 32
            local.get 4
            i32.load8_u offset=3
            local.set 15
            local.get 4
            i32.load8_u offset=2
            local.set 33
            local.get 4
            i64.load8_u offset=4
            local.set 51
            local.get 4
            i64.load8_u offset=5
            local.set 58
            local.get 4
            i32.load8_u offset=7
            local.set 44
            local.get 4
            i64.load8_u offset=6
            local.set 59
            local.get 1
            i32.load align=1
            local.set 8
            local.get 4
            local.get 4
            i32.load8_u offset=19
            local.get 1
            i32.load offset=4 align=1
            local.tee 9
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.tee 11
            local.get 13
            i32.mul
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            local.tee 12
            i32.const -1
            i32.xor
            local.tee 16
            i64.extend_i32_u
            i64.const 255
            i64.and
            i64.const 16843008
            i64.mul
            local.tee 46
            i32.wrap_i64
            i32.const 24
            i32.shr_u
            i32.const 1
            i32.add
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 12
            i32.add
            i64.extend_i32_u
            i64.const 255
            i64.and
            i64.const 24
            i64.shl
            local.get 16
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.tee 16
            local.get 4
            i32.load8_u offset=18
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 11
            local.get 34
            i32.mul
            i32.const 8
            i32.shr_u
            i32.add
            i32.const 255
            i32.and
            i64.extend_i32_u
            i64.const 16
            i64.shl
            i64.or
            local.get 4
            i32.load8_u offset=16
            local.get 46
            local.get 12
            i64.extend_i32_u
            local.get 9
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            i64.extend_i32_u
            i64.const 72340172821233664
            i64.mul
            local.tee 46
            i64.const 56
            i64.shr_u
            i32.wrap_i64
            i32.const 1
            i32.add
            local.get 25
            i32.mul
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            local.tee 12
            i64.extend_i32_u
            i64.const 1103806595072
            i64.mul
            i64.or
            local.get 12
            i32.const -1
            i32.xor
            local.tee 45
            i64.extend_i32_u
            i64.const 255
            i64.and
            local.tee 48
            i64.const 72339069014638592
            i64.mul
            i64.or
            i64.or
            i64.const 281470681743615
            i64.xor
            local.tee 47
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 11
            local.get 36
            i32.mul
            i32.const 8
            i32.shr_u
            i32.add
            i32.const 255
            i32.and
            local.get 11
            local.get 35
            i32.mul
            local.get 16
            local.get 4
            i32.load8_u offset=17
            i32.mul
            i32.const 65280
            i32.and
            i32.add
            i32.const 65280
            i32.and
            i32.or
            i64.extend_i32_u
            i64.or
            local.get 46
            i64.const 40
            i64.shr_u
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.get 27
            i32.mul
            i32.const 65280
            i32.and
            i64.extend_i32_u
            local.get 4
            i64.load8_u offset=21
            local.get 47
            i64.const 40
            i64.shr_u
            i64.const 255
            i64.and
            i64.const 1
            i64.add
            i64.mul
            i64.add
            i64.const 65280
            i64.and
            local.get 46
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.get 28
            i32.mul
            i32.const 8
            i32.shr_u
            i64.extend_i32_u
            local.get 4
            i64.load8_u offset=20
            local.get 47
            i64.const 32
            i64.shr_u
            i64.const 255
            i64.and
            i64.const 1
            i64.add
            i64.mul
            i64.const 8
            i64.shr_u
            i64.add
            i64.const 255
            i64.and
            i64.or
            local.get 4
            i32.load8_u offset=23
            local.get 45
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 12
            i32.add
            i32.const 24
            i32.shl
            i64.extend_i32_u
            local.get 46
            i64.const 48
            i64.shr_u
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.get 26
            i32.mul
            i32.const 8
            i32.shr_u
            i64.extend_i32_u
            local.get 4
            i64.load8_u offset=22
            local.get 48
            i64.const 1
            i64.add
            i64.mul
            i64.const 8
            i64.shr_u
            i64.add
            i64.const 16
            i64.shl
            i64.const 16711680
            i64.and
            i64.or
            i64.or
            i64.const 32
            i64.shl
            i64.or
            i64.store offset=16 align=4
            local.get 4
            local.get 15
            local.get 8
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.tee 11
            local.get 13
            i32.mul
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            local.tee 12
            i32.const -1
            i32.xor
            local.tee 16
            i64.extend_i32_u
            i64.const 255
            i64.and
            i64.const 16843008
            i64.mul
            local.tee 46
            i32.wrap_i64
            i32.const 24
            i32.shr_u
            i32.const 1
            i32.add
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 12
            i32.add
            i64.extend_i32_u
            i64.const 255
            i64.and
            i64.const 24
            i64.shl
            local.get 33
            local.get 16
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.tee 15
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 11
            local.get 34
            i32.mul
            i32.const 8
            i32.shr_u
            i32.add
            i32.const 255
            i32.and
            i64.extend_i32_u
            i64.const 16
            i64.shl
            i64.or
            local.get 31
            local.get 46
            local.get 12
            i64.extend_i32_u
            local.get 8
            i32.const 8
            i32.shr_u
            i32.const 255
            i32.and
            i64.extend_i32_u
            i64.const 72340172821233664
            i64.mul
            local.tee 46
            i64.const 56
            i64.shr_u
            i32.wrap_i64
            i32.const 1
            i32.add
            local.get 25
            i32.mul
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            local.tee 12
            i64.extend_i32_u
            i64.const 1103806595072
            i64.mul
            i64.or
            local.get 12
            i32.const -1
            i32.xor
            local.tee 33
            i64.extend_i32_u
            i64.const 255
            i64.and
            local.tee 48
            i64.const 72339069014638592
            i64.mul
            i64.or
            i64.or
            i64.const 281470681743615
            i64.xor
            local.tee 47
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 11
            local.get 36
            i32.mul
            i32.const 8
            i32.shr_u
            i32.add
            i32.const 255
            i32.and
            local.get 11
            local.get 35
            i32.mul
            local.get 15
            local.get 32
            i32.mul
            i32.const 65280
            i32.and
            i32.add
            i32.const 65280
            i32.and
            i32.or
            i64.extend_i32_u
            i64.or
            local.get 46
            i64.const 40
            i64.shr_u
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.get 27
            i32.mul
            i32.const 65280
            i32.and
            i64.extend_i32_u
            local.get 58
            local.get 47
            i64.const 40
            i64.shr_u
            i64.const 255
            i64.and
            i64.const 1
            i64.add
            i64.mul
            i64.add
            i64.const 65280
            i64.and
            local.get 46
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.get 28
            i32.mul
            i32.const 8
            i32.shr_u
            i64.extend_i32_u
            local.get 51
            local.get 47
            i64.const 32
            i64.shr_u
            i64.const 255
            i64.and
            i64.const 1
            i64.add
            i64.mul
            i64.const 8
            i64.shr_u
            i64.add
            i64.const 255
            i64.and
            i64.or
            local.get 44
            local.get 33
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 12
            i32.add
            i32.const 24
            i32.shl
            i64.extend_i32_u
            local.get 46
            i64.const 48
            i64.shr_u
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.get 26
            i32.mul
            i32.const 8
            i32.shr_u
            i64.extend_i32_u
            local.get 59
            local.get 48
            i64.const 1
            i64.add
            i64.mul
            i64.const 8
            i64.shr_u
            i64.add
            i64.const 16
            i64.shl
            i64.const 16711680
            i64.and
            i64.or
            i64.or
            i64.const 32
            i64.shl
            i64.or
            i64.store align=4
            local.get 4
            local.get 50
            local.get 9
            i32.const 16
            i32.shr_u
            i32.const 255
            i32.and
            local.tee 31
            i32.const 16843008
            i32.mul
            local.tee 11
            i32.const 24
            i32.shr_u
            i32.const 1
            i32.add
            local.get 21
            i32.mul
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            local.tee 12
            i32.const -1
            i32.xor
            local.tee 32
            i64.extend_i32_u
            i64.const 255
            i64.and
            i64.const 16843008
            i64.mul
            local.get 12
            i64.extend_i32_u
            i64.or
            local.get 9
            i32.const 24
            i32.shr_u
            local.tee 15
            i64.extend_i32_u
            i64.const 72339069014638592
            i64.mul
            local.tee 47
            i64.const 56
            i64.shr_u
            i32.wrap_i64
            i32.const 1
            i32.add
            local.get 17
            i32.mul
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            local.tee 9
            i32.const -1
            i32.xor
            i64.extend_i32_u
            i64.const 255
            i64.and
            local.tee 51
            i64.const 257
            i64.mul
            local.get 9
            i64.extend_i32_u
            i64.const 16842752
            i64.mul
            i64.or
            i64.const 32
            i64.shl
            i64.or
            i64.const -281474976710401
            i64.xor
            local.tee 46
            i64.const 56
            i64.shr_u
            i64.const 1
            i64.add
            i64.mul
            i32.wrap_i64
            i32.const 8
            i32.shr_u
            local.get 9
            i32.add
            i32.const 24
            i32.shl
            i64.extend_i32_u
            local.get 47
            i64.const 48
            i64.shr_u
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.get 18
            i32.mul
            i32.const 8
            i32.shr_u
            i64.extend_i32_u
            local.get 57
            local.get 46
            i64.const 48
            i64.shr_u
            i64.const 255
            i64.and
            i64.const 1
            i64.add
            i64.mul
            i64.const 8
            i64.shr_u
            i64.add
            i64.const 16
            i64.shl
            i64.const 16711680
            i64.and
            i64.or
            local.get 15
            i32.const 1
            i32.add
            local.tee 9
            local.get 19
            i32.mul
            i32.const 65280
            i32.and
            i64.extend_i32_u
            local.get 56
            local.get 51
            i64.const 1
            i64.add
            local.tee 47
            i64.mul
            i64.add
            i64.const 65280
            i64.and
            local.get 9
            local.get 20
            i32.mul
            i32.const 8
            i32.shr_u
            i64.extend_i32_u
            local.get 47
            local.get 49
            i64.mul
            i64.const 8
            i64.shr_u
            i64.add
            i64.const 255
            i64.and
            i64.or
            i64.or
            i64.const 32
            i64.shl
            local.get 42
            local.get 32
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.tee 9
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 12
            i32.add
            i64.extend_i32_u
            i64.const 255
            i64.and
            i64.const 24
            i64.shl
            local.get 9
            local.get 43
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 11
            i32.const 16
            i32.shr_u
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.get 22
            i32.mul
            i32.const 8
            i32.shr_u
            i32.add
            i32.const 255
            i32.and
            i64.extend_i32_u
            i64.const 16
            i64.shl
            i64.or
            local.get 30
            local.get 46
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 31
            i32.const 1
            i32.add
            local.get 24
            i32.mul
            i32.const 8
            i32.shr_u
            i32.add
            i32.const 255
            i32.and
            local.get 11
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            i32.const 1
            i32.add
            local.get 23
            i32.mul
            local.get 9
            local.get 29
            i32.mul
            i32.const 65280
            i32.and
            i32.add
            i32.const 65280
            i32.and
            i32.or
            i64.extend_i32_u
            i64.or
            i64.or
            i64.store offset=24 align=4
            local.get 4
            local.get 54
            local.get 8
            i32.const 16
            i32.shr_u
            i32.const 255
            i32.and
            local.tee 12
            i32.const 16843008
            i32.mul
            local.tee 9
            i32.const 24
            i32.shr_u
            i32.const 1
            i32.add
            local.get 21
            i32.mul
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            local.tee 11
            i32.const -1
            i32.xor
            local.tee 29
            i64.extend_i32_u
            i64.const 255
            i64.and
            i64.const 16843008
            i64.mul
            local.get 11
            i64.extend_i32_u
            i64.or
            local.get 8
            i32.const 24
            i32.shr_u
            local.tee 30
            i64.extend_i32_u
            i64.const 72339069014638592
            i64.mul
            local.tee 47
            i64.const 56
            i64.shr_u
            i32.wrap_i64
            i32.const 1
            i32.add
            local.get 17
            i32.mul
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            local.tee 8
            i32.const -1
            i32.xor
            i64.extend_i32_u
            i64.const 255
            i64.and
            local.tee 49
            i64.const 257
            i64.mul
            local.get 8
            i64.extend_i32_u
            i64.const 16842752
            i64.mul
            i64.or
            i64.const 32
            i64.shl
            i64.or
            i64.const -281474976710401
            i64.xor
            local.tee 46
            i64.const 56
            i64.shr_u
            i64.const 1
            i64.add
            i64.mul
            i32.wrap_i64
            i32.const 8
            i32.shr_u
            local.get 8
            i32.add
            i32.const 24
            i32.shl
            i64.extend_i32_u
            local.get 47
            i64.const 48
            i64.shr_u
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.get 18
            i32.mul
            i32.const 8
            i32.shr_u
            i64.extend_i32_u
            local.get 55
            local.get 46
            i64.const 48
            i64.shr_u
            i64.const 255
            i64.and
            i64.const 1
            i64.add
            i64.mul
            i64.const 8
            i64.shr_u
            i64.add
            i64.const 16
            i64.shl
            i64.const 16711680
            i64.and
            i64.or
            local.get 30
            i32.const 1
            i32.add
            local.tee 8
            local.get 19
            i32.mul
            i32.const 65280
            i32.and
            i64.extend_i32_u
            local.get 53
            local.get 49
            i64.const 1
            i64.add
            local.tee 47
            i64.mul
            i64.add
            i64.const 65280
            i64.and
            local.get 8
            local.get 20
            i32.mul
            i32.const 8
            i32.shr_u
            i64.extend_i32_u
            local.get 47
            local.get 52
            i64.mul
            i64.const 8
            i64.shr_u
            i64.add
            i64.const 255
            i64.and
            i64.or
            i64.or
            i64.const 32
            i64.shl
            local.get 40
            local.get 29
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.tee 8
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 11
            i32.add
            i64.extend_i32_u
            i64.const 255
            i64.and
            i64.const 24
            i64.shl
            local.get 8
            local.get 41
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 9
            i32.const 16
            i32.shr_u
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            local.get 22
            i32.mul
            i32.const 8
            i32.shr_u
            i32.add
            i32.const 255
            i32.and
            i64.extend_i32_u
            i64.const 16
            i64.shl
            i64.or
            local.get 39
            local.get 46
            i32.wrap_i64
            i32.const 255
            i32.and
            i32.const 1
            i32.add
            i32.mul
            i32.const 8
            i32.shr_u
            local.get 12
            i32.const 1
            i32.add
            local.get 24
            i32.mul
            i32.const 8
            i32.shr_u
            i32.add
            i32.const 255
            i32.and
            local.get 9
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            i32.const 1
            i32.add
            local.get 23
            i32.mul
            local.get 8
            local.get 38
            i32.mul
            i32.const 65280
            i32.and
            i32.add
            i32.const 65280
            i32.and
            i32.or
            i64.extend_i32_u
            i64.or
            i64.or
            i64.store offset=8 align=4
            local.get 1
            i32.const 8
            i32.add
            local.set 1
            local.get 4
            i32.const 32
            i32.add
            local.set 4
            local.get 10
            i32.const 8
            i32.gt_s
            local.get 10
            i32.const 8
            i32.sub
            local.set 10
            br_if 1 (;@3;)
          end
        end
        local.get 2
        local.get 3
        i32.add
        local.set 2
        local.get 0
        local.get 37
        i32.add
        local.set 0
        local.get 14
        i32.const 1
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 7
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 8495
  ;; Initial table slot: 4377
  (func $fn_8495 (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=64
    call_indirect (type 3))
  ;; Function 8496
  ;; Initial table slot: 4379
  (func $fn_8496 (type 1) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=52
    call_indirect (type 1))
  ;; Function 8497
  ;; Initial table slot: 4375
  (func $fn_8497 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 4))
  ;; Function 8498
  ;; Public source: ubrk_setText | third_party/externals/icu/source/common/ubrk.cpp | match: exact
  ;; Initial table slot: 4376
  (func $fn_8498 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.const 112
    memory.fill
    local.get 4
    i32.const 112
    i32.store offset=12
    local.get 4
    i32.const 878368812
    i32.store
    local.get 4
    local.get 1
    local.get 2
    i64.extend_i32_s
    local.get 3
    call $fn_2005
    drop
    local.get 0
    local.get 4
    local.get 3
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 4)
    local.get 4
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 8499
  ;; Initial table slot: 4378
  (func $fn_8499 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 4
      i32.load
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;) 6 (;@3;)
                    end
                    local.get 5
                    local.get 1
                    i32.const 0
                    call $fn_482
                    local.tee 1
                    i32.const 0
                    local.get 4
                    call $fn_1700
                    br 4 (;@4;)
                  end
                  local.get 5
                  local.get 1
                  i32.const 0
                  call $fn_482
                  local.tee 1
                  i32.const 1
                  local.get 4
                  call $fn_1700
                  br 3 (;@4;)
                end
                local.get 5
                local.get 1
                i32.const 0
                call $fn_482
                local.tee 1
                i32.const 2
                local.get 4
                call $fn_1700
                br 2 (;@4;)
              end
              local.get 5
              local.get 1
              i32.const 0
              call $fn_482
              local.tee 1
              i32.const 3
              local.get 4
              call $fn_1700
              br 1 (;@4;)
            end
            local.get 5
            local.get 1
            i32.const 0
            call $fn_482
            local.tee 1
            i32.const 4
            local.get 4
            call $fn_1700
          end
          local.set 0
          local.get 1
          call $fn_539
          drop
          local.get 4
          i32.load
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          i32.const 0
          local.set 0
          br 2 (;@1;)
        end
        local.get 4
        i32.const 1
        i32.store
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 7
        i32.store
        i32.const 0
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 0
      i32.const 112
      memory.fill
      local.get 5
      i32.const 112
      i32.store offset=12
      local.get 5
      i32.const 878368812
      i32.store
      local.get 5
      local.get 2
      local.get 3
      i64.extend_i32_s
      local.get 4
      call $fn_2005
      drop
      local.get 0
      local.get 5
      local.get 4
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 4)
    end
    local.get 5
    i32.const 112
    i32.add
    global.set 0
    local.get 0)

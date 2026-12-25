  ;; Function 7500
  ;; Initial table slot: 5549
  (func $fn_7500 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    local.get 0
    i32.load offset=460
    local.tee 17
    i32.load offset=20
    i32.store offset=136
    local.get 0
    i32.const 1
    local.get 17
    i32.load offset=24
    local.tee 10
    i32.const 5
    i32.shl
    local.get 0
    i32.load offset=4
    i32.load
    call_indirect (type 5)
    local.tee 12
    i64.const 133143986176
    i64.store offset=16 align=4
    local.get 12
    v128.const i32x4 0x00000000 0x0000001f 0x00000000 0x0000003f
    v128.store align=4
    local.get 0
    local.get 12
    call $fn_3030
    i32.const 1
    local.set 9
    block  ;; label = @1
      local.get 10
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 10
              local.get 9
              i32.const 1
              i32.shl
              i32.ge_s
              if  ;; label = @6
                local.get 7
                br_if 1 (;@5;)
                i32.const 0
                local.set 3
                i32.const 0
                local.set 2
                local.get 12
                local.set 1
                br 2 (;@4;)
              end
              i32.const 0
              local.set 4
              i32.const 0
              local.set 3
              i32.const 0
              local.set 2
              local.get 12
              local.set 1
              local.get 7
              i32.const 3
              i32.ge_u
              if  ;; label = @6
                local.get 9
                i32.const 2147483644
                i32.and
                local.set 8
                i32.const 0
                local.set 5
                loop  ;; label = @7
                  local.get 1
                  i32.const 96
                  i32.add
                  local.get 1
                  i32.const -64
                  i32.sub
                  local.get 1
                  i32.const 32
                  i32.add
                  local.get 1
                  local.get 3
                  local.get 1
                  i32.load offset=24
                  local.tee 3
                  local.get 2
                  i32.gt_s
                  local.tee 6
                  select
                  local.get 1
                  i32.load offset=56
                  local.tee 11
                  local.get 3
                  local.get 2
                  local.get 6
                  select
                  local.tee 2
                  i32.gt_s
                  local.tee 3
                  select
                  local.get 1
                  i32.load offset=88
                  local.tee 6
                  local.get 11
                  local.get 2
                  local.get 3
                  select
                  local.tee 2
                  i32.gt_s
                  local.tee 3
                  select
                  local.get 1
                  i32.load offset=120
                  local.tee 11
                  local.get 6
                  local.get 2
                  local.get 3
                  select
                  local.tee 2
                  i32.gt_s
                  local.tee 6
                  select
                  local.set 3
                  local.get 11
                  local.get 2
                  local.get 6
                  select
                  local.set 2
                  local.get 1
                  i32.const 128
                  i32.add
                  local.set 1
                  local.get 5
                  i32.const 4
                  i32.add
                  local.tee 5
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 9
              i32.const 3
              i32.and
              local.tee 8
              i32.eqz
              br_if 2 (;@3;)
              loop  ;; label = @6
                local.get 1
                local.get 3
                local.get 1
                i32.load offset=24
                local.tee 6
                local.get 2
                i32.gt_s
                local.tee 5
                select
                local.set 3
                local.get 6
                local.get 2
                local.get 5
                select
                local.set 2
                local.get 1
                i32.const 32
                i32.add
                local.set 1
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 9
            i32.const 2147483646
            i32.and
            local.set 8
            i32.const 0
            local.set 3
            i32.const 0
            local.set 2
            local.get 12
            local.set 1
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 2
              local.get 1
              i32.load offset=28
              local.tee 6
              i32.lt_s
              if  ;; label = @6
                local.get 1
                local.get 3
                local.get 1
                i32.load offset=24
                i32.const 0
                i32.gt_s
                local.tee 5
                select
                local.set 3
                local.get 6
                local.get 2
                local.get 5
                select
                local.set 2
              end
              local.get 2
              local.get 1
              i32.load offset=60
              local.tee 6
              i32.lt_s
              if  ;; label = @6
                local.get 1
                i32.const 32
                i32.add
                local.get 3
                local.get 1
                i32.load offset=56
                i32.const 0
                i32.gt_s
                local.tee 5
                select
                local.set 3
                local.get 6
                local.get 2
                local.get 5
                select
                local.set 2
              end
              local.get 1
              i32.const -64
              i32.sub
              local.set 1
              local.get 4
              i32.const 2
              i32.add
              local.tee 4
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 9
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=28
          local.get 2
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          local.get 1
          i32.load offset=24
          i32.const 0
          i32.gt_s
          select
          local.set 3
        end
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 12
        local.get 9
        i32.const 5
        i32.shl
        i32.add
        local.tee 1
        local.get 3
        i32.load offset=20
        local.tee 4
        i32.store offset=20
        local.get 1
        local.get 3
        v128.load align=4
        local.tee 29
        v128.store align=4
        local.get 1
        local.get 3
        i32.load offset=16
        local.tee 5
        i32.store offset=16
        local.get 0
        i32.load offset=44
        local.tee 11
        i32.const 2
        i32.shl
        local.tee 8
        i32.const 843824
        i32.add
        i32.load
        i32.const 2
        i32.shl
        i32.const 843652
        i32.add
        i32.load
        local.get 4
        local.get 5
        i32.sub
        i32.mul
        i32.const 7
        i32.shl
        local.set 6
        local.get 8
        i32.const 843744
        i32.add
        i32.load
        i32.const 2
        i32.shl
        i32.const 843652
        i32.add
        i32.load
        local.get 29
        i32x4.extract_lane 3
        local.tee 13
        local.get 29
        i32x4.extract_lane 2
        local.tee 14
        i32.sub
        i32.mul
        i32.const 6
        i32.shl
        local.set 2
        local.get 8
        i32.const 843664
        i32.add
        i32.load
        i32.const 2
        i32.shl
        i32.const 843652
        i32.add
        i32.load
        local.get 29
        i32x4.extract_lane 1
        local.tee 15
        local.get 29
        i32x4.extract_lane 0
        local.tee 16
        i32.sub
        i32.mul
        i32.const 7
        i32.shl
        local.set 8
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  i32.const 1
                  local.get 11
                  i32.shl
                  i32.const 4292
                  i32.and
                  if  ;; label = @8
                    local.get 6
                    local.get 8
                    local.get 2
                    local.get 2
                    local.get 8
                    i32.lt_s
                    select
                    i32.gt_s
                    br_if 4 (;@4;)
                    local.get 2
                    local.get 8
                    i32.ge_s
                    br 1 (;@7;)
                  end
                  local.get 8
                  local.get 6
                  local.get 2
                  local.get 2
                  local.get 6
                  i32.lt_s
                  local.tee 2
                  select
                  i32.gt_s
                  br_if 1 (;@6;)
                  i32.const 2
                  i32.const 1
                  local.get 2
                  select
                end
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 2 (;@4;) 0 (;@6;)
              end
              local.get 3
              local.get 15
              local.get 16
              i32.add
              i32.const 2
              i32.div_s
              local.tee 2
              i32.store offset=4
              local.get 1
              local.get 2
              i32.const 1
              i32.add
              i32.store
              br 2 (;@3;)
            end
            local.get 3
            local.get 13
            local.get 14
            i32.add
            i32.const 2
            i32.div_s
            local.tee 2
            i32.store offset=12
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          local.get 5
          i32.add
          i32.const 2
          i32.div_s
          local.tee 2
          i32.store offset=20
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          i32.store offset=16
        end
        local.get 0
        local.get 3
        call $fn_3030
        local.get 0
        local.get 1
        call $fn_3030
        local.get 7
        i32.const 1
        i32.add
        local.set 7
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 10
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 10
      local.set 9
    end
    i32.const 1
    local.get 9
    local.get 9
    i32.const 1
    i32.le_s
    select
    local.set 21
    local.get 0
    i32.load offset=460
    i32.load offset=28
    local.set 22
    i32.const 0
    local.set 15
    block  ;; label = @1
      loop  ;; label = @2
        local.get 12
        local.get 15
        i32.const 5
        i32.shl
        i32.add
        local.tee 1
        i32.load offset=8
        local.tee 8
        local.get 1
        i32.load offset=12
        local.tee 23
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 1
        i32.load offset=16
        local.tee 10
        local.get 1
        i32.load offset=20
        local.tee 18
        i32.gt_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=4
        local.set 24
        local.get 1
        i32.load
        local.set 11
        local.get 10
        i32x4.splat
        v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
        i32x4.add
        local.set 36
        local.get 10
        local.get 18
        local.get 10
        i32.sub
        i32.const 1
        i32.add
        local.tee 19
        i32.const -4
        i32.and
        local.tee 16
        i32.add
        local.set 6
        local.get 16
        i32.const 1
        i32.shl
        local.set 25
        i32.const 0
        local.set 5
        local.get 19
        i32.const 4
        i32.lt_u
        local.set 26
        i32.const 0
        local.set 13
        i32.const 0
        local.set 14
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 11
          i32.const 7
          i32.shl
          i32.const 64
          i32.or
          local.tee 27
          i32x4.splat
          local.set 37
          local.get 22
          local.get 11
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 28
          local.get 8
          local.set 3
          loop  ;; label = @4
            local.get 28
            local.get 3
            i32.const 6
            i32.shl
            local.tee 1
            i32.add
            local.get 10
            i32.const 1
            i32.shl
            i32.add
            local.set 7
            local.get 1
            i32.const 32
            i32.or
            local.set 20
            block  ;; label = @5
              block  ;; label = @6
                local.get 26
                if  ;; label = @7
                  local.get 7
                  local.set 2
                  local.get 10
                  local.set 1
                  br 1 (;@6;)
                end
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 4
                i32x4.replace_lane 0
                local.set 31
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 14
                i32x4.replace_lane 0
                local.set 32
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 13
                i32x4.replace_lane 0
                local.set 33
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 5
                i32x4.replace_lane 0
                local.set 30
                local.get 7
                local.get 25
                i32.add
                local.set 2
                local.get 20
                i32x4.splat
                local.set 38
                i32.const 0
                local.set 1
                local.get 36
                local.set 29
                loop  ;; label = @7
                  local.get 30
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  local.get 29
                  i32.const 7
                  i32x4.shl
                  v128.const i32x4 0x00000040 0x00000040 0x00000040 0x00000040
                  v128.or
                  local.get 7
                  local.get 1
                  i32.const 1
                  i32.shl
                  i32.add
                  v128.load64_zero align=2
                  local.tee 30
                  i32x4.extend_low_i16x8_u
                  local.tee 34
                  i32x4.mul
                  local.get 30
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i16x8.eq
                  i32x4.extend_low_i16x8_s
                  local.tee 35
                  v128.bitselect
                  i32x4.add
                  local.set 30
                  local.get 33
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  local.get 38
                  local.get 34
                  i32x4.mul
                  local.get 35
                  v128.bitselect
                  i32x4.add
                  local.set 33
                  local.get 32
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  local.get 37
                  local.get 34
                  i32x4.mul
                  local.get 35
                  v128.bitselect
                  i32x4.add
                  local.set 32
                  local.get 29
                  v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                  i32x4.add
                  local.set 29
                  local.get 31
                  local.get 34
                  i32x4.add
                  local.set 31
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 1
                  local.get 16
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 31
                local.get 31
                local.get 34
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 29
                local.get 29
                local.get 29
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                local.set 4
                local.get 32
                local.get 32
                local.get 29
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 29
                local.get 29
                local.get 29
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                local.set 14
                local.get 33
                local.get 33
                local.get 29
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 29
                local.get 29
                local.get 29
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                local.set 13
                local.get 30
                local.get 30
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
                local.get 6
                local.set 1
                local.get 16
                local.get 19
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 2
                i32.load16_u
                local.tee 7
                if  ;; label = @7
                  local.get 7
                  local.get 20
                  i32.mul
                  local.get 13
                  i32.add
                  local.set 13
                  local.get 7
                  local.get 27
                  i32.mul
                  local.get 14
                  i32.add
                  local.set 14
                  local.get 1
                  i32.const 7
                  i32.shl
                  i32.const 64
                  i32.or
                  local.get 7
                  i32.mul
                  local.get 5
                  i32.add
                  local.set 5
                  local.get 4
                  local.get 7
                  i32.add
                  local.set 4
                end
                local.get 2
                i32.const 2
                i32.add
                local.set 2
                local.get 1
                local.get 18
                i32.ne
                local.get 1
                i32.const 1
                i32.add
                local.set 1
                br_if 0 (;@6;)
              end
            end
            local.get 3
            local.get 23
            i32.ne
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            br_if 0 (;@4;)
          end
          local.get 11
          local.get 24
          i32.ne
          local.get 11
          i32.const 1
          i32.add
          local.set 11
          br_if 0 (;@3;)
        end
        local.get 15
        i32.const 1
        i32.shl
        local.tee 1
        local.get 0
        i32.load offset=136
        local.tee 2
        i32.load
        i32.add
        local.get 14
        local.get 4
        i32.const 1
        i32.shr_s
        local.tee 10
        i32.add
        local.get 4
        i32.div_s
        i32.store16
        local.get 2
        i32.load offset=4
        local.get 1
        i32.add
        local.get 10
        local.get 13
        i32.add
        local.get 4
        i32.div_s
        i32.store16
        local.get 2
        i32.load offset=8
        local.get 1
        i32.add
        local.get 5
        local.get 10
        i32.add
        local.get 4
        i32.div_s
        i32.store16
        local.get 15
        i32.const 1
        i32.add
        local.tee 15
        local.get 21
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 9
      i32.store offset=132
      local.get 0
      i32.load
      local.tee 1
      local.get 9
      i32.store offset=24
      local.get 1
      i32.const 96
      i32.store offset=20
      local.get 0
      i32.const 1
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 2)
      local.get 17
      i32.const 1
      i32.store offset=32
      return
    end
    loop  ;; label = @1
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 7501
  ;; Public source: pass2_fs_dither | match: likely
  ;; Initial table slot: 5547
  (func $fn_7501 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=460
        local.set 6
        local.get 0
        i32.load offset=112
        local.tee 14
        i32.const 12
        i32.mul
        local.set 15
        local.get 14
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=324
        local.set 16
        local.get 0
        i32.load offset=136
        local.tee 4
        i32.load offset=8
        local.set 28
        local.get 4
        i32.load offset=4
        local.set 29
        local.get 4
        i32.load
        local.set 30
        local.get 6
        i32.load offset=44
        local.set 17
        local.get 6
        i32.load offset=28
        local.set 31
        local.get 14
        i32.const 1
        i32.sub
        local.tee 32
        i32.const 6
        i32.mul
        local.set 33
        loop  ;; label = @3
          local.get 2
          local.get 18
          i32.const 2
          i32.shl
          local.tee 4
          i32.add
          i32.load
          local.set 11
          local.get 1
          local.get 4
          i32.add
          i32.load
          local.set 8
          block (result i32)  ;; label = @4
            local.get 6
            i32.load offset=40
            if  ;; label = @5
              local.get 8
              local.get 33
              i32.add
              local.set 8
              local.get 11
              local.get 32
              i32.const 1
              i32.shl
              i32.add
              local.set 11
              i32.const -3
              local.set 19
              i32.const -1
              local.set 7
              i32.const 0
              local.set 5
              local.get 6
              i32.load offset=36
              local.get 15
              i32.add
              i32.const 12
              i32.add
              br 1 (;@4;)
            end
            i32.const 3
            local.set 19
            i32.const 1
            local.set 5
            i32.const 1
            local.set 7
            local.get 6
            i32.load offset=36
          end
          local.set 4
          local.get 6
          local.get 5
          i32.store offset=40
          i32.const 0
          local.set 12
          local.get 7
          i32.const 1
          i32.shl
          local.set 34
          i32.const 0
          local.set 13
          i32.const 0
          local.set 9
          i32.const 0
          local.set 24
          i32.const 0
          local.set 25
          i32.const 0
          local.set 26
          i32.const 0
          local.set 20
          i32.const 0
          local.set 21
          local.get 14
          local.set 27
          i32.const 0
          local.set 22
          loop  ;; label = @4
            local.get 11
            local.get 31
            local.get 16
            local.get 17
            local.get 12
            local.get 4
            local.get 19
            i32.const 2
            i32.shl
            i32.add
            local.tee 7
            i32.load
            i32.add
            i32.const 8
            i32.add
            i32.const 4
            i32.shr_s
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 1
            i32.shl
            i32.add
            local.get 8
            i32.load16_s
            i32.const 1
            i32.shl
            i32.add
            i32.load16_s
            local.tee 12
            i32.const 7
            i32.shr_s
            local.tee 23
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 16
            local.get 17
            local.get 13
            local.get 7
            i32.load offset=4
            i32.add
            i32.const 8
            i32.add
            i32.const 4
            i32.shr_s
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 1
            i32.shl
            i32.add
            local.get 8
            i32.load16_s offset=2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_s
            local.tee 10
            i32.const -64
            i32.and
            i32.add
            local.get 16
            local.get 17
            local.get 9
            local.get 7
            i32.load offset=8
            i32.add
            i32.const 8
            i32.add
            i32.const 4
            i32.shr_s
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 1
            i32.shl
            i32.add
            local.get 8
            i32.load16_s offset=4
            i32.const 1
            i32.shl
            i32.add
            i32.load16_s
            local.tee 13
            i32.const 7
            i32.shr_s
            local.tee 9
            i32.const 1
            i32.shl
            i32.add
            local.tee 35
            i32.load16_u
            local.tee 5
            if (result i32)  ;; label = @5
              local.get 5
            else
              local.get 0
              local.get 23
              local.get 10
              i32.const 6
              i32.shr_s
              local.get 9
              call $fn_4439
              local.get 35
              i32.load16_u
            end
            i32.const 1
            i32.sub
            local.tee 5
            i32.store16
            local.get 30
            local.get 5
            i32.const 1
            i32.shl
            local.tee 5
            i32.add
            i32.load16_s
            local.set 9
            local.get 5
            local.get 29
            i32.add
            i32.load16_s
            local.set 23
            local.get 4
            local.get 13
            local.get 5
            local.get 28
            i32.add
            i32.load16_s
            i32.sub
            local.tee 5
            i32.const 3
            i32.mul
            local.get 22
            i32.add
            i32.store offset=8
            local.get 4
            local.get 10
            local.get 23
            i32.sub
            local.tee 10
            i32.const 3
            i32.mul
            local.get 21
            i32.add
            i32.store offset=4
            local.get 4
            local.get 12
            local.get 9
            i32.sub
            local.tee 4
            i32.const 3
            i32.mul
            local.get 20
            i32.add
            i32.store
            local.get 11
            local.get 34
            i32.add
            local.set 11
            local.get 8
            local.get 19
            i32.const 1
            i32.shl
            i32.add
            local.set 8
            local.get 5
            i32.const 7
            i32.mul
            local.set 9
            local.get 10
            i32.const 7
            i32.mul
            local.set 13
            local.get 4
            i32.const 7
            i32.mul
            local.set 12
            local.get 5
            i32.const 5
            i32.mul
            local.get 26
            i32.add
            local.set 22
            local.get 10
            i32.const 5
            i32.mul
            local.get 25
            i32.add
            local.set 21
            local.get 4
            i32.const 5
            i32.mul
            local.get 24
            i32.add
            local.set 20
            local.get 4
            local.set 24
            local.get 10
            local.set 25
            local.get 5
            local.set 26
            local.get 7
            local.set 4
            local.get 27
            i32.const 1
            i32.sub
            local.tee 27
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 20
          i32.store
          local.get 4
          local.get 22
          i32.store offset=8
          local.get 4
          local.get 21
          i32.store offset=4
          local.get 18
          i32.const 1
          i32.add
          local.tee 18
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      return
    end
    local.get 6
    i32.load offset=40
    local.set 0
    local.get 3
    i32.const 1
    i32.ne
    if  ;; label = @1
      local.get 6
      i32.load offset=36
      local.tee 1
      local.get 1
      local.get 15
      i32.add
      i32.const 12
      i32.add
      local.tee 4
      local.get 0
      select
      local.set 2
      local.get 4
      local.get 1
      local.get 0
      select
      local.set 1
      local.get 3
      i32.const 2147483646
      i32.and
      local.set 4
      loop  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 1
        i64.const 0
        i64.store align=4
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i64.const 0
        i64.store align=4
        local.get 7
        i32.const 2
        i32.add
        local.tee 7
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 0
      i32.const 0
      i32.ne
      local.set 0
    end
    local.get 6
    local.get 3
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      local.get 6
      i32.load offset=36
      local.tee 1
      local.get 15
      i32.add
      i32.const 12
      i32.add
      local.get 1
      local.get 0
      select
      local.tee 1
      i32.const 0
      i32.store offset=8
      local.get 1
      i64.const 0
      i64.store align=4
      local.get 0
      i32.eqz
    else
      local.get 0
    end
    i32.store offset=40)
  ;; Function 7502
  ;; Public source: pass2_no_dither | match: likely
  ;; Initial table slot: 5546
  (func $fn_7502 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=460
      i32.load offset=28
      local.set 10
      loop  ;; label = @2
        local.get 2
        local.get 6
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        i32.load
        local.set 7
        local.get 1
        local.get 5
        i32.add
        i32.load
        local.set 4
        local.get 9
        local.set 5
        loop  ;; label = @3
          local.get 10
          local.get 4
          i32.load16_s
          i32.const 7
          i32.shr_s
          local.tee 11
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 4
          i32.load16_s offset=2
          local.tee 12
          i32.const -64
          i32.and
          i32.add
          local.get 4
          i32.load16_s offset=4
          i32.const 7
          i32.shr_s
          local.tee 13
          i32.const 1
          i32.shl
          i32.add
          local.tee 14
          i32.load16_u
          local.tee 8
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 11
            local.get 12
            i32.const 6
            i32.shr_s
            local.get 13
            call $fn_4439
            local.get 14
            i32.load16_u
            local.set 8
          end
          local.get 4
          i32.const 6
          i32.add
          local.set 4
          local.get 7
          local.get 8
          i32.const 1
          i32.sub
          i32.store16
          local.get 7
          i32.const 2
          i32.add
          local.set 7
          local.get 5
          i32.const 1
          i32.sub
          local.tee 5
          br_if 0 (;@3;)
        end
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7503
  ;; Initial table slot: 5545
  (func $fn_7503 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=460
    local.tee 5
    i32.load offset=28
    local.set 2
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 5
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=88
            i32.eqz
            if  ;; label = @5
              local.get 1
              br_if 2 (;@3;)
              i32.const 5546
              br 1 (;@4;)
            end
            local.get 0
            i32.const 2
            i32.store offset=88
            local.get 1
            br_if 1 (;@3;)
            i32.const 5547
          end
          i32.store offset=8
          local.get 5
          i32.const 5548
          i32.store offset=12
          i32.const 1
          local.set 1
          block  ;; label = @4
            local.get 0
            i32.load offset=132
            local.tee 4
            i32.const 0
            i32.le_s
            if (result i32)  ;; label = @5
              i32.const 56
            else
              local.get 4
              i32.const 4097
              i32.lt_u
              br_if 1 (;@4;)
              i32.const 4096
              local.set 1
              i32.const 57
            end
            local.set 4
            local.get 0
            i32.load
            local.tee 3
            local.get 1
            i32.store offset=24
            local.get 3
            local.get 4
            i32.store offset=20
            local.get 0
            local.get 0
            i32.load
            i32.load
            call_indirect (type 0)
          end
          local.get 0
          i32.load offset=88
          i32.const 2
          i32.ne
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=112
          i32.const 12
          i32.mul
          i32.const 24
          i32.add
          local.set 1
          local.get 5
          i32.load offset=36
          local.tee 4
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 0
            i32.const 1
            local.get 1
            local.get 0
            i32.load offset=4
            i32.load offset=4
            call_indirect (type 5)
            local.tee 4
            i32.store offset=36
          end
          local.get 1
          if  ;; label = @4
            local.get 4
            i32.const 0
            local.get 1
            memory.fill
          end
          i32.const 40
          local.set 8
          local.get 5
          i32.load offset=44
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=460
            local.get 0
            i32.const 1
            i32.const 32764
            local.get 0
            i32.load offset=4
            i32.load
            call_indirect (type 5)
            i32.const 16380
            i32.add
            local.tee 3
            i32.store offset=44
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 3
              local.get 1
              i32.const 2
              i32.shl
              local.tee 0
              i32.add
              local.get 1
              i32.store
              local.get 3
              local.get 0
              i32.sub
              i32.const 0
              local.get 1
              i32.sub
              i32.store
              local.get 3
              local.get 1
              i32.const 1
              i32.or
              local.tee 0
              i32.const 2
              i32.shl
              local.tee 4
              i32.add
              local.get 0
              i32.store
              local.get 3
              local.get 4
              i32.sub
              i32.const 0
              local.get 0
              i32.sub
              i32.store
              local.get 3
              local.get 1
              i32.const 2
              i32.or
              local.tee 0
              i32.const 2
              i32.shl
              local.tee 4
              i32.add
              local.get 0
              i32.store
              local.get 3
              local.get 4
              i32.sub
              i32.const 0
              local.get 0
              i32.sub
              i32.store
              local.get 3
              local.get 1
              i32.const 3
              i32.or
              local.tee 0
              i32.const 2
              i32.shl
              local.tee 4
              i32.add
              local.get 0
              i32.store
              local.get 3
              local.get 4
              i32.sub
              i32.const 0
              local.get 0
              i32.sub
              i32.store
              i32.const 256
              local.set 4
              local.get 1
              i32.const 4
              i32.add
              local.tee 1
              i32.const 256
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 256
            local.set 1
            loop  ;; label = @5
              local.get 3
              local.get 1
              i32.const 2
              i32.shl
              local.tee 6
              i32.add
              local.get 4
              local.tee 0
              i32.store
              local.get 3
              local.get 6
              i32.sub
              i32.const 0
              local.get 0
              i32.sub
              local.tee 4
              i32.store
              local.get 3
              local.get 6
              i32.const 4
              i32.or
              local.tee 6
              i32.add
              local.get 0
              i32.store
              local.get 3
              local.get 6
              i32.sub
              local.get 4
              i32.store
              local.get 0
              i32.const 1
              i32.add
              local.set 4
              local.get 1
              i32.const 2
              i32.add
              local.tee 1
              i32.const 768
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            i32.const -1
            i32.xor
            local.set 0
            i32.const 768
            local.set 6
            loop  ;; label = @5
              local.get 3
              local.get 6
              i32.const 2
              i32.shl
              local.tee 1
              i32.add
              local.get 4
              i32.store
              local.get 3
              local.get 1
              i32.sub
              local.get 0
              i32.store
              local.get 3
              local.get 1
              i32.const 4
              i32.or
              local.tee 7
              i32.add
              local.get 4
              i32.store
              local.get 3
              local.get 7
              i32.sub
              local.get 0
              i32.store
              local.get 3
              local.get 1
              i32.const 8
              i32.or
              local.tee 7
              i32.add
              local.get 4
              i32.store
              local.get 3
              local.get 7
              i32.sub
              local.get 0
              i32.store
              local.get 3
              local.get 1
              i32.const 12
              i32.or
              local.tee 1
              i32.add
              local.get 4
              i32.store
              local.get 3
              local.get 1
              i32.sub
              local.get 0
              i32.store
              local.get 6
              i32.const 4
              i32.add
              local.tee 6
              i32.const 4096
              i32.ne
              br_if 0 (;@5;)
            end
          end
          i32.const 0
          br 1 (;@2;)
        end
        local.get 5
        i32.const 5549
        i32.store offset=12
        local.get 5
        i32.const 5550
        i32.store offset=8
        i32.const 32
        local.set 8
        i32.const 1
      end
      local.set 0
      local.get 5
      local.get 8
      i32.add
      local.get 0
      i32.store
    end
    local.get 5
    i32.load offset=32
    if  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=4
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=8
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=12
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=16
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=20
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=24
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=28
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=32
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=36
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=40
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=44
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=48
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=52
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=56
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=60
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=64
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=68
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=72
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=76
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=80
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=84
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=88
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=92
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=96
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=100
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=104
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=108
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=112
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=116
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=120
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=124
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 5
      i32.const 0
      i32.store offset=32
    end)
  ;; Function 7504
  ;; Initial table slot: 5543
  (func $fn_7504 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=460
      i32.load offset=28
      local.set 7
      loop  ;; label = @2
        local.get 1
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 0
        local.get 6
        local.set 2
        loop  ;; label = @3
          local.get 7
          local.get 0
          i32.load8_u
          i32.const 1
          i32.shr_u
          i32.const 124
          i32.and
          i32.add
          i32.load
          local.get 0
          i32.load8_u offset=1
          i32.const 4
          i32.shl
          i32.const 4032
          i32.and
          i32.add
          local.get 0
          i32.load8_u offset=2
          i32.const 2
          i32.shr_u
          i32.const 62
          i32.and
          i32.add
          local.tee 4
          local.get 4
          i32.load16_u
          local.tee 4
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 4
          local.get 4
          i32.const 65535
          i32.and
          i32.ne
          select
          i32.store16
          local.get 0
          i32.const 3
          i32.add
          local.set 0
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          br_if 0 (;@3;)
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7505
  ;; Initial table slot: 5542
  (func $fn_7505 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    local.get 0
    i32.load offset=460
    local.tee 17
    i32.load offset=20
    i32.store offset=136
    local.get 0
    i32.const 1
    local.get 17
    i32.load offset=24
    local.tee 11
    i32.const 5
    i32.shl
    local.get 0
    i32.load offset=4
    i32.load
    call_indirect (type 5)
    local.tee 12
    i64.const 133143986176
    i64.store offset=16 align=4
    local.get 12
    v128.const i32x4 0x00000000 0x0000001f 0x00000000 0x0000003f
    v128.store align=4
    local.get 0
    local.get 12
    call $fn_3031
    i32.const 1
    local.set 9
    block  ;; label = @1
      local.get 11
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 11
              local.get 9
              i32.const 1
              i32.shl
              i32.ge_s
              if  ;; label = @6
                local.get 7
                br_if 1 (;@5;)
                i32.const 0
                local.set 3
                i32.const 0
                local.set 2
                local.get 12
                local.set 1
                br 2 (;@4;)
              end
              i32.const 0
              local.set 4
              i32.const 0
              local.set 3
              i32.const 0
              local.set 2
              local.get 12
              local.set 1
              local.get 7
              i32.const 3
              i32.ge_u
              if  ;; label = @6
                local.get 9
                i32.const 2147483644
                i32.and
                local.set 8
                i32.const 0
                local.set 5
                loop  ;; label = @7
                  local.get 1
                  i32.const 96
                  i32.add
                  local.get 1
                  i32.const -64
                  i32.sub
                  local.get 1
                  i32.const 32
                  i32.add
                  local.get 1
                  local.get 3
                  local.get 1
                  i32.load offset=24
                  local.tee 3
                  local.get 2
                  i32.gt_s
                  local.tee 6
                  select
                  local.get 1
                  i32.load offset=56
                  local.tee 10
                  local.get 3
                  local.get 2
                  local.get 6
                  select
                  local.tee 2
                  i32.gt_s
                  local.tee 3
                  select
                  local.get 1
                  i32.load offset=88
                  local.tee 6
                  local.get 10
                  local.get 2
                  local.get 3
                  select
                  local.tee 2
                  i32.gt_s
                  local.tee 3
                  select
                  local.get 1
                  i32.load offset=120
                  local.tee 10
                  local.get 6
                  local.get 2
                  local.get 3
                  select
                  local.tee 2
                  i32.gt_s
                  local.tee 6
                  select
                  local.set 3
                  local.get 10
                  local.get 2
                  local.get 6
                  select
                  local.set 2
                  local.get 1
                  i32.const 128
                  i32.add
                  local.set 1
                  local.get 5
                  i32.const 4
                  i32.add
                  local.tee 5
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 9
              i32.const 3
              i32.and
              local.tee 8
              i32.eqz
              br_if 2 (;@3;)
              loop  ;; label = @6
                local.get 1
                local.get 3
                local.get 1
                i32.load offset=24
                local.tee 6
                local.get 2
                i32.gt_s
                local.tee 5
                select
                local.set 3
                local.get 6
                local.get 2
                local.get 5
                select
                local.set 2
                local.get 1
                i32.const 32
                i32.add
                local.set 1
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
              br 2 (;@3;)
            end
            local.get 9
            i32.const 2147483646
            i32.and
            local.set 8
            i32.const 0
            local.set 3
            i32.const 0
            local.set 2
            local.get 12
            local.set 1
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 2
              local.get 1
              i32.load offset=28
              local.tee 6
              i32.lt_s
              if  ;; label = @6
                local.get 1
                local.get 3
                local.get 1
                i32.load offset=24
                i32.const 0
                i32.gt_s
                local.tee 5
                select
                local.set 3
                local.get 6
                local.get 2
                local.get 5
                select
                local.set 2
              end
              local.get 2
              local.get 1
              i32.load offset=60
              local.tee 6
              i32.lt_s
              if  ;; label = @6
                local.get 1
                i32.const 32
                i32.add
                local.get 3
                local.get 1
                i32.load offset=56
                i32.const 0
                i32.gt_s
                local.tee 5
                select
                local.set 3
                local.get 6
                local.get 2
                local.get 5
                select
                local.set 2
              end
              local.get 1
              i32.const -64
              i32.sub
              local.set 1
              local.get 4
              i32.const 2
              i32.add
              local.tee 4
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 9
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=28
          local.get 2
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          local.get 1
          i32.load offset=24
          i32.const 0
          i32.gt_s
          select
          local.set 3
        end
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 12
        local.get 9
        i32.const 5
        i32.shl
        i32.add
        local.tee 1
        local.get 3
        i32.load offset=20
        local.tee 4
        i32.store offset=20
        local.get 1
        local.get 3
        v128.load align=4
        local.tee 28
        v128.store align=4
        local.get 1
        local.get 3
        i32.load offset=16
        local.tee 5
        i32.store offset=16
        local.get 0
        i32.load offset=44
        local.tee 10
        i32.const 2
        i32.shl
        local.tee 8
        i32.const 843584
        i32.add
        i32.load
        i32.const 2
        i32.shl
        i32.const 843412
        i32.add
        i32.load
        local.get 4
        local.get 5
        i32.sub
        i32.mul
        i32.const 3
        i32.shl
        local.set 6
        local.get 8
        i32.const 843504
        i32.add
        i32.load
        i32.const 2
        i32.shl
        i32.const 843412
        i32.add
        i32.load
        local.get 28
        i32x4.extract_lane 3
        local.tee 13
        local.get 28
        i32x4.extract_lane 2
        local.tee 14
        i32.sub
        i32.mul
        i32.const 2
        i32.shl
        local.set 2
        local.get 8
        i32.const 843424
        i32.add
        i32.load
        i32.const 2
        i32.shl
        i32.const 843412
        i32.add
        i32.load
        local.get 28
        i32x4.extract_lane 1
        local.tee 15
        local.get 28
        i32x4.extract_lane 0
        local.tee 16
        i32.sub
        i32.mul
        i32.const 3
        i32.shl
        local.set 8
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  i32.const 1
                  local.get 10
                  i32.shl
                  i32.const 4292
                  i32.and
                  if  ;; label = @8
                    local.get 6
                    local.get 8
                    local.get 2
                    local.get 2
                    local.get 8
                    i32.lt_s
                    select
                    i32.gt_s
                    br_if 4 (;@4;)
                    local.get 2
                    local.get 8
                    i32.ge_s
                    br 1 (;@7;)
                  end
                  local.get 8
                  local.get 6
                  local.get 2
                  local.get 2
                  local.get 6
                  i32.lt_s
                  local.tee 2
                  select
                  i32.gt_s
                  br_if 1 (;@6;)
                  i32.const 2
                  i32.const 1
                  local.get 2
                  select
                end
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 2 (;@4;) 0 (;@6;)
              end
              local.get 3
              local.get 15
              local.get 16
              i32.add
              i32.const 2
              i32.div_s
              local.tee 2
              i32.store offset=4
              local.get 1
              local.get 2
              i32.const 1
              i32.add
              i32.store
              br 2 (;@3;)
            end
            local.get 3
            local.get 13
            local.get 14
            i32.add
            i32.const 2
            i32.div_s
            local.tee 2
            i32.store offset=12
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          local.get 5
          i32.add
          i32.const 2
          i32.div_s
          local.tee 2
          i32.store offset=20
          local.get 1
          local.get 2
          i32.const 1
          i32.add
          i32.store offset=16
        end
        local.get 0
        local.get 3
        call $fn_3031
        local.get 0
        local.get 1
        call $fn_3031
        local.get 7
        i32.const 1
        i32.add
        local.set 7
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 11
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 11
      local.set 9
    end
    i32.const 1
    local.get 9
    local.get 9
    i32.const 1
    i32.le_s
    select
    local.set 21
    i32.const 0
    local.set 10
    block  ;; label = @1
      loop  ;; label = @2
        local.get 12
        local.get 10
        i32.const 5
        i32.shl
        i32.add
        local.tee 1
        i32.load offset=8
        local.tee 8
        local.get 1
        i32.load offset=12
        local.tee 22
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 1
        i32.load offset=16
        local.tee 11
        local.get 1
        i32.load offset=20
        local.tee 18
        i32.gt_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=4
        local.set 23
        local.get 1
        i32.load
        local.set 13
        local.get 0
        i32.load offset=460
        i32.load offset=28
        local.set 24
        local.get 11
        i32x4.splat
        v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
        i32x4.add
        local.set 35
        local.get 11
        local.get 18
        local.get 11
        i32.sub
        i32.const 1
        i32.add
        local.tee 19
        i32.const -4
        i32.and
        local.tee 16
        i32.add
        local.set 6
        local.get 16
        i32.const 1
        i32.shl
        local.set 25
        i32.const 0
        local.set 5
        i32.const 0
        local.set 14
        i32.const 0
        local.set 15
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 13
          i32.const 3
          i32.shl
          i32.const 4
          i32.or
          local.tee 26
          i32x4.splat
          local.set 36
          local.get 24
          local.get 13
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 27
          local.get 8
          local.set 3
          loop  ;; label = @4
            local.get 27
            local.get 3
            i32.const 6
            i32.shl
            i32.add
            local.get 11
            i32.const 1
            i32.shl
            i32.add
            local.set 7
            local.get 3
            i32.const 2
            i32.shl
            i32.const 2
            i32.or
            local.set 20
            block  ;; label = @5
              block  ;; label = @6
                local.get 19
                i32.const 4
                i32.lt_u
                if  ;; label = @7
                  local.get 7
                  local.set 2
                  local.get 11
                  local.set 1
                  br 1 (;@6;)
                end
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 4
                i32x4.replace_lane 0
                local.set 30
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 15
                i32x4.replace_lane 0
                local.set 31
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 14
                i32x4.replace_lane 0
                local.set 32
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 5
                i32x4.replace_lane 0
                local.set 29
                local.get 7
                local.get 25
                i32.add
                local.set 2
                local.get 20
                i32x4.splat
                local.set 37
                i32.const 0
                local.set 1
                local.get 35
                local.set 28
                loop  ;; label = @7
                  local.get 29
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  local.get 28
                  i32.const 3
                  i32x4.shl
                  v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                  v128.or
                  local.get 7
                  local.get 1
                  i32.const 1
                  i32.shl
                  i32.add
                  v128.load64_zero align=2
                  local.tee 29
                  i32x4.extend_low_i16x8_u
                  local.tee 33
                  i32x4.mul
                  local.get 29
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i16x8.eq
                  i32x4.extend_low_i16x8_s
                  local.tee 34
                  v128.bitselect
                  i32x4.add
                  local.set 29
                  local.get 32
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  local.get 37
                  local.get 33
                  i32x4.mul
                  local.get 34
                  v128.bitselect
                  i32x4.add
                  local.set 32
                  local.get 31
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  local.get 36
                  local.get 33
                  i32x4.mul
                  local.get 34
                  v128.bitselect
                  i32x4.add
                  local.set 31
                  local.get 28
                  v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
                  i32x4.add
                  local.set 28
                  local.get 30
                  local.get 33
                  i32x4.add
                  local.set 30
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 1
                  local.get 16
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 30
                local.get 30
                local.get 33
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 28
                local.get 28
                local.get 28
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                local.set 4
                local.get 31
                local.get 31
                local.get 28
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 28
                local.get 28
                local.get 28
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                local.set 15
                local.get 32
                local.get 32
                local.get 28
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 28
                local.get 28
                local.get 28
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                local.set 14
                local.get 29
                local.get 29
                local.get 28
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 28
                local.get 28
                local.get 28
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                local.set 5
                local.get 6
                local.set 1
                local.get 16
                local.get 19
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 2
                i32.load16_u
                local.tee 7
                if  ;; label = @7
                  local.get 7
                  local.get 20
                  i32.mul
                  local.get 14
                  i32.add
                  local.set 14
                  local.get 7
                  local.get 26
                  i32.mul
                  local.get 15
                  i32.add
                  local.set 15
                  local.get 1
                  i32.const 3
                  i32.shl
                  i32.const 4
                  i32.or
                  local.get 7
                  i32.mul
                  local.get 5
                  i32.add
                  local.set 5
                  local.get 4
                  local.get 7
                  i32.add
                  local.set 4
                end
                local.get 2
                i32.const 2
                i32.add
                local.set 2
                local.get 1
                local.get 18
                i32.ne
                local.get 1
                i32.const 1
                i32.add
                local.set 1
                br_if 0 (;@6;)
              end
            end
            local.get 3
            local.get 22
            i32.ne
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            br_if 0 (;@4;)
          end
          local.get 13
          local.get 23
          i32.ne
          local.get 13
          i32.const 1
          i32.add
          local.set 13
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=136
        i32.load
        local.get 10
        i32.add
        local.get 15
        local.get 4
        i32.const 1
        i32.shr_s
        local.tee 1
        i32.add
        local.get 4
        i32.div_s
        i32.store8
        local.get 0
        i32.load offset=136
        i32.load offset=4
        local.get 10
        i32.add
        local.get 1
        local.get 14
        i32.add
        local.get 4
        i32.div_s
        i32.store8
        local.get 0
        i32.load offset=136
        i32.load offset=8
        local.get 10
        i32.add
        local.get 1
        local.get 5
        i32.add
        local.get 4
        i32.div_s
        i32.store8
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 21
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 9
      i32.store offset=132
      local.get 0
      i32.load
      local.tee 1
      local.get 9
      i32.store offset=24
      local.get 1
      i32.const 96
      i32.store offset=20
      local.get 0
      i32.const 1
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 2)
      local.get 17
      i32.const 1
      i32.store offset=32
      return
    end
    loop  ;; label = @1
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 7506
  ;; Public source: pass2_fs_dither | third_party/externals/libjpeg-turbo/src/jquant2.c | match: exact
  ;; Initial table slot: 5540
  (func $fn_7506 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=460
        local.set 5
        local.get 0
        i32.load offset=112
        local.tee 14
        i32.const 6
        i32.mul
        local.set 15
        local.get 14
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=324
        local.set 16
        local.get 0
        i32.load offset=136
        local.tee 4
        i32.load offset=8
        local.set 29
        local.get 4
        i32.load offset=4
        local.set 30
        local.get 4
        i32.load
        local.set 31
        local.get 5
        i32.load offset=44
        local.set 17
        local.get 5
        i32.load offset=28
        local.set 32
        local.get 14
        i32.const 1
        i32.sub
        local.tee 33
        i32.const 3
        i32.mul
        local.set 34
        loop  ;; label = @3
          local.get 2
          local.get 18
          i32.const 2
          i32.shl
          local.tee 4
          i32.add
          i32.load
          local.set 10
          local.get 1
          local.get 4
          i32.add
          i32.load
          local.set 8
          block (result i32)  ;; label = @4
            local.get 5
            i32.load offset=40
            if  ;; label = @5
              local.get 10
              local.get 33
              i32.add
              local.set 10
              local.get 8
              local.get 34
              i32.add
              local.set 8
              i32.const -3
              local.set 19
              i32.const -1
              local.set 24
              i32.const 0
              local.set 6
              local.get 5
              i32.load offset=36
              local.get 15
              i32.add
              i32.const 6
              i32.add
              br 1 (;@4;)
            end
            i32.const 3
            local.set 19
            i32.const 1
            local.set 6
            i32.const 1
            local.set 24
            local.get 5
            i32.load offset=36
          end
          local.set 4
          local.get 5
          local.get 6
          i32.store offset=40
          i32.const 0
          local.set 11
          i32.const 0
          local.set 12
          i32.const 0
          local.set 13
          i32.const 0
          local.set 25
          i32.const 0
          local.set 26
          i32.const 0
          local.set 27
          i32.const 0
          local.set 20
          i32.const 0
          local.set 21
          local.get 14
          local.set 28
          i32.const 0
          local.set 22
          loop  ;; label = @4
            local.get 10
            local.get 32
            local.get 8
            i32.load8_u
            local.get 16
            local.get 17
            local.get 11
            local.get 4
            local.get 19
            i32.const 1
            i32.shl
            i32.add
            local.tee 6
            i32.load16_s
            i32.add
            i32.const 8
            i32.add
            i32.const 4
            i32.shr_s
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.add
            i32.add
            i32.load8_u
            local.tee 11
            i32.const 3
            i32.shr_u
            local.tee 9
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 8
            i32.load8_u offset=1
            local.get 16
            local.get 17
            local.get 12
            local.get 6
            i32.load16_s offset=2
            i32.add
            i32.const 8
            i32.add
            i32.const 4
            i32.shr_s
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.add
            i32.add
            i32.load8_u
            local.tee 12
            i32.const 2
            i32.shr_u
            local.tee 23
            i32.const 6
            i32.shl
            i32.add
            local.get 8
            i32.load8_u offset=2
            local.get 16
            local.get 17
            local.get 13
            local.get 6
            i32.load16_s offset=4
            i32.add
            i32.const 8
            i32.add
            i32.const 4
            i32.shr_s
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.add
            i32.add
            i32.load8_u
            local.tee 13
            i32.const 3
            i32.shr_u
            local.tee 35
            i32.const 1
            i32.shl
            i32.add
            local.tee 36
            i32.load16_u
            local.tee 7
            if (result i32)  ;; label = @5
              local.get 7
            else
              local.get 0
              local.get 9
              local.get 23
              local.get 35
              call $fn_4440
              local.get 36
              i32.load16_u
            end
            i32.const 1
            i32.sub
            local.tee 7
            i32.store8
            local.get 7
            local.get 31
            i32.add
            i32.load8_u
            local.set 23
            local.get 7
            local.get 30
            i32.add
            i32.load8_u
            local.set 9
            local.get 4
            local.get 13
            local.get 7
            local.get 29
            i32.add
            i32.load8_u
            i32.sub
            local.tee 7
            i32.const 3
            i32.mul
            local.get 22
            i32.add
            i32.store16 offset=4
            local.get 4
            local.get 12
            local.get 9
            i32.sub
            local.tee 9
            i32.const 3
            i32.mul
            local.get 21
            i32.add
            i32.store16 offset=2
            local.get 4
            local.get 11
            local.get 23
            i32.sub
            local.tee 4
            i32.const 3
            i32.mul
            local.get 20
            i32.add
            i32.store16
            local.get 10
            local.get 24
            i32.add
            local.set 10
            local.get 8
            local.get 19
            i32.add
            local.set 8
            local.get 7
            i32.const 7
            i32.mul
            local.set 13
            local.get 9
            i32.const 7
            i32.mul
            local.set 12
            local.get 4
            i32.const 7
            i32.mul
            local.set 11
            local.get 7
            i32.const 5
            i32.mul
            local.get 27
            i32.add
            local.set 22
            local.get 9
            i32.const 5
            i32.mul
            local.get 26
            i32.add
            local.set 21
            local.get 4
            i32.const 5
            i32.mul
            local.get 25
            i32.add
            local.set 20
            local.get 4
            local.set 25
            local.get 9
            local.set 26
            local.get 7
            local.set 27
            local.get 6
            local.set 4
            local.get 28
            i32.const 1
            i32.sub
            local.tee 28
            br_if 0 (;@4;)
          end
          local.get 4
          local.get 20
          i32.store16
          local.get 4
          local.get 22
          i32.store16 offset=4
          local.get 4
          local.get 21
          i32.store16 offset=2
          local.get 18
          i32.const 1
          i32.add
          local.tee 18
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      return
    end
    local.get 5
    i32.load offset=40
    local.set 0
    local.get 3
    i32.const 1
    i32.ne
    if  ;; label = @1
      local.get 5
      i32.load offset=36
      local.tee 1
      local.get 1
      local.get 15
      i32.add
      i32.const 6
      i32.add
      local.tee 4
      local.get 0
      select
      local.set 2
      local.get 4
      local.get 1
      local.get 0
      select
      local.set 1
      local.get 3
      i32.const 2147483646
      i32.and
      local.set 4
      loop  ;; label = @2
        local.get 1
        i32.const 0
        i32.store16 offset=4
        local.get 1
        i32.const 0
        i32.store align=2
        local.get 2
        i32.const 0
        i32.store16 offset=4
        local.get 2
        i32.const 0
        i32.store align=2
        local.get 6
        i32.const 2
        i32.add
        local.tee 6
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 0
      i32.const 0
      i32.ne
      local.set 0
    end
    local.get 5
    local.get 3
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      local.get 5
      i32.load offset=36
      local.tee 1
      local.get 15
      i32.add
      i32.const 6
      i32.add
      local.get 1
      local.get 0
      select
      local.tee 1
      i32.const 0
      i32.store16 offset=4
      local.get 1
      i32.const 0
      i32.store align=2
      local.get 0
      i32.eqz
    else
      local.get 0
    end
    i32.store offset=40)
  ;; Function 7507
  ;; Public source: pass2_no_dither | third_party/externals/libjpeg-turbo/src/jquant2.c | match: exact
  ;; Initial table slot: 5539
  (func $fn_7507 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.tee 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=460
      i32.load offset=28
      local.set 10
      loop  ;; label = @2
        local.get 2
        local.get 6
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        i32.load
        local.set 7
        local.get 1
        local.get 5
        i32.add
        i32.load
        local.set 4
        local.get 9
        local.set 5
        loop  ;; label = @3
          local.get 10
          local.get 4
          i32.load8_u
          i32.const 3
          i32.shr_u
          local.tee 11
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 4
          i32.load8_u offset=1
          i32.const 2
          i32.shr_u
          local.tee 12
          i32.const 6
          i32.shl
          i32.add
          local.get 4
          i32.load8_u offset=2
          i32.const 3
          i32.shr_u
          local.tee 13
          i32.const 1
          i32.shl
          i32.add
          local.tee 14
          i32.load16_u
          local.tee 8
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 11
            local.get 12
            local.get 13
            call $fn_4440
            local.get 14
            i32.load8_u
            local.set 8
          end
          local.get 4
          i32.const 3
          i32.add
          local.set 4
          local.get 7
          local.get 8
          i32.const 1
          i32.sub
          i32.store8
          local.get 7
          i32.const 1
          i32.add
          local.set 7
          local.get 5
          i32.const 1
          i32.sub
          local.tee 5
          br_if 0 (;@3;)
        end
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7508
  ;; Public source: portable::gather_1010102(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 358
  (func $fn_7508 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.tee 2
    local.get 1
    v128.load32_splat offset=4
    local.get 1
    v128.load32_splat offset=12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 1
    i32.load8_u offset=80
    i32x4.splat
    local.tee 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 1
    v128.load32_splat offset=8
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 4
    v128.const i32x4 0x000003ff 0x000003ff 0x000003ff 0x000003ff
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3a802008 0x3a802008 0x3a802008 0x3a802008
    f32x4.mul
    local.get 4
    i32.const 10
    i32x4.shr_u
    v128.const i32x4 0x000003ff 0x000003ff 0x000003ff 0x000003ff
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3a802008 0x3a802008 0x3a802008 0x3a802008
    f32x4.mul
    local.get 4
    i32.const 20
    i32x4.shr_u
    v128.const i32x4 0x000003ff 0x000003ff 0x000003ff 0x000003ff
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3a802008 0x3a802008 0x3a802008 0x3a802008
    f32x4.mul
    local.get 4
    i32.const 30
    i32x4.shr_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3eaaaaab 0x3eaaaaab 0x3eaaaaab 0x3eaaaaab
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7509
  ;; Initial table slot: 5538
  (func $fn_7509 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=460
    local.tee 3
    i32.load offset=28
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=88
            i32.eqz
            if  ;; label = @5
              local.get 1
              br_if 2 (;@3;)
              i32.const 5539
              br 1 (;@4;)
            end
            local.get 0
            i32.const 2
            i32.store offset=88
            local.get 1
            br_if 1 (;@3;)
            i32.const 5540
          end
          i32.store offset=4
          local.get 3
          i32.const 5541
          i32.store offset=12
          i32.const 1
          local.set 1
          block  ;; label = @4
            local.get 0
            i32.load offset=132
            local.tee 4
            i32.const 0
            i32.le_s
            if (result i32)  ;; label = @5
              i32.const 56
            else
              local.get 4
              i32.const 257
              i32.lt_u
              br_if 1 (;@4;)
              i32.const 256
              local.set 1
              i32.const 57
            end
            local.set 4
            local.get 0
            i32.load
            local.tee 5
            local.get 1
            i32.store offset=24
            local.get 5
            local.get 4
            i32.store offset=20
            local.get 0
            local.get 0
            i32.load
            i32.load
            call_indirect (type 0)
          end
          local.get 0
          i32.load offset=88
          i32.const 2
          i32.ne
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=112
          i32.const 6
          i32.mul
          i32.const 12
          i32.add
          local.set 1
          local.get 3
          i32.load offset=36
          local.tee 4
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 0
            i32.const 1
            local.get 1
            local.get 0
            i32.load offset=4
            i32.load offset=4
            call_indirect (type 5)
            local.tee 4
            i32.store offset=36
          end
          local.get 1
          if  ;; label = @4
            local.get 4
            i32.const 0
            local.get 1
            memory.fill
          end
          i32.const 0
          local.set 1
          i32.const 40
          local.set 4
          local.get 3
          i32.load offset=44
          br_if 1 (;@2;)
          local.get 0
          call $fn_4441
          br 1 (;@2;)
        end
        local.get 3
        i32.const 5542
        i32.store offset=12
        local.get 3
        i32.const 5543
        i32.store offset=4
        i32.const 1
        local.set 1
        i32.const 32
        local.set 4
      end
      local.get 3
      local.get 4
      i32.add
      local.get 1
      i32.store
    end
    local.get 3
    i32.load offset=32
    if  ;; label = @1
      local.get 2
      i32.load
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=4
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=8
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=12
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=16
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=20
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=24
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=28
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=32
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=36
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=40
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=44
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=48
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=52
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=56
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=60
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=64
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=68
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=72
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=76
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=80
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=84
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=88
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=92
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=96
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=100
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=104
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=108
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=112
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=116
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=120
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 2
      i32.load offset=124
      i32.const 0
      i32.const 4096
      memory.fill
      local.get 3
      i32.const 0
      i32.store offset=32
    end)
  ;; Function 7510
  ;; Public source: quantize_fs_dither | match: likely
  ;; Initial table slot: 5536
  (func $fn_7510 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.tee 7
      i32.const 1
      i32.shl
      local.set 9
      local.get 0
      i32.load offset=460
      local.set 6
      local.get 0
      i32.load offset=120
      local.tee 5
      i32.const 0
      i32.le_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 0
          local.get 9
          if  ;; label = @4
            local.get 0
            i32.const 0
            local.get 9
            memory.fill
          end
          local.get 6
          local.get 6
          i32.load offset=88
          i32.eqz
          i32.store offset=88
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 3
          i32.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 6
      i32.const 72
      i32.add
      local.set 10
      local.get 7
      if  ;; label = @2
        local.get 0
        i32.load offset=324
        local.set 21
        i32.const 0
        local.get 5
        i32.sub
        local.set 22
        local.get 7
        i32.const 1
        i32.sub
        local.tee 0
        i32.const 1
        i32.shl
        local.set 23
        local.get 0
        local.get 5
        i32.mul
        i32.const 1
        i32.shl
        local.set 24
        loop  ;; label = @3
          local.get 2
          local.get 19
          i32.const 2
          i32.shl
          local.tee 0
          i32.add
          local.tee 4
          i32.load
          local.set 11
          local.get 9
          if  ;; label = @4
            local.get 11
            i32.const 0
            local.get 9
            memory.fill
          end
          local.get 4
          i32.load
          local.tee 15
          local.get 23
          i32.add
          local.set 16
          local.get 0
          local.get 1
          i32.add
          i32.load
          local.set 25
          local.get 6
          i32.load offset=20
          local.set 26
          local.get 6
          i32.load offset=28
          local.set 27
          local.get 6
          i32.load offset=88
          local.set 20
          i32.const 0
          local.set 12
          loop  ;; label = @4
            local.get 25
            local.get 12
            i32.const 1
            i32.shl
            i32.add
            local.set 13
            local.get 26
            local.get 12
            i32.const 2
            i32.shl
            local.tee 0
            i32.add
            i32.load
            local.set 28
            local.get 0
            local.get 27
            i32.add
            i32.load
            local.set 29
            i32.const 0
            local.set 8
            block (result i32)  ;; label = @5
              local.get 20
              if  ;; label = @6
                local.get 0
                local.get 10
                i32.add
                i32.load
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                i32.const 4
                i32.add
                local.set 0
                local.get 13
                local.get 24
                i32.add
                local.set 13
                i32.const -1
                local.set 17
                local.get 16
                local.set 4
                local.get 22
                br 1 (;@5;)
              end
              local.get 10
              local.get 12
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 0
              i32.const 1
              local.set 17
              local.get 15
              local.set 4
              local.get 5
            end
            i32.const 1
            i32.shl
            local.set 30
            i32.const 0
            local.set 11
            local.get 7
            local.set 14
            i32.const 0
            local.set 18
            loop  ;; label = @5
              local.get 4
              local.get 29
              local.get 21
              local.get 8
              local.get 0
              local.get 17
              i32.const 2
              i32.shl
              i32.add
              local.tee 31
              i32.load
              i32.add
              i32.const 8
              i32.add
              i32.const 4
              i32.shr_s
              i32.const 1
              i32.shl
              i32.add
              local.get 13
              i32.load16_s
              i32.const 1
              i32.shl
              i32.add
              i32.load16_s
              local.tee 8
              i32.const 1
              i32.shl
              i32.add
              i32.load16_s
              local.tee 32
              local.get 4
              i32.load16_u
              i32.add
              i32.store16
              local.get 0
              local.get 8
              local.get 28
              local.get 32
              i32.const 1
              i32.shl
              i32.add
              i32.load16_s
              i32.sub
              local.tee 0
              i32.const 3
              i32.mul
              local.get 18
              i32.add
              i32.store
              local.get 0
              i32.const 7
              i32.mul
              local.set 8
              local.get 0
              i32.const 5
              i32.mul
              local.get 11
              i32.add
              local.set 18
              local.get 4
              local.get 17
              i32.const 1
              i32.shl
              i32.add
              local.set 4
              local.get 13
              local.get 30
              i32.add
              local.set 13
              local.get 0
              local.set 11
              local.get 31
              local.set 0
              local.get 14
              i32.const 1
              i32.sub
              local.tee 14
              br_if 0 (;@5;)
            end
            local.get 0
            local.get 18
            i32.store
            local.get 12
            i32.const 1
            i32.add
            local.tee 12
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 20
          i32.eqz
          i32.store offset=88
          local.get 19
          i32.const 1
          i32.add
          local.tee 19
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 5
      i32.const 2147483644
      i32.and
      local.set 0
      local.get 5
      i32.const 4
      i32.lt_u
      local.set 7
      loop  ;; label = @2
        local.get 2
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 1
        local.get 9
        if  ;; label = @3
          local.get 1
          i32.const 0
          local.get 9
          memory.fill
        end
        block  ;; label = @3
          local.get 6
          i32.load offset=88
          local.tee 11
          if  ;; label = @4
            i32.const 0
            local.set 4
            local.get 7
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 10
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                local.tee 1
                i32.load offset=12
                local.get 1
                i32.load offset=8
                local.get 1
                i32.load offset=4
                local.get 1
                i32.load
                i32.const 0
                i32.store offset=4
                i32.const 0
                i32.store offset=4
                i32.const 0
                i32.store offset=4
                i32.const 0
                i32.store offset=4
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 0
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              local.tee 4
              local.get 5
              i32.eq
              br_if 2 (;@3;)
            end
            loop  ;; label = @5
              local.get 10
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.const 0
              i32.store offset=4
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          i32.const 0
          local.set 4
          local.get 7
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 10
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              v128.load align=4
              local.tee 33
              i32x4.extract_lane 0
              i32.const 0
              i32.store
              local.get 33
              i32x4.extract_lane 1
              i32.const 0
              i32.store
              local.get 33
              i32x4.extract_lane 2
              i32.const 0
              i32.store
              local.get 33
              i32x4.extract_lane 3
              i32.const 0
              i32.store
              local.get 4
              i32.const 4
              i32.add
              local.tee 4
              local.get 0
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            local.tee 4
            local.get 5
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 10
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 0
            i32.store
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        local.get 11
        i32.eqz
        i32.store offset=88
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7511
  ;; Public source: quantize_ord_dither | match: likely
  ;; Initial table slot: 5535
  (func $fn_7511 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.tee 8
      i32.const 1
      i32.shl
      local.set 6
      local.get 0
      i32.load offset=460
      local.set 4
      local.get 0
      i32.load offset=120
      local.tee 13
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 1
          local.get 6
          if  ;; label = @4
            local.get 1
            i32.const 0
            local.get 6
            memory.fill
          end
          local.get 4
          local.get 4
          i32.load offset=52
          i32.const 1
          i32.add
          i32.const 15
          i32.and
          i32.store offset=52
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 8
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 1
          local.get 6
          if  ;; label = @4
            local.get 1
            i32.const 0
            local.get 6
            memory.fill
          end
          local.get 4
          local.get 4
          i32.load offset=52
          i32.const 1
          i32.add
          i32.const 15
          i32.and
          i32.store offset=52
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.const 56
      i32.add
      local.set 16
      local.get 8
      i32.const -2
      i32.and
      local.set 17
      local.get 8
      i32.const 1
      i32.and
      local.set 18
      loop  ;; label = @2
        local.get 2
        local.get 14
        i32.const 2
        i32.shl
        local.tee 0
        i32.add
        local.tee 10
        i32.load
        local.set 5
        local.get 6
        if  ;; label = @3
          local.get 5
          i32.const 0
          local.get 6
          memory.fill
        end
        local.get 10
        i32.load
        local.set 10
        local.get 0
        local.get 1
        i32.add
        i32.load
        local.set 19
        local.get 4
        i32.load offset=28
        local.set 20
        local.get 4
        i32.load offset=52
        local.tee 21
        i32.const 6
        i32.shl
        local.set 22
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 16
          local.get 9
          i32.const 2
          i32.shl
          local.tee 0
          i32.add
          i32.load
          local.get 22
          i32.add
          local.set 11
          local.get 19
          local.get 9
          i32.const 1
          i32.shl
          i32.add
          local.set 7
          local.get 0
          local.get 20
          i32.add
          i32.load
          local.set 12
          i32.const 0
          local.set 5
          local.get 10
          local.set 0
          i32.const 0
          local.set 15
          local.get 8
          i32.const 1
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              local.get 0
              local.get 0
              i32.load16_u
              local.get 12
              local.get 11
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.const 1
              i32.shl
              i32.add
              local.get 7
              i32.load16_s
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.add
              i32.store16
              local.get 0
              local.get 0
              i32.load16_u offset=2
              local.get 12
              local.get 11
              local.get 5
              i32.const 1
              i32.add
              i32.const 15
              i32.and
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.const 1
              i32.shl
              i32.add
              local.get 7
              local.get 13
              i32.const 1
              i32.shl
              local.tee 23
              i32.add
              local.tee 7
              i32.load16_s
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.add
              i32.store16 offset=2
              local.get 7
              local.get 23
              i32.add
              local.set 7
              local.get 0
              i32.const 4
              i32.add
              local.set 0
              local.get 5
              i32.const 2
              i32.add
              i32.const 15
              i32.and
              local.set 5
              local.get 15
              i32.const 2
              i32.add
              local.tee 15
              local.get 17
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 18
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load16_u
            local.get 12
            local.get 11
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 1
            i32.shl
            i32.add
            local.get 7
            i32.load16_s
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.add
            i32.store16
          end
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 21
        i32.const 1
        i32.add
        i32.const 15
        i32.and
        i32.store offset=52
        local.get 14
        i32.const 1
        i32.add
        local.tee 14
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7512
  ;; Public source: quantize3_ord_dither | match: likely
  ;; Initial table slot: 5534
  (func $fn_7512 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=460
      local.tee 5
      i32.load offset=52
      local.set 4
      local.get 0
      i32.load offset=112
      local.tee 11
      if  ;; label = @2
        local.get 5
        i32.load offset=28
        local.tee 0
        i32.load offset=8
        local.set 12
        local.get 0
        i32.load offset=4
        local.set 13
        local.get 0
        i32.load
        local.set 14
        local.get 5
        i32.load offset=64
        local.set 15
        local.get 5
        i32.load offset=60
        local.set 16
        local.get 5
        i32.load offset=56
        local.set 17
        loop  ;; label = @3
          local.get 15
          local.get 4
          i32.const 6
          i32.shl
          local.tee 0
          i32.add
          local.set 18
          local.get 0
          local.get 16
          i32.add
          local.set 19
          local.get 0
          local.get 17
          i32.add
          local.set 20
          local.get 2
          local.get 6
          i32.const 2
          i32.shl
          local.tee 0
          i32.add
          i32.load
          local.set 7
          local.get 0
          local.get 1
          i32.add
          i32.load
          local.set 0
          i32.const 0
          local.set 8
          local.get 11
          local.set 9
          loop  ;; label = @4
            local.get 7
            local.get 13
            local.get 19
            local.get 8
            i32.const 2
            i32.shl
            local.tee 10
            i32.add
            i32.load
            i32.const 1
            i32.shl
            i32.add
            local.get 0
            i32.load16_s offset=2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.get 14
            local.get 10
            local.get 20
            i32.add
            i32.load
            i32.const 1
            i32.shl
            i32.add
            local.get 0
            i32.load16_s
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.add
            local.get 12
            local.get 10
            local.get 18
            i32.add
            i32.load
            i32.const 1
            i32.shl
            i32.add
            local.get 0
            i32.load16_s offset=4
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.add
            i32.store16
            local.get 7
            i32.const 2
            i32.add
            local.set 7
            local.get 0
            i32.const 6
            i32.add
            local.set 0
            local.get 8
            i32.const 1
            i32.add
            i32.const 15
            i32.and
            local.set 8
            local.get 9
            i32.const 1
            i32.sub
            local.tee 9
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 4
          i32.const 1
          i32.add
          i32.const 15
          i32.and
          local.tee 4
          i32.store offset=52
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 3
      i32.const 8
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 15
        i32.and
        local.set 4
        local.get 3
        i32.const 2147483640
        i32.and
        local.set 1
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 4
          i32.const 8
          i32.xor
          local.set 4
          local.get 0
          i32.const 8
          i32.add
          local.tee 0
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 7
      i32.and
      local.tee 1
      if  ;; label = @2
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
          i32.const 15
          i32.and
          local.set 4
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 4
      i32.store offset=52
    end)
  ;; Function 7513
  ;; Public source: color_quantize | match: likely
  ;; Initial table slot: 5533
  (func $fn_7513 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=120
      local.tee 7
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 8
        i32.const 1
        i32.shl
        local.set 0
        local.get 3
        i32.const 1
        i32.sub
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.add
          local.set 9
          local.get 2
          i32.const 8
          i32.add
          local.set 10
          local.get 2
          i32.const 4
          i32.add
          local.set 5
          local.get 3
          i32.const 2147483644
          i32.and
          local.set 7
          i32.const 0
          local.set 8
          loop  ;; label = @4
            local.get 4
            i32.const 2
            i32.shl
            local.set 1
            local.get 0
            i32.eqz
            local.tee 6
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 2
              i32.add
              i32.load
              i32.const 0
              local.get 0
              memory.fill
            end
            local.get 6
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 5
              i32.add
              i32.load
              i32.const 0
              local.get 0
              memory.fill
            end
            local.get 6
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 10
              i32.add
              i32.load
              i32.const 0
              local.get 0
              memory.fill
            end
            local.get 6
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 9
              i32.add
              i32.load
              i32.const 0
              local.get 0
              memory.fill
            end
            local.get 4
            i32.const 4
            i32.add
            local.set 4
            local.get 8
            i32.const 4
            i32.add
            local.tee 8
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 3
        i32.and
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 0
          if  ;; label = @4
            local.get 2
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 0
            local.get 0
            memory.fill
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=460
      i32.load offset=28
      local.set 13
      local.get 7
      i32.const 1
      i32.shl
      local.set 14
      local.get 7
      i32.const 2147483644
      i32.and
      local.tee 9
      i32.const 1
      i32.shl
      local.set 15
      local.get 7
      i32.const 4
      i32.lt_u
      local.set 16
      loop  ;; label = @2
        local.get 2
        local.get 11
        i32.const 2
        i32.shl
        local.tee 0
        i32.add
        i32.load
        local.set 12
        local.get 0
        local.get 1
        i32.add
        i32.load
        local.set 6
        local.get 8
        local.set 10
        loop  ;; label = @3
          i32.const 0
          local.set 5
          i32.const 0
          local.set 4
          local.get 6
          local.set 0
          block  ;; label = @4
            local.get 16
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 15
              i32.add
              local.set 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.set 17
              loop  ;; label = @6
                local.get 17
                local.get 13
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                local.tee 5
                i32.load offset=12
                local.get 6
                local.get 4
                i32.const 1
                i32.shl
                i32.add
                v128.load16x4_s align=2
                local.tee 18
                i32x4.extract_lane 3
                i32.const 1
                i32.shl
                i32.add
                local.get 5
                i32.load offset=8
                local.get 18
                i32x4.extract_lane 2
                i32.const 1
                i32.shl
                i32.add
                local.get 5
                i32.load offset=4
                local.get 18
                i32x4.extract_lane 1
                i32.const 1
                i32.shl
                i32.add
                local.get 5
                i32.load
                local.get 18
                i32x4.extract_lane 0
                i32.const 1
                i32.shl
                i32.add
                v128.load16_splat
                v128.load16_lane 1
                v128.load16_lane 2
                v128.load16_lane 3
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.set 17
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 17
              local.get 17
              local.get 18
              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
              i32x4.add
              local.tee 17
              local.get 17
              local.get 17
              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
              i32x4.add
              i32x4.extract_lane 0
              local.set 5
              local.get 9
              local.tee 4
              local.get 7
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 5
              local.get 13
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 0
              i32.load16_s
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.add
              local.set 5
              local.get 0
              i32.const 2
              i32.add
              local.set 0
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 12
          local.get 5
          i32.store16
          local.get 12
          i32.const 2
          i32.add
          local.set 12
          local.get 6
          local.get 14
          i32.add
          local.set 6
          local.get 10
          i32.const 1
          i32.sub
          local.tee 10
          br_if 0 (;@3;)
        end
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7514
  ;; Public source: color_quantize3 | match: likely
  ;; Initial table slot: 5532
  (func $fn_7514 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=460
      i32.load offset=28
      local.tee 0
      i32.load offset=8
      local.set 6
      local.get 0
      i32.load offset=4
      local.set 7
      local.get 0
      i32.load
      local.set 8
      local.get 5
      i32.const 1
      i32.sub
      local.set 11
      local.get 5
      i32.const 1
      i32.and
      local.set 12
      loop  ;; label = @2
        local.get 2
        local.get 9
        i32.const 2
        i32.shl
        local.tee 0
        i32.add
        i32.load
        local.set 4
        local.get 0
        local.get 1
        i32.add
        i32.load
        local.set 0
        local.get 12
        if (result i32)  ;; label = @3
          local.get 4
          local.get 6
          local.get 0
          i32.load16_s offset=4
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.get 7
          local.get 0
          i32.load16_s offset=2
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.get 8
          local.get 0
          i32.load16_s
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          i32.add
          i32.add
          i32.store16
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 0
          i32.const 6
          i32.add
          local.set 0
          local.get 11
        else
          local.get 5
        end
        local.set 10
        local.get 5
        i32.const 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 6
            local.get 0
            i32.load16_s offset=4
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.get 7
            local.get 0
            i32.load16_s offset=2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.get 8
            local.get 0
            i32.load16_s
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.add
            i32.add
            i32.store16
            local.get 4
            local.get 6
            local.get 0
            i32.load16_s offset=10
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.get 7
            local.get 0
            i32.load16_s offset=8
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.get 8
            local.get 0
            i32.load16_s offset=6
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            i32.add
            i32.add
            i32.store16 offset=2
            local.get 4
            i32.const 4
            i32.add
            local.set 4
            local.get 0
            i32.const 12
            i32.add
            local.set 0
            local.get 10
            i32.const 2
            i32.sub
            local.tee 10
            br_if 0 (;@4;)
          end
        end
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7515
  ;; Initial table slot: 5531
  (func $fn_7515 (type 2) (param i32 i32)
    (local v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=460
    local.tee 1
    i32.load offset=20
    i32.store offset=136
    local.get 0
    local.get 1
    i32.load offset=24
    i32.store offset=132
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=88
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 3 (;@2;)
            end
            local.get 0
            i32.load offset=120
            i32.const 3
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.const 5532
              i32.store offset=8
              return
            end
            local.get 1
            i32.const 5533
            i32.store offset=8
            return
          end
          local.get 0
          i32.load offset=120
          local.set 4
          local.get 1
          i32.const 0
          i32.store offset=52
          local.get 1
          i32.const 5534
          i32.const 5535
          local.get 4
          i32.const 3
          i32.eq
          select
          i32.store offset=8
          local.get 1
          i32.load offset=32
          i32.eqz
          if  ;; label = @4
            local.get 0
            call $fn_4443
          end
          local.get 1
          i32.load offset=56
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=120
          local.tee 5
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=460
          local.tee 1
          i32.const 56
          i32.add
          local.set 12
          local.get 1
          i32.const 36
          i32.add
          local.set 13
          loop  ;; label = @4
            local.get 13
            local.get 6
            i32.const 2
            i32.shl
            local.tee 14
            i32.add
            i32.load
            local.set 7
            i32.const 0
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.eqz
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 13
                  local.get 1
                  i32.const 2
                  i32.shl
                  local.tee 4
                  i32.add
                  i32.load
                  local.get 7
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 6
                    i32.ne
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 4
                local.get 12
                i32.add
                i32.load
                local.tee 4
                br_if 1 (;@5;)
              end
              local.get 7
              i32.const 9
              i32.shl
              i32.const 512
              i32.sub
              i32x4.splat
              local.set 3
              i32.const 0
              local.set 1
              local.get 0
              i32.const 1
              i32.const 1024
              local.get 0
              i32.load offset=4
              i32.load
              call_indirect (type 5)
              local.set 4
              loop  ;; label = @6
                local.get 4
                local.get 1
                i32.const 6
                i32.shl
                i32.add
                local.tee 5
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                local.get 1
                i32.const 4
                i32.shl
                i32.const 842928
                i32.add
                local.tee 7
                v128.load32_zero offset=12
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32.const 1
                i32x4.shl
                i32x4.sub
                v128.const i32x4 0x00000fff 0x00000fff 0x00000fff 0x00000fff
                i32x4.mul
                local.tee 2
                i32x4.extract_lane 0
                local.get 3
                i32x4.extract_lane 0
                local.tee 8
                i32.div_s
                i32x4.splat
                local.get 2
                i32x4.extract_lane 1
                local.get 3
                i32x4.extract_lane 1
                local.tee 9
                i32.div_s
                i32x4.replace_lane 1
                local.get 2
                i32x4.extract_lane 2
                local.get 3
                i32x4.extract_lane 2
                local.tee 10
                i32.div_s
                i32x4.replace_lane 2
                local.get 2
                i32x4.extract_lane 3
                local.get 3
                i32x4.extract_lane 3
                local.tee 11
                i32.div_s
                i32x4.replace_lane 3
                v128.store offset=48 align=4
                local.get 5
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                local.get 7
                v128.load64_zero offset=8
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32.const 1
                i32x4.shl
                i32x4.sub
                v128.const i32x4 0x00000fff 0x00000fff 0x00000fff 0x00000fff
                i32x4.mul
                local.tee 2
                i32x4.extract_lane 0
                local.get 8
                i32.div_s
                i32x4.splat
                local.get 2
                i32x4.extract_lane 1
                local.get 9
                i32.div_s
                i32x4.replace_lane 1
                local.get 2
                i32x4.extract_lane 2
                local.get 10
                i32.div_s
                i32x4.replace_lane 2
                local.get 2
                i32x4.extract_lane 3
                local.get 11
                i32.div_s
                i32x4.replace_lane 3
                v128.store offset=32 align=4
                local.get 5
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                local.get 7
                v128.load32_zero offset=4
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32.const 1
                i32x4.shl
                i32x4.sub
                v128.const i32x4 0x00000fff 0x00000fff 0x00000fff 0x00000fff
                i32x4.mul
                local.tee 2
                i32x4.extract_lane 0
                local.get 8
                i32.div_s
                i32x4.splat
                local.get 2
                i32x4.extract_lane 1
                local.get 9
                i32.div_s
                i32x4.replace_lane 1
                local.get 2
                i32x4.extract_lane 2
                local.get 10
                i32.div_s
                i32x4.replace_lane 2
                local.get 2
                i32x4.extract_lane 3
                local.get 11
                i32.div_s
                i32x4.replace_lane 3
                v128.store offset=16 align=4
                local.get 5
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                local.get 7
                v128.load
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32.const 1
                i32x4.shl
                i32x4.sub
                v128.const i32x4 0x00000fff 0x00000fff 0x00000fff 0x00000fff
                i32x4.mul
                local.tee 2
                i32x4.extract_lane 0
                local.get 8
                i32.div_s
                i32x4.splat
                local.get 2
                i32x4.extract_lane 1
                local.get 9
                i32.div_s
                i32x4.replace_lane 1
                local.get 2
                i32x4.extract_lane 2
                local.get 10
                i32.div_s
                i32x4.replace_lane 2
                local.get 2
                i32x4.extract_lane 3
                local.get 11
                i32.div_s
                i32x4.replace_lane 3
                v128.store align=4
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                i32.const 16
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              i32.load offset=120
              local.set 5
            end
            local.get 12
            local.get 14
            i32.add
            local.get 4
            i32.store
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 5
            i32.lt_s
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 1
        i32.const 0
        i32.store offset=88
        local.get 1
        i32.const 5536
        i32.store offset=8
        local.get 1
        i32.const 72
        i32.add
        local.set 6
        block  ;; label = @3
          local.get 1
          i32.load offset=72
          if  ;; label = @4
            local.get 0
            i32.load offset=120
            local.set 4
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=120
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=112
          i32.const 2
          i32.shl
          i32.const 8
          i32.add
          local.set 5
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 6
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.get 0
            i32.const 1
            local.get 5
            local.get 0
            i32.load offset=4
            i32.load offset=4
            call_indirect (type 5)
            i32.store
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=120
            local.tee 4
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=112
        i32.const 2
        i32.shl
        i32.const 8
        i32.add
        local.set 4
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 5
          local.get 4
          if  ;; label = @4
            local.get 5
            i32.const 0
            local.get 4
            memory.fill
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=120
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.tee 1
      i32.const 48
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end)
  ;; Function 7516
  ;; Public source: portable::store_1010102(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 357
  (func $fn_7516 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x447fc000 0x447fc000 0x447fc000 0x447fc000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x447fc000 0x447fc000 0x447fc000 0x447fc000
    local.get 12
    v128.const i32x4 0x447fc000 0x447fc000 0x447fc000 0x447fc000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 10
    i32x4.shl
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    v128.const i32x4 0x447fc000 0x447fc000 0x447fc000 0x447fc000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x447fc000 0x447fc000 0x447fc000 0x447fc000
    local.get 12
    v128.const i32x4 0x447fc000 0x447fc000 0x447fc000 0x447fc000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 6
    v128.const i32x4 0x447fc000 0x447fc000 0x447fc000 0x447fc000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x447fc000 0x447fc000 0x447fc000 0x447fc000
    local.get 12
    v128.const i32x4 0x447fc000 0x447fc000 0x447fc000 0x447fc000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 20
    i32x4.shl
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
    local.get 12
    v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 30
    i32x4.shl
    v128.or
    v128.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7517
  ;; Public source: quantize_fs_dither | third_party/externals/libjpeg-turbo/src/jquant1.c | match: exact
  ;; Initial table slot: 5528
  (func $fn_7517 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.set 5
      local.get 0
      i32.load offset=460
      local.set 6
      local.get 0
      i32.load offset=120
      local.tee 7
      i32.const 0
      i32.le_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 0
          local.get 5
          if  ;; label = @4
            local.get 0
            i32.const 0
            local.get 5
            memory.fill
          end
          local.get 6
          local.get 6
          i32.load offset=88
          i32.eqz
          i32.store offset=88
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 3
          i32.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 6
      i32.const 72
      i32.add
      local.set 11
      local.get 5
      if  ;; label = @2
        local.get 0
        i32.load offset=324
        local.set 18
        i32.const 0
        local.get 7
        i32.sub
        local.set 19
        local.get 5
        i32.const 1
        i32.sub
        local.tee 20
        local.get 7
        i32.mul
        local.set 21
        loop  ;; label = @3
          local.get 2
          local.get 17
          i32.const 2
          i32.shl
          local.tee 0
          i32.add
          local.tee 22
          i32.load
          local.set 4
          local.get 5
          if  ;; label = @4
            local.get 4
            i32.const 0
            local.get 5
            memory.fill
          end
          local.get 0
          local.get 1
          i32.add
          local.set 23
          i32.const 0
          local.set 8
          loop  ;; label = @4
            local.get 23
            i32.load
            local.get 8
            i32.add
            local.set 9
            local.get 22
            i32.load
            local.set 4
            block (result i32)  ;; label = @5
              local.get 6
              i32.load offset=88
              if  ;; label = @6
                local.get 11
                local.get 8
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 5
                i32.const 1
                i32.shl
                i32.add
                i32.const 2
                i32.add
                local.set 0
                local.get 4
                local.get 20
                i32.add
                local.set 4
                local.get 9
                local.get 21
                i32.add
                local.set 9
                i32.const -1
                local.set 14
                local.get 19
                br 1 (;@5;)
              end
              local.get 11
              local.get 8
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 0
              i32.const 1
              local.set 14
              local.get 7
            end
            local.set 24
            local.get 8
            i32.const 2
            i32.shl
            local.tee 10
            local.get 6
            i32.load offset=20
            i32.add
            i32.load
            local.set 25
            local.get 6
            i32.load offset=28
            local.get 10
            i32.add
            i32.load
            local.set 26
            i32.const 0
            local.set 12
            local.get 14
            i32.const 1
            i32.shl
            local.set 27
            i32.const 0
            local.set 10
            local.get 5
            local.set 13
            i32.const 0
            local.set 15
            loop  ;; label = @5
              local.get 4
              local.get 26
              local.get 9
              i32.load8_u
              local.get 18
              local.get 12
              local.get 0
              local.get 27
              i32.add
              local.tee 16
              i32.load16_s
              i32.add
              i32.const 8
              i32.add
              i32.const 4
              i32.shr_s
              i32.add
              i32.add
              i32.load8_u
              local.tee 12
              i32.add
              i32.load8_u
              local.tee 28
              local.get 4
              i32.load8_u
              i32.add
              i32.store8
              local.get 0
              local.get 12
              local.get 25
              local.get 28
              i32.add
              i32.load8_u
              i32.sub
              local.tee 0
              i32.const 3
              i32.mul
              local.get 15
              i32.add
              i32.store16
              local.get 0
              i32.const 7
              i32.mul
              local.set 12
              local.get 0
              i32.const 5
              i32.mul
              local.get 10
              i32.add
              local.set 15
              local.get 4
              local.get 14
              i32.add
              local.set 4
              local.get 9
              local.get 24
              i32.add
              local.set 9
              local.get 0
              local.set 10
              local.get 16
              local.set 0
              local.get 13
              i32.const 1
              i32.sub
              local.tee 13
              br_if 0 (;@5;)
            end
            local.get 0
            local.get 15
            i32.store16
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 6
          i32.load offset=88
          i32.eqz
          i32.store offset=88
          local.get 17
          i32.const 1
          i32.add
          local.tee 17
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 7
      i32.const 2147483644
      i32.and
      local.set 0
      local.get 7
      i32.const 4
      i32.lt_u
      local.set 5
      loop  ;; label = @2
        local.get 2
        local.get 10
        i32.const 2
        i32.shl
        i32.add
        i32.load
        drop
        block  ;; label = @3
          local.get 6
          i32.load offset=88
          local.tee 13
          if  ;; label = @4
            i32.const 0
            local.set 4
            local.get 5
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 11
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                local.tee 1
                i32.load offset=12
                local.get 1
                i32.load offset=8
                local.get 1
                i32.load offset=4
                local.get 1
                i32.load
                i32.const 0
                i32.store16 offset=2
                i32.const 0
                i32.store16 offset=2
                i32.const 0
                i32.store16 offset=2
                i32.const 0
                i32.store16 offset=2
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 0
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              local.tee 4
              local.get 7
              i32.eq
              br_if 2 (;@3;)
            end
            loop  ;; label = @5
              local.get 11
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.const 0
              i32.store16 offset=2
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          i32.const 0
          local.set 4
          local.get 5
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 11
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              v128.load align=4
              local.tee 29
              i32x4.extract_lane 0
              i32.const 0
              i32.store16
              local.get 29
              i32x4.extract_lane 1
              i32.const 0
              i32.store16
              local.get 29
              i32x4.extract_lane 2
              i32.const 0
              i32.store16
              local.get 29
              i32x4.extract_lane 3
              i32.const 0
              i32.store16
              local.get 4
              i32.const 4
              i32.add
              local.tee 4
              local.get 0
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            local.tee 4
            local.get 7
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 11
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 0
            i32.store16
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        local.get 13
        i32.eqz
        i32.store offset=88
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7518
  ;; Public source: quantize_ord_dither | third_party/externals/libjpeg-turbo/src/jquant1.c | match: exact
  ;; Initial table slot: 5527
  (func $fn_7518 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.set 4
      local.get 0
      i32.load offset=460
      local.set 5
      local.get 0
      i32.load offset=120
      local.tee 9
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 1
          local.get 4
          if  ;; label = @4
            local.get 1
            i32.const 0
            local.get 4
            memory.fill
          end
          local.get 5
          local.get 5
          i32.load offset=52
          i32.const 1
          i32.add
          i32.const 15
          i32.and
          i32.store offset=52
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 2
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          drop
          local.get 5
          local.get 5
          i32.load offset=52
          i32.const 1
          i32.add
          i32.const 15
          i32.and
          i32.store offset=52
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 5
      i32.const 56
      i32.add
      local.set 14
      local.get 4
      i32.const -2
      i32.and
      local.set 15
      local.get 4
      i32.const 1
      i32.and
      local.set 16
      loop  ;; label = @2
        local.get 2
        local.get 12
        i32.const 2
        i32.shl
        local.tee 0
        i32.add
        local.tee 17
        i32.load
        local.set 6
        local.get 4
        if  ;; label = @3
          local.get 6
          i32.const 0
          local.get 4
          memory.fill
        end
        local.get 0
        local.get 1
        i32.add
        local.set 18
        local.get 5
        i32.load offset=52
        local.tee 19
        i32.const 6
        i32.shl
        local.set 20
        i32.const 0
        local.set 8
        loop  ;; label = @3
          local.get 14
          local.get 8
          i32.const 2
          i32.shl
          local.tee 0
          i32.add
          i32.load
          local.get 20
          i32.add
          local.set 10
          local.get 18
          i32.load
          local.get 8
          i32.add
          local.set 7
          local.get 5
          i32.load offset=28
          local.get 0
          i32.add
          i32.load
          local.set 11
          local.get 17
          i32.load
          local.set 0
          i32.const 0
          local.set 6
          i32.const 0
          local.set 13
          local.get 4
          i32.const 1
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              local.get 0
              local.get 0
              i32.load8_u
              local.get 7
              i32.load8_u
              local.get 11
              local.get 10
              local.get 6
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.add
              i32.add
              i32.load8_u
              i32.add
              i32.store8
              local.get 0
              local.get 0
              i32.load8_u offset=1
              local.get 7
              local.get 9
              i32.add
              local.tee 7
              i32.load8_u
              local.get 11
              local.get 10
              local.get 6
              i32.const 1
              i32.add
              i32.const 15
              i32.and
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.add
              i32.add
              i32.load8_u
              i32.add
              i32.store8 offset=1
              local.get 0
              i32.const 2
              i32.add
              local.set 0
              local.get 6
              i32.const 2
              i32.add
              i32.const 15
              i32.and
              local.set 6
              local.get 7
              local.get 9
              i32.add
              local.set 7
              local.get 13
              i32.const 2
              i32.add
              local.tee 13
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 16
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load8_u
            local.get 7
            i32.load8_u
            local.get 11
            local.get 10
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.add
            i32.add
            i32.load8_u
            i32.add
            i32.store8
          end
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 5
        local.get 19
        i32.const 1
        i32.add
        i32.const 15
        i32.and
        i32.store offset=52
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7519
  ;; Public source: quantize3_ord_dither | third_party/externals/libjpeg-turbo/src/jquant1.c | match: exact
  ;; Initial table slot: 5526
  (func $fn_7519 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=460
      local.tee 5
      i32.load offset=52
      local.set 4
      local.get 0
      i32.load offset=112
      local.tee 11
      if  ;; label = @2
        local.get 5
        i32.load offset=28
        local.tee 0
        i32.load offset=8
        local.set 12
        local.get 0
        i32.load offset=4
        local.set 13
        local.get 0
        i32.load
        local.set 14
        loop  ;; label = @3
          local.get 4
          i32.const 6
          i32.shl
          local.tee 0
          local.get 5
          i32.load offset=64
          i32.add
          local.set 15
          local.get 5
          i32.load offset=60
          local.get 0
          i32.add
          local.set 16
          local.get 5
          i32.load offset=56
          local.get 0
          i32.add
          local.set 17
          local.get 2
          local.get 6
          i32.const 2
          i32.shl
          local.tee 0
          i32.add
          i32.load
          local.set 7
          local.get 0
          local.get 1
          i32.add
          i32.load
          local.set 0
          i32.const 0
          local.set 8
          local.get 11
          local.set 9
          loop  ;; label = @4
            local.get 7
            local.get 0
            i32.load8_u offset=1
            local.get 13
            local.get 16
            local.get 8
            i32.const 2
            i32.shl
            local.tee 10
            i32.add
            i32.load
            i32.add
            i32.add
            i32.load8_u
            local.get 0
            i32.load8_u
            local.get 14
            local.get 10
            local.get 17
            i32.add
            i32.load
            i32.add
            i32.add
            i32.load8_u
            i32.add
            local.get 0
            i32.load8_u offset=2
            local.get 12
            local.get 10
            local.get 15
            i32.add
            i32.load
            i32.add
            i32.add
            i32.load8_u
            i32.add
            i32.store8
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            local.get 0
            i32.const 3
            i32.add
            local.set 0
            local.get 8
            i32.const 1
            i32.add
            i32.const 15
            i32.and
            local.set 8
            local.get 9
            i32.const 1
            i32.sub
            local.tee 9
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 4
          i32.const 1
          i32.add
          i32.const 15
          i32.and
          local.tee 4
          i32.store offset=52
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 3
      i32.const 8
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 15
        i32.and
        local.set 4
        local.get 3
        i32.const 2147483640
        i32.and
        local.set 1
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 4
          i32.const 8
          i32.xor
          local.set 4
          local.get 0
          i32.const 8
          i32.add
          local.tee 0
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 7
      i32.and
      local.tee 1
      if  ;; label = @2
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 4
          i32.const 1
          i32.add
          i32.const 15
          i32.and
          local.set 4
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 4
      i32.store offset=52
    end)
  ;; Function 7520
  ;; Public source: color_quantize | third_party/externals/libjpeg-turbo/src/jquant1.c | match: exact
  ;; Initial table slot: 5525
  (func $fn_7520 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=120
      local.tee 7
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.sub
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.add
          local.set 9
          local.get 2
          i32.const 8
          i32.add
          local.set 10
          local.get 2
          i32.const 4
          i32.add
          local.set 7
          local.get 3
          i32.const 2147483644
          i32.and
          local.set 5
          loop  ;; label = @4
            local.get 4
            i32.const 2
            i32.shl
            local.set 0
            local.get 6
            i32.eqz
            local.tee 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 2
              i32.add
              i32.load
              i32.const 0
              local.get 6
              memory.fill
            end
            local.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 7
              i32.add
              i32.load
              i32.const 0
              local.get 6
              memory.fill
            end
            local.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 10
              i32.add
              i32.load
              i32.const 0
              local.get 6
              memory.fill
            end
            local.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 9
              i32.add
              i32.load
              i32.const 0
              local.get 6
              memory.fill
            end
            local.get 4
            i32.const 4
            i32.add
            local.set 4
            local.get 8
            i32.const 4
            i32.add
            local.tee 8
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 3
        i32.and
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 2
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 0
            local.get 6
            memory.fill
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=460
      i32.load offset=28
      local.set 13
      local.get 7
      i32.const 2147483644
      i32.and
      local.set 9
      local.get 7
      i32.const 4
      i32.lt_u
      local.set 14
      loop  ;; label = @2
        local.get 2
        local.get 11
        i32.const 2
        i32.shl
        local.tee 0
        i32.add
        i32.load
        local.set 12
        local.get 0
        local.get 1
        i32.add
        i32.load
        local.set 8
        local.get 6
        local.set 10
        loop  ;; label = @3
          i32.const 0
          local.set 5
          i32.const 0
          local.set 4
          local.get 8
          local.set 0
          block  ;; label = @4
            local.get 14
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 9
              i32.add
              local.set 0
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.set 15
              loop  ;; label = @6
                local.get 15
                local.get 13
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                local.tee 5
                i32.load offset=12
                local.get 4
                local.get 8
                i32.add
                v128.load32_zero align=1
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                local.tee 16
                i32x4.extract_lane 3
                i32.add
                local.get 5
                i32.load offset=8
                local.get 16
                i32x4.extract_lane 2
                i32.add
                local.get 5
                i32.load offset=4
                local.get 16
                i32x4.extract_lane 1
                i32.add
                local.get 5
                i32.load
                local.get 16
                i32x4.extract_lane 0
                i32.add
                v128.load8_splat
                v128.load8_lane 1
                v128.load8_lane 2
                v128.load8_lane 3
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.set 15
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 15
              local.get 15
              local.get 16
              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
              i32x4.add
              local.tee 15
              local.get 15
              local.get 15
              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
              i32x4.add
              i32x4.extract_lane 0
              local.set 5
              local.get 9
              local.tee 4
              local.get 7
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 5
              local.get 13
              local.get 4
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 0
              i32.load8_u
              i32.add
              i32.load8_u
              i32.add
              local.set 5
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 12
          local.get 5
          i32.store8
          local.get 12
          i32.const 1
          i32.add
          local.set 12
          local.get 7
          local.get 8
          i32.add
          local.set 8
          local.get 10
          i32.const 1
          i32.sub
          local.tee 10
          br_if 0 (;@3;)
        end
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7521
  ;; Public source: color_quantize3 | third_party/externals/libjpeg-turbo/src/jquant1.c | match: exact
  ;; Initial table slot: 5524
  (func $fn_7521 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=460
      i32.load offset=28
      local.tee 0
      i32.load offset=8
      local.set 6
      local.get 0
      i32.load offset=4
      local.set 7
      local.get 0
      i32.load
      local.set 8
      local.get 5
      i32.const 1
      i32.sub
      local.set 11
      local.get 5
      i32.const 1
      i32.and
      local.set 12
      loop  ;; label = @2
        local.get 2
        local.get 9
        i32.const 2
        i32.shl
        local.tee 0
        i32.add
        i32.load
        local.set 4
        local.get 0
        local.get 1
        i32.add
        i32.load
        local.set 0
        local.get 12
        if (result i32)  ;; label = @3
          local.get 4
          local.get 6
          local.get 0
          i32.load8_u offset=2
          i32.add
          i32.load8_u
          local.get 7
          local.get 0
          i32.load8_u offset=1
          i32.add
          i32.load8_u
          local.get 8
          local.get 0
          i32.load8_u
          i32.add
          i32.load8_u
          i32.add
          i32.add
          i32.store8
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          i32.const 3
          i32.add
          local.set 0
          local.get 11
        else
          local.get 5
        end
        local.set 10
        local.get 5
        i32.const 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 6
            local.get 0
            i32.load8_u offset=2
            i32.add
            i32.load8_u
            local.get 7
            local.get 0
            i32.load8_u offset=1
            i32.add
            i32.load8_u
            local.get 8
            local.get 0
            i32.load8_u
            i32.add
            i32.load8_u
            i32.add
            i32.add
            i32.store8
            local.get 4
            local.get 6
            local.get 0
            i32.load8_u offset=5
            i32.add
            i32.load8_u
            local.get 7
            local.get 0
            i32.load8_u offset=4
            i32.add
            i32.load8_u
            local.get 8
            local.get 0
            i32.load8_u offset=3
            i32.add
            i32.load8_u
            i32.add
            i32.add
            i32.store8 offset=1
            local.get 4
            i32.const 2
            i32.add
            local.set 4
            local.get 0
            i32.const 6
            i32.add
            local.set 0
            local.get 10
            i32.const 2
            i32.sub
            local.tee 10
            br_if 0 (;@4;)
          end
        end
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 7522
  ;; Initial table slot: 5523
  (func $fn_7522 (type 2) (param i32 i32)
    (local v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=460
    local.tee 1
    i32.load offset=20
    i32.store offset=136
    local.get 0
    local.get 1
    i32.load offset=24
    i32.store offset=132
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=88
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 3 (;@2;)
            end
            local.get 0
            i32.load offset=120
            i32.const 3
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.const 5524
              i32.store offset=4
              return
            end
            local.get 1
            i32.const 5525
            i32.store offset=4
            return
          end
          local.get 0
          i32.load offset=120
          local.set 4
          local.get 1
          i32.const 0
          i32.store offset=52
          local.get 1
          i32.const 5526
          i32.const 5527
          local.get 4
          i32.const 3
          i32.eq
          select
          i32.store offset=4
          local.get 1
          i32.load offset=32
          i32.eqz
          if  ;; label = @4
            local.get 0
            call $fn_4444
          end
          local.get 1
          i32.load offset=56
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=120
          local.tee 5
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=460
          local.tee 1
          i32.const 56
          i32.add
          local.set 12
          local.get 1
          i32.const 36
          i32.add
          local.set 13
          loop  ;; label = @4
            local.get 13
            local.get 6
            i32.const 2
            i32.shl
            local.tee 14
            i32.add
            i32.load
            local.set 7
            i32.const 0
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.eqz
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 13
                  local.get 1
                  i32.const 2
                  i32.shl
                  local.tee 4
                  i32.add
                  i32.load
                  local.get 7
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 6
                    i32.ne
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 4
                local.get 12
                i32.add
                i32.load
                local.tee 4
                br_if 1 (;@5;)
              end
              local.get 7
              i32.const 9
              i32.shl
              i32.const 512
              i32.sub
              i32x4.splat
              local.set 3
              i32.const 0
              local.set 1
              local.get 0
              i32.const 1
              i32.const 1024
              local.get 0
              i32.load offset=4
              i32.load
              call_indirect (type 5)
              local.set 4
              loop  ;; label = @6
                local.get 4
                local.get 1
                i32.const 6
                i32.shl
                i32.add
                local.tee 5
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                local.get 1
                i32.const 4
                i32.shl
                i32.const 842432
                i32.add
                local.tee 7
                v128.load32_zero offset=12
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32.const 1
                i32x4.shl
                i32x4.sub
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                i32x4.mul
                local.tee 2
                i32x4.extract_lane 0
                local.get 3
                i32x4.extract_lane 0
                local.tee 8
                i32.div_s
                i32x4.splat
                local.get 2
                i32x4.extract_lane 1
                local.get 3
                i32x4.extract_lane 1
                local.tee 9
                i32.div_s
                i32x4.replace_lane 1
                local.get 2
                i32x4.extract_lane 2
                local.get 3
                i32x4.extract_lane 2
                local.tee 10
                i32.div_s
                i32x4.replace_lane 2
                local.get 2
                i32x4.extract_lane 3
                local.get 3
                i32x4.extract_lane 3
                local.tee 11
                i32.div_s
                i32x4.replace_lane 3
                v128.store offset=48 align=4
                local.get 5
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                local.get 7
                v128.load64_zero offset=8
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32.const 1
                i32x4.shl
                i32x4.sub
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                i32x4.mul
                local.tee 2
                i32x4.extract_lane 0
                local.get 8
                i32.div_s
                i32x4.splat
                local.get 2
                i32x4.extract_lane 1
                local.get 9
                i32.div_s
                i32x4.replace_lane 1
                local.get 2
                i32x4.extract_lane 2
                local.get 10
                i32.div_s
                i32x4.replace_lane 2
                local.get 2
                i32x4.extract_lane 3
                local.get 11
                i32.div_s
                i32x4.replace_lane 3
                v128.store offset=32 align=4
                local.get 5
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                local.get 7
                v128.load32_zero offset=4
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32.const 1
                i32x4.shl
                i32x4.sub
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                i32x4.mul
                local.tee 2
                i32x4.extract_lane 0
                local.get 8
                i32.div_s
                i32x4.splat
                local.get 2
                i32x4.extract_lane 1
                local.get 9
                i32.div_s
                i32x4.replace_lane 1
                local.get 2
                i32x4.extract_lane 2
                local.get 10
                i32.div_s
                i32x4.replace_lane 2
                local.get 2
                i32x4.extract_lane 3
                local.get 11
                i32.div_s
                i32x4.replace_lane 3
                v128.store offset=16 align=4
                local.get 5
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                local.get 7
                v128.load
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32.const 1
                i32x4.shl
                i32x4.sub
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                i32x4.mul
                local.tee 2
                i32x4.extract_lane 0
                local.get 8
                i32.div_s
                i32x4.splat
                local.get 2
                i32x4.extract_lane 1
                local.get 9
                i32.div_s
                i32x4.replace_lane 1
                local.get 2
                i32x4.extract_lane 2
                local.get 10
                i32.div_s
                i32x4.replace_lane 2
                local.get 2
                i32x4.extract_lane 3
                local.get 11
                i32.div_s
                i32x4.replace_lane 3
                v128.store align=4
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                i32.const 16
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              i32.load offset=120
              local.set 5
            end
            local.get 12
            local.get 14
            i32.add
            local.get 4
            i32.store
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            local.get 5
            i32.lt_s
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 1
        i32.const 0
        i32.store offset=88
        local.get 1
        i32.const 5528
        i32.store offset=4
        local.get 1
        i32.const 72
        i32.add
        local.set 6
        block  ;; label = @3
          local.get 1
          i32.load offset=72
          if  ;; label = @4
            local.get 0
            i32.load offset=120
            local.set 4
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=120
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=112
          i32.const 1
          i32.shl
          i32.const 4
          i32.add
          local.set 5
          i32.const 0
          local.set 1
          loop  ;; label = @4
            local.get 6
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.get 0
            i32.const 1
            local.get 5
            local.get 0
            i32.load offset=4
            i32.load offset=4
            call_indirect (type 5)
            i32.store
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=120
            local.tee 4
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=112
        i32.const 1
        i32.shl
        i32.const 4
        i32.add
        local.set 4
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 6
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 5
          local.get 4
          if  ;; label = @4
            local.get 5
            i32.const 0
            local.get 4
            memory.fill
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=120
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.tee 1
      i32.const 48
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end)
  ;; Function 7523
  ;; Initial table slot: 5519
  (func $fn_7523 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    i32.const 8
    i32.add
    local.get 0
    local.get 4
    i32.const 4
    i32.add
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 4)
    block  ;; label = @1
      local.get 4
      i32.load offset=4
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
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
    block  ;; label = @1
      local.get 4
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.load
      local.set 0
      local.get 2
      local.get 1
      i32.store
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.tee 2
        if  ;; label = @3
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
      local.get 3
      local.get 4
      i32.const 12
      i32.add
      local.tee 0
      i32.const 96
      memory.copy
      local.get 0
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=108
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 3
      i32.load offset=96
      local.set 0
      local.get 3
      local.get 2
      i32.store offset=96
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    block  ;; label = @1
      local.get 4
      i32.load offset=108
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    block  ;; label = @1
      local.get 4
      i32.load offset=8
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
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
    local.get 4
    i32.const 112
    i32.add
    global.set 0
    local.get 1
    i32.const 0
    i32.ne)
  ;; Function 7524
  ;; Public source: portable::load_1010102_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 356
  (func $fn_7524 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    v128.load align=1
    local.tee 4
    v128.const i32x4 0x000003ff 0x000003ff 0x000003ff 0x000003ff
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3a802008 0x3a802008 0x3a802008 0x3a802008
    f32x4.mul
    local.get 4
    i32.const 10
    i32x4.shr_u
    v128.const i32x4 0x000003ff 0x000003ff 0x000003ff 0x000003ff
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3a802008 0x3a802008 0x3a802008 0x3a802008
    f32x4.mul
    local.get 4
    i32.const 20
    i32x4.shr_u
    v128.const i32x4 0x000003ff 0x000003ff 0x000003ff 0x000003ff
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3a802008 0x3a802008 0x3a802008 0x3a802008
    f32x4.mul
    local.get 4
    i32.const 30
    i32x4.shr_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3eaaaaab 0x3eaaaaab 0x3eaaaaab 0x3eaaaaab
    f32x4.mul
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7525
  ;; Initial table slot: 5513
  (func $fn_7525 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 1828896
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.tee 1
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 4
            i32.sub
            i32.load
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.tee 4
            if  ;; label = @5
              local.get 1
              i32.load offset=12
              local.get 1
              i32.load offset=8
              local.get 4
              call_indirect (type 2)
            end
            local.get 1
            call $free
          end
          local.get 2
          local.get 3
          i32.const 8
          i32.sub
          local.tee 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=4
        local.set 1
      end
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 0
      i32.load offset=12
      drop
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 7526
  ;; Initial table slot: 5512
  (func $fn_7526 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 1828896
    i32.store
    local.get 0
    i32.load offset=4
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.tee 1
      local.get 0
      i32.load offset=8
      local.tee 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 4
            i32.sub
            i32.load
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.tee 4
            if  ;; label = @5
              local.get 1
              i32.load offset=12
              local.get 1
              i32.load offset=8
              local.get 4
              call_indirect (type 2)
            end
            local.get 1
            call $free
          end
          local.get 2
          local.get 3
          i32.const 8
          i32.sub
          local.tee 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=4
        local.set 1
      end
      local.get 0
      local.get 2
      i32.store offset=8
      local.get 0
      i32.load offset=12
      drop
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 7527
  ;; Initial table slot: 5520
  (func $fn_7527 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=4
    local.get 1
    i32.load offset=8
    i32.const 235
    i32.const 842428
    i32.const 2
    i32.const 0
    i32.const 0
    local.get 2
    call $fn_2332)
  ;; Function 7528
  ;; Public source: SkJpegMetadataDecoderImpl::findGainmapImage(SkJpegSourceMgr*) const | src/codec/SkJpegMetadataDecoderImpl.cpp | match: exact
  ;; Initial table slot: 5518
  (func $fn_7528 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=100
    local.get 0
    i64.const 0
    i64.store offset=92 align=4
    local.get 0
    i64.const 4611686019492741120
    i64.store offset=84 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
    v128.store offset=68 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
    v128.store offset=52 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=36 align=4
    local.get 0
    v128.const i32x4 0x40000000 0x40000000 0x40000000 0x3f800000
    v128.store offset=20 align=4
    local.get 0
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    v128.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store)
  ;; Function 7529
  ;; Initial table slot: 5516
  (func $fn_7529 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=4
    local.get 1
    i32.load offset=8
    i32.const 226
    i32.const 842400
    i32.const 28
    i32.const 0
    i32.const 0
    local.get 2
    call $fn_2332)
  ;; Function 7530
  ;; Initial table slot: 5515
  (func $fn_7530 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=4
    local.get 1
    i32.load offset=8
    i32.const 226
    i32.const 842385
    i32.const 12
    i32.const 0
    i32.const 1
    local.get 2
    call $fn_2332)
  ;; Function 7531
  ;; Initial table slot: 5514
  (func $fn_7531 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 1
    i32.load offset=4
    local.get 1
    i32.load offset=8
    i32.const 225
    i32.const 842380
    i32.const 5
    i32.const 1
    i32.const 0
    local.get 2
    call $fn_2332)
  ;; Function 7532
  ;; Initial table slot: 5511
  (func $fn_7532 (type 0) (param i32)
    local.get 0
    i32.load offset=144
    i32.const 100
    i32.ge_s
    if  ;; label = @1
      local.get 0
      call $fn_4449
    end)
  ;; Function 7533
  ;; Public source: portable::load_1010102(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 355
  (func $fn_7533 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    v128.load align=1
    local.tee 4
    v128.const i32x4 0x000003ff 0x000003ff 0x000003ff 0x000003ff
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3a802008 0x3a802008 0x3a802008 0x3a802008
    f32x4.mul
    local.get 4
    i32.const 10
    i32x4.shr_u
    v128.const i32x4 0x000003ff 0x000003ff 0x000003ff 0x000003ff
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3a802008 0x3a802008 0x3a802008 0x3a802008
    f32x4.mul
    local.get 4
    i32.const 20
    i32x4.shr_u
    v128.const i32x4 0x000003ff 0x000003ff 0x000003ff 0x000003ff
    v128.and
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3a802008 0x3a802008 0x3a802008 0x3a802008
    f32x4.mul
    local.get 4
    i32.const 30
    i32x4.shr_u
    f32x4.convert_i32x4_u
    v128.const i32x4 0x3eaaaaab 0x3eaaaaab 0x3eaaaaab 0x3eaaaaab
    f32x4.mul
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7534
  ;; Initial table slot: 5786
  (func $fn_7534 (type 0) (param i32)
    local.get 0
    i32.const 62
    i32.const 464
    call $fn_3032
    local.get 0
    local.get 0
    i32.const 464
    i32.add
    i32.store offset=24
    local.get 0
    i32.const 1
    i32.store8 offset=664
    local.get 0
    i32.load
    i32.const 5510
    i32.store offset=8
    local.get 0
    i32.const 5511
    i32.store offset=644
    local.get 0
    local.get 0
    i32.const 644
    i32.add
    i32.store offset=8)
  ;; Function 7535
  ;; Public source: JpegDecoderMgr::SourceMgr::InitSource(jpeg_decompress_struct*) | src/codec/SkJpegDecoderMgr.cpp | match: exact
  ;; Initial table slot: 5508
  (func $fn_7535 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=24
    local.tee 0
    i32.load offset=28
    local.tee 1
    local.get 0
    local.get 0
    i32.const 4
    i32.add
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 4))
  ;; Function 7536
  ;; Public source: JpegDecoderMgr::SourceMgr::FillInputBuffer(jpeg_decompress_struct*) | src/codec/SkJpegDecoderMgr.cpp | match: exact
  ;; Initial table slot: 5507
  (func $fn_7536 (type 1) (param i32) (result i32)
    (local i32 i32)
    i32.const 1
    local.set 1
    local.get 0
    i32.load offset=24
    local.tee 0
    i32.load offset=28
    local.tee 2
    local.get 0
    local.get 0
    i32.const 4
    i32.add
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 5)
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 0
      i64.const 0
      i64.store align=4
      i32.const 0
    end)
  ;; Function 7537
  ;; Public source: JpegDecoderMgr::SourceMgr::SkipInputData(jpeg_decompress_struct*, long) | src/codec/SkJpegDecoderMgr.cpp | match: exact
  ;; Initial table slot: 5506
  (func $fn_7537 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 2
    i32.load offset=28
    local.tee 3
    local.get 1
    local.get 2
    local.get 2
    i32.const 4
    i32.add
    local.get 3
    i32.load
    i32.load offset=16
    call_indirect (type 8)
    i32.eqz
    if  ;; label = @1
      local.get 2
      i64.const 0
      i64.store align=4
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end)
  ;; Function 7538
  ;; Initial table slot: 5785
  (func $fn_7538 (type 3) (param i32 i32) (result i32)
    (local i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=40
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        i32.eqz
        br_if 0 (;@2;)
        i32.const 8
        call $allocate_or_abort_207
        local.tee 2
        local.get 1
        i32.store offset=4
        local.get 2
        i32.const 1828840
        i32.store
        local.get 2
        br 1 (;@1;)
      end
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      local.get 1
      i32.store offset=4
      local.get 2
      i32.const 1828868
      i32.store
      local.get 2
      i32.const 8
      i32.add
      i32.const 0
      i32.const 1024
      call $fn_395
      local.get 2
    end
    local.set 1
    local.get 0
    i32.const 0
    i32.store8 offset=664
    local.get 0
    i32.const 5504
    i32.store offset=488
    local.get 0
    i32.const 5505
    i32.store offset=484
    local.get 0
    i32.const 5506
    i32.store offset=480
    local.get 0
    i32.const 5507
    i32.store offset=476
    local.get 0
    i32.const 5508
    i32.store offset=472
    local.get 0
    local.get 1
    i32.store offset=492
    local.get 0
    i32.const 496
    i32.add
    local.tee 1
    i32.const 0
    i32.const 148
    memory.fill
    local.get 1
    call $fn_4544
    local.set 1
    local.get 0
    i32.const 5509
    i32.store offset=496
    local.get 0
    local.get 1
    i32.store
    local.get 0)
  ;; Function 7539
  ;; Public source: jpeg_input_complete | third_party/externals/libjpeg-turbo/src/jdapimin.c | match: exact
  ;; Initial table slot: 5803
  (func $fn_7539 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=20
    local.tee 1
    i32.const 211
    i32.sub
    i32.const -12
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.store offset=24
      local.get 2
      i32.const 20
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=436
    i32.load offset=20)
  ;; Function 7540
  ;; Public source: jpeg_read_header | third_party/externals/libjpeg-turbo/src/jdapimin.c | match: exact
  ;; Initial table slot: 5788
  (func $fn_7540 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=20
    local.tee 2
    i32.const -2
    i32.and
    i32.const 200
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 3
      local.get 2
      i32.store offset=24
      local.get 3
      i32.const 20
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    call $fn_4447
    local.tee 2
    i32.const 2
    i32.eq
    if  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 1
        i32.const 51
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      call $fn_4563
    end
    local.get 2)
  ;; Function 7541
  ;; Initial table slot: 5503
  (func $fn_7541 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=436
              local.tee 5
              i32.load offset=20
              br_if 0 (;@5;)
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  local.get 0
                  i32.load offset=440
                  i32.load offset=4
                  call_indirect (type 1)
                  local.tee 1
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 3 (;@4;)
                end
                local.get 5
                i32.load offset=24
                if  ;; label = @7
                  local.get 0
                  i32.load offset=420
                  i32.load offset=12
                  local.set 6
                  block (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=32
                    i32.const 65500
                    i32.le_s
                    if  ;; label = @9
                      local.get 6
                      local.get 0
                      i32.load offset=28
                      i32.const 65501
                      i32.lt_s
                      br_if 1 (;@8;)
                      drop
                    end
                    local.get 0
                    i32.load
                    i64.const 281320357888041
                    i64.store offset=20 align=4
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load
                    call_indirect (type 0)
                    local.get 0
                    i32.load offset=420
                    i32.load offset=12
                  end
                  local.get 0
                  i32.load offset=212
                  local.set 1
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 1
                  i32.const 17
                  i32.sub
                  i32.const -15
                  i32.ge_u
                  br_if 6 (;@1;)
                  br 5 (;@2;)
                end
                local.get 5
                i32.load offset=16
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load
                  local.tee 1
                  i32.const 35
                  i32.store offset=20
                  local.get 0
                  local.get 1
                  i32.load
                  call_indirect (type 0)
                end
                local.get 0
                call $fn_4448
                i32.const 1
                return
              end
              local.get 5
              i32.const 1
              i32.store offset=20
              local.get 5
              i32.load offset=24
              if  ;; label = @6
                local.get 0
                i32.load offset=440
                i32.load offset=16
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                i32.load
                local.tee 1
                i32.const 59
                i32.store offset=20
                local.get 0
                local.get 1
                i32.load
                call_indirect (type 0)
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=144
              local.tee 1
              local.get 0
              i32.load offset=152
              i32.ge_s
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              i32.store offset=152
            end
            i32.const 2
            local.set 1
          end
          local.get 1
          return
        end
        local.get 1
        i32.const 8
        i32.sub
        br_table 1 (;@1;) 0 (;@2;) 0 (;@2;) 0 (;@2;) 1 (;@1;) 0 (;@2;)
      end
      local.get 0
      i32.load
      local.tee 3
      local.get 1
      i32.store offset=24
      local.get 3
      i32.const 15
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=36
    local.tee 2
    i32.const 11
    i32.ge_s
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      local.get 2
      i32.store offset=24
      local.get 1
      i32.const 26
      i32.store offset=20
      local.get 0
      i32.load
      i32.const 10
      i32.store offset=28
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
      local.get 0
      i32.load offset=36
      local.set 2
    end
    i32.const 1
    i32.const 8
    local.get 6
    select
    local.set 7
    local.get 0
    i64.const 4294967297
    i64.store offset=308 align=4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 0
            local.get 7
            i32.store offset=316
            i32.const 1
            local.set 3
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=216
          local.set 1
          i32.const 1
          local.set 3
          i32.const 1
          local.set 4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=8
              local.tee 8
              i32.const 5
              i32.sub
              i32.const -4
              i32.ge_u
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                local.tee 9
                i32.const 5
                i32.sub
                i32.const -5
                i32.gt_u
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load
              local.tee 3
              i32.const 18
              i32.store offset=20
              local.get 0
              local.get 3
              i32.load
              call_indirect (type 0)
              local.get 0
              i32.load offset=36
              local.set 2
              local.get 1
              i32.load offset=12
              local.set 9
              local.get 0
              i32.load offset=312
              local.set 3
              local.get 1
              i32.load offset=8
              local.set 8
              local.get 0
              i32.load offset=308
              local.set 4
            end
            local.get 0
            local.get 3
            local.get 9
            local.get 3
            local.get 9
            i32.gt_s
            select
            local.tee 3
            i32.store offset=312
            local.get 0
            local.get 4
            local.get 8
            local.get 4
            local.get 8
            i32.gt_s
            select
            local.tee 4
            i32.store offset=308
            local.get 1
            i32.const 84
            i32.add
            local.set 1
            local.get 10
            i32.const 1
            i32.add
            local.tee 10
            local.get 2
            i32.lt_s
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 7
          i32.store offset=316
          local.get 2
          i32.const 0
          i32.gt_s
          br_if 1 (;@2;)
        end
        i32.const 0
        i32.const 3
        local.get 6
        select
        local.set 4
        br 1 (;@1;)
      end
      i32.const 0
      i32.const 3
      local.get 6
      select
      local.set 4
      local.get 0
      i32.load offset=216
      local.set 1
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.get 7
        i32.store offset=36
        local.get 1
        local.get 0
        i32.load offset=308
        local.get 4
        i32.shl
        local.tee 2
        local.get 1
        i32.load offset=8
        local.get 0
        i32.load offset=28
        i32.mul
        i32.add
        i32.const 1
        i32.sub
        local.get 2
        i32.div_s
        i32.store offset=28
        local.get 1
        local.get 0
        i32.load offset=312
        local.get 4
        i32.shl
        local.tee 2
        local.get 1
        i32.load offset=12
        local.get 0
        i32.load offset=32
        i32.mul
        i32.add
        i32.const 1
        i32.sub
        local.get 2
        i32.div_s
        i32.store offset=32
        local.get 0
        i32.load offset=420
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 2
        i32.const 0
        i32.store offset=24
        local.get 2
        local.get 1
        i32.load offset=28
        i32.const 1
        i32.sub
        i32.store offset=64
        local.get 1
        local.get 0
        i32.load offset=308
        local.tee 2
        local.get 1
        i32.load offset=8
        local.get 0
        i32.load offset=28
        i32.mul
        i32.add
        i32.const 1
        i32.sub
        local.get 2
        i32.div_s
        i32.store offset=40
        local.get 0
        i32.load offset=312
        local.tee 2
        local.get 1
        i32.load offset=12
        local.get 0
        i32.load offset=32
        i32.mul
        i32.add
        i32.const 1
        i32.sub
        local.get 2
        i32.div_s
        local.set 2
        local.get 1
        i32.const 0
        i32.store offset=76
        local.get 1
        i32.const 1
        i32.store offset=48
        local.get 1
        local.get 2
        i32.store offset=44
        local.get 1
        i32.const 84
        i32.add
        local.set 1
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=36
        i32.lt_s
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=312
      local.set 3
    end
    local.get 0
    local.get 3
    local.get 4
    i32.shl
    local.tee 1
    local.get 0
    i32.load offset=32
    i32.add
    i32.const 1
    i32.sub
    local.get 1
    i32.div_s
    i32.store offset=320
    local.get 0
    i32.load offset=436
    local.get 0
    i32.load offset=328
    local.get 0
    i32.load offset=36
    i32.ge_s
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=220
      i32.const 0
      i32.ne
    else
      i32.const 1
    end
    i32.store offset=16
    local.get 5
    i32.const 0
    i32.store offset=24
    i32.const 1)
  ;; Function 7542
  ;; Public source: portable::gather_f32(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 354
  (func $fn_7542 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.load
    local.tee 1
    local.get 2
    v128.load32_splat offset=4
    local.get 2
    v128.load32_splat offset=12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 2
    i32.load8_u offset=80
    i32x4.splat
    local.tee 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 2
    v128.load32_splat offset=8
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    i32.const 2
    i32x4.shl
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.get 1
    local.get 4
    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
    v128.or
    local.tee 5
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 5
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 5
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 5
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.get 1
    local.get 4
    v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
    v128.or
    local.tee 5
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 5
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 5
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 5
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.get 1
    local.get 4
    v128.const i32x4 0x00000003 0x00000003 0x00000003 0x00000003
    v128.or
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7543
  ;; Initial table slot: 5502
  (func $fn_7543 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=436
    local.tee 1
    i32.const 1
    i32.store offset=24
    local.get 1
    i64.const 0
    i64.store offset=16 align=4
    local.get 1
    i32.const 5503
    i32.store
    local.get 0
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 0)
    local.get 0
    local.get 0
    i32.load offset=440
    i32.load
    call_indirect (type 0)
    local.get 0
    i32.const 0
    i32.store offset=160)
  ;; Function 7544
  ;; Initial table slot: 5500
  (func $fn_7544 (type 0) (param i32)
    local.get 0
    i32.load offset=436
    i32.const 5503
    i32.store)
  ;; Function 7545
  ;; Public source: save_marker | third_party/externals/libjpeg-turbo/src/jdmarker.c | match: exact
  ;; Initial table slot: 5499
  (func $fn_7545 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 7
    i32.load offset=4
    local.set 2
    local.get 7
    i32.load
    local.set 5
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=440
        local.tee 10
        i32.load offset=164
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 7
            i32.load offset=12
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              i32.const 0
              return
            end
            local.get 7
            i32.load offset=4
            local.set 2
            local.get 7
            i32.load
            local.set 5
          end
          local.get 5
          i32.load8_u
          local.set 4
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          if (result i32)  ;; label = @4
            local.get 5
            i32.const 1
            i32.add
          else
            local.get 0
            local.get 7
            i32.load offset=12
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              i32.const 0
              return
            end
            local.get 7
            i32.load offset=4
            local.set 2
            local.get 7
            i32.load
          end
          local.tee 1
          i32.const 1
          i32.add
          local.set 5
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          local.get 1
          i32.load8_u
          local.get 4
          i32.const 8
          i32.shl
          i32.or
          local.tee 1
          i32.const 2
          i32.sub
          local.set 8
          i32.const 0
          local.get 1
          i32.const 2
          i32.lt_u
          br_if 2 (;@1;)
          drop
          local.get 0
          i32.const 1
          local.get 8
          local.get 10
          i32.const 96
          i32.add
          local.get 0
          i32.load offset=416
          local.tee 1
          i32.const 2
          i32.shl
          local.get 10
          i32.add
          i32.const 796
          i32.sub
          local.get 1
          i32.const 254
          i32.eq
          select
          i32.load
          local.tee 1
          local.get 1
          local.get 8
          i32.gt_u
          select
          local.tee 6
          i32.const 20
          i32.add
          local.get 0
          i32.load offset=4
          i32.load offset=4
          call_indirect (type 5)
          local.tee 3
          i32.const 0
          i32.store
          local.get 0
          i32.load offset=416
          local.set 4
          local.get 3
          local.get 3
          i32.const 20
          i32.add
          local.tee 1
          i32.store offset=16
          local.get 3
          local.get 6
          i32.store offset=12
          local.get 3
          local.get 8
          i32.store offset=8
          local.get 3
          local.get 4
          i32.store8 offset=4
          local.get 10
          i32.const 0
          i32.store offset=168
          local.get 10
          local.get 3
          i32.store offset=164
          br 1 (;@2;)
        end
        local.get 10
        i32.load offset=168
        local.tee 9
        local.get 3
        i32.load offset=16
        i32.add
        local.set 1
        local.get 3
        i32.load offset=12
        local.set 6
      end
      local.get 6
      local.get 9
      i32.gt_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 7
          local.get 2
          i32.store offset=4
          local.get 7
          local.get 5
          i32.store
          local.get 10
          local.get 9
          i32.store offset=168
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 7
            i32.load offset=12
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              i32.const 0
              return
            end
            local.get 7
            i32.load offset=4
            local.set 2
            local.get 7
            i32.load
            local.set 5
          end
          block  ;; label = @4
            local.get 6
            local.get 9
            i32.le_u
            br_if 0 (;@4;)
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              i32.const 1
              i32.sub
              local.tee 4
              local.get 6
              local.get 9
              i32.const -1
              i32.xor
              i32.add
              local.tee 12
              local.get 4
              local.get 12
              i32.lt_u
              select
              i32.const 1
              i32.add
              local.tee 13
              i32.const 16
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              local.get 5
              i32.sub
              i32.const 16
              i32.lt_u
              br_if 0 (;@5;)
              local.get 9
              local.get 13
              i32.const -16
              i32.and
              local.tee 11
              i32.add
              local.set 9
              local.get 1
              local.get 11
              i32.add
              local.get 5
              local.get 11
              i32.add
              local.set 12
              local.get 2
              local.get 11
              i32.sub
              local.set 2
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 1
                local.get 8
                i32.add
                local.get 5
                local.get 8
                i32.add
                v128.load align=1
                v128.store align=1
                local.get 8
                i32.const 16
                i32.add
                local.tee 8
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
              local.set 1
              local.get 12
              local.set 5
              local.get 11
              local.get 13
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 1
              local.get 5
              i32.load8_u
              i32.store8
              local.get 2
              i32.const 1
              i32.sub
              local.set 2
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 9
              i32.const 1
              i32.add
              local.tee 9
              local.get 6
              i32.ge_u
              br_if 1 (;@4;)
              local.get 2
              br_if 0 (;@5;)
            end
          end
          local.get 6
          local.get 9
          i32.gt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=420
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=304
          if  ;; label = @4
            local.get 1
            i32.load offset=112
            local.tee 4
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 3
          i32.store offset=112
          local.get 0
          local.get 3
          i32.store offset=304
          br 1 (;@2;)
        end
        local.get 4
        local.get 3
        i32.store
        local.get 1
        local.get 3
        i32.store offset=112
      end
      local.get 3
      i32.load offset=8
      local.get 6
      i32.sub
      local.set 8
      local.get 3
      i32.load offset=16
    end
    local.set 1
    local.get 10
    i32.const 0
    i32.store offset=164
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=416
            local.tee 4
            i32.const 224
            i32.sub
            br_table 0 (;@4;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 1 (;@3;) 2 (;@2;)
          end
          local.get 0
          local.get 1
          local.get 6
          local.get 8
          call $fn_4450
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 6
          i32.const 12
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u
          i32.const 65
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=1
          i32.const 100
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=2
          i32.const 111
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=3
          i32.const 98
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=4
          i32.const 101
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load8_u offset=6
          local.set 12
          local.get 1
          i32.load8_u offset=5
          local.set 3
          local.get 1
          i32.load8_u offset=8
          local.set 6
          local.get 1
          i32.load8_u offset=7
          local.set 9
          local.get 1
          i32.load8_u offset=10
          local.set 10
          local.get 1
          i32.load8_u offset=9
          local.set 11
          local.get 0
          i32.load
          local.tee 4
          local.get 1
          i32.load8_u offset=11
          local.tee 1
          i32.store offset=36
          local.get 4
          i32.const 76
          i32.store offset=20
          local.get 4
          local.get 10
          local.get 11
          i32.const 8
          i32.shl
          i32.or
          i32.store offset=32
          local.get 4
          local.get 6
          local.get 9
          i32.const 8
          i32.shl
          i32.or
          i32.store offset=28
          local.get 4
          local.get 12
          local.get 3
          i32.const 8
          i32.shl
          i32.or
          i32.store offset=24
          local.get 0
          i32.const 1
          local.get 4
          i32.load offset=4
          call_indirect (type 2)
          local.get 0
          local.get 1
          i32.store8 offset=296
          local.get 0
          i32.const 1
          i32.store offset=292
          br 2 (;@1;)
        end
        local.get 0
        i32.load
        local.tee 1
        local.get 6
        local.get 8
        i32.add
        i32.store offset=24
        local.get 1
        i32.const 78
        i32.store offset=20
        local.get 0
        i32.const 1
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 2)
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.tee 1
      local.get 4
      i32.store offset=24
      local.get 1
      i32.const 91
      i32.store offset=20
      local.get 0
      i32.load
      local.get 6
      local.get 8
      i32.add
      i32.store offset=28
      local.get 0
      i32.const 1
      local.get 0
      i32.load
      i32.load offset=4
      call_indirect (type 2)
    end
    local.get 7
    local.get 2
    i32.store offset=4
    local.get 7
    local.get 5
    i32.store
    local.get 8
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 8
      local.get 0
      i32.load offset=24
      i32.load offset=16
      call_indirect (type 2)
    end
    i32.const 1)
  ;; Function 7546
  ;; Initial table slot: 5787
  (func $fn_7546 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=440
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=4
          i32.load offset=48
          i32.const 20
          i32.sub
          local.tee 3
          local.get 2
          local.get 3
          i32.lt_s
          select
          local.tee 2
          if  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 224
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.const 14
              i32.ge_u
              br_if 0 (;@5;)
              i32.const 5499
              local.set 2
              i32.const 14
              local.set 3
              br 3 (;@2;)
            end
            i32.const 12
            local.get 2
            local.get 2
            i32.const 12
            i32.le_u
            select
            local.get 2
            local.get 1
            i32.const 238
            i32.eq
            select
            local.set 3
            i32.const 5499
            br 1 (;@3;)
          end
          i32.const 0
          local.set 3
          i32.const 5498
          i32.const 5498
          i32.const 5494
          local.get 1
          i32.const 238
          i32.eq
          select
          local.get 1
          i32.const 224
          i32.eq
          select
        end
        local.set 2
        local.get 1
        i32.const 254
        i32.eq
        if  ;; label = @3
          local.get 4
          local.get 3
          i32.store offset=96
          local.get 4
          local.get 2
          i32.store offset=28
          return
        end
        local.get 1
        i32.const -16
        i32.and
        i32.const 224
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 2
      i32.shl
      local.get 4
      i32.add
      i32.const 896
      i32.sub
      local.tee 0
      local.get 3
      i32.store offset=100
      local.get 0
      local.get 2
      i32.store offset=32
      return
    end
    local.get 0
    i32.load
    local.tee 2
    local.get 1
    i32.store offset=24
    local.get 2
    i32.const 68
    i32.store offset=20
    local.get 0
    local.get 0
    i32.load
    i32.load
    call_indirect (type 0))
  ;; Function 7547
  ;; Public source: get_interesting_appn | third_party/externals/libjpeg-turbo/src/jdmarker.c | match: exact
  ;; Initial table slot: 5498
  (func $fn_7547 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 4
      i32.load offset=4
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.load offset=12
        call_indirect (type 1)
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 2 (;@1;)
        end
        local.get 4
        i32.load offset=4
        local.set 2
      end
      local.get 4
      i32.load
      local.tee 5
      i32.load8_u
      local.set 6
      local.get 2
      i32.const 1
      i32.sub
      local.tee 2
      if (result i32)  ;; label = @2
        local.get 5
        i32.const 1
        i32.add
      else
        local.get 0
        local.get 4
        i32.load offset=12
        call_indirect (type 1)
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 2 (;@1;)
        end
        local.get 4
        i32.load offset=4
        local.set 2
        local.get 4
        i32.load
      end
      local.set 1
      local.get 1
      i32.const 1
      i32.add
      local.set 5
      local.get 2
      i32.const 1
      i32.sub
      local.set 2
      i32.const 14
      local.get 1
      i32.load8_u
      local.get 6
      i32.const 8
      i32.shl
      i32.or
      local.tee 1
      i32.const 2
      i32.sub
      local.tee 6
      i32.const 0
      local.get 1
      local.get 6
      i32.ge_u
      select
      local.get 1
      i32.const 15
      i32.gt_u
      select
      local.tee 1
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 4
            i32.load offset=12
            call_indirect (type 1)
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 2
              br 4 (;@1;)
            end
            local.get 4
            i32.load
            local.set 5
            local.get 4
            i32.load offset=4
            local.set 2
          end
          local.get 3
          local.get 7
          i32.add
          local.get 5
          i32.load8_u
          i32.store8
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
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
      local.get 1
      i32.sub
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=416
              local.tee 8
              i32.const 224
              i32.sub
              br_table 0 (;@5;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 2 (;@3;) 1 (;@4;) 2 (;@3;)
            end
            local.get 0
            local.get 3
            local.get 1
            local.get 7
            call $fn_4450
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 1
            i32.const 12
            i32.lt_u
            br_if 0 (;@4;)
            local.get 3
            i32.load
            i32.const 1651467329
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load8_u offset=4
            i32.const 101
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load8_u offset=6
            local.set 6
            local.get 3
            i32.load8_u offset=5
            local.set 8
            local.get 3
            i32.load8_u offset=8
            local.set 9
            local.get 3
            i32.load8_u offset=7
            local.set 10
            local.get 3
            i32.load8_u offset=10
            local.set 11
            local.get 3
            i32.load8_u offset=9
            local.set 12
            local.get 0
            i32.load
            local.tee 1
            local.get 3
            i32.load8_u offset=11
            local.tee 13
            i32.store offset=36
            local.get 1
            i32.const 76
            i32.store offset=20
            local.get 1
            local.get 11
            local.get 12
            i32.const 8
            i32.shl
            i32.or
            i32.store offset=32
            local.get 1
            local.get 9
            local.get 10
            i32.const 8
            i32.shl
            i32.or
            i32.store offset=28
            local.get 1
            local.get 6
            local.get 8
            i32.const 8
            i32.shl
            i32.or
            i32.store offset=24
            local.get 0
            i32.const 1
            local.get 1
            i32.load offset=4
            call_indirect (type 2)
            local.get 0
            local.get 13
            i32.store8 offset=296
            local.get 0
            i32.const 1
            i32.store offset=292
            br 2 (;@2;)
          end
          local.get 0
          i32.load
          local.tee 1
          local.get 6
          i32.store offset=24
          local.get 1
          i32.const 78
          i32.store offset=20
          local.get 0
          i32.const 1
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.tee 1
        local.get 8
        i32.store offset=24
        local.get 1
        i32.const 68
        i32.store offset=20
        local.get 0
        local.get 0
        i32.load
        i32.load
        call_indirect (type 0)
      end
      local.get 4
      local.get 2
      i32.store offset=4
      local.get 4
      local.get 5
      i32.store
      i32.const 1
      local.set 2
      local.get 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 7
      local.get 0
      i32.load offset=24
      i32.load offset=16
      call_indirect (type 2)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 7548
  ;; Public source: reset_marker_reader | third_party/externals/libjpeg-turbo/src/jdmarker.c | match: exact
  ;; Initial table slot: 5497
  (func $fn_7548 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.store offset=216
    local.get 0
    i32.const 0
    i32.store offset=416
    local.get 0
    i32.const 0
    i32.store offset=144
    local.get 0
    i32.load offset=440
    local.tee 0
    i32.const 0
    i32.store offset=164
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i64.const 0
    i64.store offset=12 align=4)
  ;; Function 7549
  ;; Public source: portable::store_f32(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 353
  (func $fn_7549 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.get 2
    local.get 12
    i32.load offset=4
    i32.mul
    i32.const 4
    i32.shl
    i32.add
    local.get 1
    i32.const 4
    i32.shl
    i32.add
    local.tee 12
    local.get 4
    local.get 5
    i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    v128.store offset=48 align=4
    local.get 12
    local.get 4
    local.get 5
    i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    v128.store offset=32 align=4
    local.get 12
    local.get 4
    local.get 5
    i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    v128.store offset=16 align=4
    local.get 12
    local.get 4
    local.get 5
    i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    v128.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7550
  ;; Public source: read_markers | third_party/externals/libjpeg-turbo/src/jdmarker.c | match: exact
  ;; Initial table slot: 5496
  (func $fn_7550 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 14
    global.set 0
    local.get 0
    i32.const 260
    i32.add
    local.set 8
    local.get 0
    i32.const 244
    i32.add
    local.set 11
    local.get 0
    i32.const 228
    i32.add
    local.set 27
    local.get 0
    i32.const 180
    i32.add
    local.set 28
    local.get 0
    i32.const 196
    i32.add
    local.set 29
    local.get 0
    i32.const 164
    i32.add
    local.set 30
    local.get 0
    i32.load offset=416
    local.set 1
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=440
            i32.load offset=12
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=24
              local.tee 2
              i32.load offset=4
              local.tee 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 2
                i32.load offset=12
                call_indirect (type 1)
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 1
                  br 4 (;@3;)
                end
                local.get 2
                i32.load offset=4
                local.set 1
              end
              local.get 2
              i32.load
              local.tee 5
              i32.load8_u
              local.set 3
              local.get 1
              i32.const 1
              i32.sub
              local.tee 4
              if (result i32)  ;; label = @6
                local.get 5
                i32.const 1
                i32.add
              else
                local.get 0
                local.get 2
                i32.load offset=12
                call_indirect (type 1)
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 1
                  br 4 (;@3;)
                end
                local.get 2
                i32.load offset=4
                local.set 4
                local.get 2
                i32.load
              end
              local.tee 1
              i32.const 1
              i32.add
              local.set 5
              local.get 3
              i32.const 255
              i32.eq
              local.get 1
              i32.load8_u
              local.tee 1
              i32.const 216
              i32.eq
              i32.and
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load
                local.tee 6
                local.get 3
                i32.store offset=24
                local.get 6
                i32.const 53
                i32.store offset=20
                local.get 0
                i32.load
                local.get 1
                i32.store offset=28
                local.get 0
                local.get 0
                i32.load
                i32.load
                call_indirect (type 0)
              end
              local.get 0
              local.get 1
              i32.store offset=416
              local.get 2
              local.get 4
              i32.const 1
              i32.sub
              i32.store offset=4
              local.get 2
              local.get 5
              i32.store
              br 1 (;@4;)
            end
            local.get 0
            call $fn_3033
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              br 2 (;@3;)
            end
            local.get 0
            i32.load offset=416
            local.set 1
          end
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
                                                  local.get 1
                                                  i32.const 1
                                                  i32.sub
                                                  br_table 15 (;@8;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 18 (;@5;) 18 (;@5;) 1 (;@22;) 2 (;@21;) 10 (;@13;) 6 (;@17;) 6 (;@17;) 6 (;@17;) 6 (;@17;) 3 (;@20;) 4 (;@19;) 5 (;@18;) 9 (;@14;) 6 (;@17;) 6 (;@17;) 6 (;@17;) 15 (;@8;) 15 (;@8;) 15 (;@8;) 15 (;@8;) 15 (;@8;) 15 (;@8;) 15 (;@8;) 15 (;@8;) 0 (;@23;) 8 (;@15;) 7 (;@16;) 11 (;@12;) 16 (;@7;) 12 (;@11;) 17 (;@6;) 17 (;@6;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 13 (;@10;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 17 (;@6;) 14 (;@9;) 17 (;@6;)
                                                end
                                                local.get 0
                                                i32.load
                                                local.tee 2
                                                i32.const 102
                                                i32.store offset=20
                                                local.get 0
                                                i32.const 1
                                                local.get 2
                                                i32.load offset=4
                                                call_indirect (type 2)
                                                local.get 0
                                                i32.load offset=440
                                                local.tee 1
                                                i32.load offset=12
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.load
                                                  local.tee 2
                                                  i32.const 61
                                                  i32.store offset=20
                                                  local.get 0
                                                  local.get 2
                                                  i32.load
                                                  call_indirect (type 0)
                                                  local.get 0
                                                  i32.load offset=440
                                                  local.set 1
                                                end
                                                local.get 27
                                                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                                v128.store align=1
                                                local.get 11
                                                i64.const 72340172838076673
                                                i64.store offset=8 align=1
                                                local.get 11
                                                i64.const 72340172838076673
                                                i64.store align=1
                                                local.get 8
                                                i64.const 361700864190383365
                                                i64.store offset=8 align=1
                                                local.get 8
                                                i64.const 361700864190383365
                                                i64.store align=1
                                                local.get 0
                                                i32.const 0
                                                i32.store offset=300
                                                local.get 0
                                                i32.const 0
                                                i32.store offset=40
                                                local.get 0
                                                i64.const 0
                                                i64.store offset=276 align=4
                                                local.get 0
                                                i32.const 0
                                                i32.store8 offset=296
                                                local.get 0
                                                i64.const 65537
                                                i64.store offset=288
                                                local.get 0
                                                i32.const 0
                                                i32.store8 offset=286
                                                local.get 0
                                                i32.const 257
                                                i32.store16 offset=284
                                                local.get 1
                                                i32.const 1
                                                i32.store offset=12
                                                br 20 (;@2;)
                                              end
                                              i32.const 0
                                              local.set 1
                                              local.get 0
                                              i32.const 1
                                              i32.const 0
                                              i32.const 0
                                              call $fn_1665
                                              br_if 19 (;@2;)
                                              br 18 (;@3;)
                                            end
                                            i32.const 0
                                            local.set 1
                                            local.get 0
                                            i32.const 0
                                            i32.const 1
                                            i32.const 0
                                            call $fn_1665
                                            br_if 18 (;@2;)
                                            br 17 (;@3;)
                                          end
                                          i32.const 0
                                          local.set 1
                                          local.get 0
                                          i32.const 0
                                          i32.const 0
                                          i32.const 1
                                          call $fn_1665
                                          br_if 17 (;@2;)
                                          br 16 (;@3;)
                                        end
                                        i32.const 0
                                        local.set 1
                                        local.get 0
                                        i32.const 1
                                        i32.const 0
                                        i32.const 1
                                        call $fn_1665
                                        br_if 16 (;@2;)
                                        br 15 (;@3;)
                                      end
                                      i32.const 0
                                      local.set 1
                                      local.get 0
                                      i32.const 0
                                      i32.const 1
                                      i32.const 1
                                      call $fn_1665
                                      br_if 15 (;@2;)
                                      br 14 (;@3;)
                                    end
                                    local.get 0
                                    i32.load
                                    local.tee 2
                                    local.get 1
                                    i32.store offset=24
                                    local.get 2
                                    i32.const 60
                                    i32.store offset=20
                                    local.get 0
                                    local.get 0
                                    i32.load
                                    i32.load
                                    call_indirect (type 0)
                                    br 14 (;@2;)
                                  end
                                  local.get 0
                                  i32.load offset=24
                                  local.tee 5
                                  i32.load offset=4
                                  local.set 1
                                  local.get 5
                                  i32.load
                                  local.set 2
                                  local.get 0
                                  i32.load offset=440
                                  i32.load offset=16
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 0
                                    i32.load
                                    local.tee 4
                                    i32.const 62
                                    i32.store offset=20
                                    local.get 0
                                    local.get 4
                                    i32.load
                                    call_indirect (type 0)
                                  end
                                  local.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 5
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 1
                                      br 14 (;@3;)
                                    end
                                    local.get 5
                                    i32.load offset=4
                                    local.set 1
                                    local.get 5
                                    i32.load
                                    local.set 2
                                  end
                                  local.get 2
                                  i32.load8_u
                                  local.set 4
                                  local.get 1
                                  i32.const 1
                                  i32.sub
                                  local.tee 3
                                  if (result i32)  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                  else
                                    local.get 0
                                    local.get 5
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 1
                                      br 14 (;@3;)
                                    end
                                    local.get 5
                                    i32.load offset=4
                                    local.set 3
                                    local.get 5
                                    i32.load
                                  end
                                  local.tee 2
                                  i32.load8_u
                                  local.set 1
                                  local.get 3
                                  i32.const 1
                                  i32.sub
                                  local.tee 3
                                  if (result i32)  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                  else
                                    local.get 0
                                    local.get 5
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 1
                                      br 14 (;@3;)
                                    end
                                    local.get 5
                                    i32.load offset=4
                                    local.set 3
                                    local.get 5
                                    i32.load
                                  end
                                  local.set 2
                                  local.get 0
                                  i32.load
                                  local.tee 6
                                  local.get 2
                                  i32.load8_u
                                  local.tee 8
                                  i32.store offset=24
                                  local.get 6
                                  i32.const 103
                                  i32.store offset=20
                                  local.get 0
                                  i32.const 1
                                  local.get 0
                                  i32.load
                                  i32.load offset=4
                                  call_indirect (type 2)
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 8
                                        i32.const 1
                                        i32.shl
                                        i32.const 6
                                        i32.add
                                        local.get 4
                                        i32.const 8
                                        i32.shl
                                        local.get 1
                                        i32.or
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 8
                                        i32.const 5
                                        i32.sub
                                        i32.const 255
                                        i32.and
                                        i32.const 252
                                        i32.lt_u
                                        br_if 0 (;@18;)
                                        local.get 0
                                        local.get 8
                                        i32.store offset=328
                                        local.get 0
                                        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                        v128.store offset=332 align=4
                                        local.get 2
                                        i32.const 1
                                        i32.add
                                        local.set 2
                                        local.get 3
                                        i32.const 1
                                        i32.sub
                                        local.set 1
                                        br 1 (;@17;)
                                      end
                                      local.get 0
                                      i32.load
                                      local.tee 4
                                      i32.const 11
                                      i32.store offset=20
                                      local.get 0
                                      local.get 4
                                      i32.load
                                      call_indirect (type 0)
                                      local.get 0
                                      local.get 8
                                      i32.store offset=328
                                      local.get 0
                                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                      v128.store offset=332 align=4
                                      local.get 2
                                      i32.const 1
                                      i32.add
                                      local.set 2
                                      local.get 3
                                      i32.const 1
                                      i32.sub
                                      local.set 1
                                      local.get 8
                                      i32.eqz
                                      br_if 1 (;@16;)
                                    end
                                    local.get 0
                                    i32.const 332
                                    i32.add
                                    local.set 11
                                    i32.const 0
                                    local.set 7
                                    loop  ;; label = @17
                                      local.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 5
                                        i32.load offset=12
                                        call_indirect (type 1)
                                        i32.eqz
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 1
                                          br 16 (;@3;)
                                        end
                                        local.get 5
                                        i32.load offset=4
                                        local.set 1
                                        local.get 5
                                        i32.load
                                        local.set 2
                                      end
                                      local.get 2
                                      i32.load8_u
                                      local.set 6
                                      local.get 1
                                      i32.const 1
                                      i32.sub
                                      local.tee 9
                                      if (result i32)  ;; label = @18
                                        local.get 2
                                        i32.const 1
                                        i32.add
                                      else
                                        local.get 0
                                        local.get 5
                                        i32.load offset=12
                                        call_indirect (type 1)
                                        i32.eqz
                                        if  ;; label = @19
                                          i32.const 0
                                          local.set 1
                                          br 16 (;@3;)
                                        end
                                        local.get 5
                                        i32.load offset=4
                                        local.set 9
                                        local.get 5
                                        i32.load
                                      end
                                      local.set 12
                                      local.get 0
                                      i32.load offset=216
                                      local.set 1
                                      local.get 12
                                      i32.load8_u
                                      local.set 10
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 0
                                          i32.load offset=36
                                          local.tee 3
                                          i32.const 0
                                          i32.le_s
                                          if  ;; label = @20
                                            local.get 1
                                            local.set 4
                                            br 1 (;@19;)
                                          end
                                          block  ;; label = @20
                                            local.get 1
                                            i32.load
                                            local.get 6
                                            i32.ne
                                            br_if 0 (;@20;)
                                            local.get 11
                                            i32.load
                                            br_if 0 (;@20;)
                                            local.get 1
                                            local.set 2
                                            br 2 (;@18;)
                                          end
                                          local.get 1
                                          i32.const 4
                                          local.get 3
                                          local.get 3
                                          i32.const 4
                                          i32.ge_s
                                          select
                                          i32.const 84
                                          i32.mul
                                          i32.add
                                          local.set 4
                                          local.get 3
                                          i32.const 1
                                          i32.eq
                                          br_if 0 (;@19;)
                                          local.get 6
                                          local.get 1
                                          i32.const 84
                                          i32.add
                                          local.tee 2
                                          i32.load
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 0
                                            i32.load offset=336
                                            i32.eqz
                                            br_if 2 (;@18;)
                                          end
                                          local.get 3
                                          i32.const 2
                                          i32.eq
                                          br_if 0 (;@19;)
                                          local.get 6
                                          local.get 1
                                          i32.const 168
                                          i32.add
                                          local.tee 2
                                          i32.load
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 0
                                            i32.load offset=340
                                            i32.eqz
                                            br_if 2 (;@18;)
                                          end
                                          local.get 3
                                          i32.const 3
                                          i32.eq
                                          br_if 0 (;@19;)
                                          local.get 1
                                          i32.const 252
                                          i32.add
                                          local.tee 2
                                          i32.load
                                          local.get 6
                                          i32.ne
                                          br_if 0 (;@19;)
                                          local.get 0
                                          i32.load offset=344
                                          i32.eqz
                                          br_if 1 (;@18;)
                                        end
                                        local.get 0
                                        i32.load
                                        local.tee 2
                                        local.get 6
                                        i32.store offset=24
                                        local.get 2
                                        i32.const 5
                                        i32.store offset=20
                                        local.get 0
                                        local.get 0
                                        i32.load
                                        i32.load
                                        call_indirect (type 0)
                                        local.get 4
                                        local.set 2
                                      end
                                      local.get 11
                                      local.get 7
                                      i32.const 2
                                      i32.shl
                                      i32.add
                                      local.get 2
                                      i32.store
                                      local.get 2
                                      local.get 10
                                      i32.const 15
                                      i32.and
                                      i32.store offset=24
                                      local.get 2
                                      local.get 10
                                      i32.const 4
                                      i32.shr_u
                                      i32.store offset=20
                                      local.get 0
                                      i32.load
                                      local.tee 4
                                      local.get 6
                                      i32.store offset=24
                                      local.get 4
                                      local.get 2
                                      i32.load offset=20
                                      i32.store offset=28
                                      local.get 2
                                      i32.load offset=24
                                      local.set 1
                                      local.get 4
                                      i32.const 104
                                      i32.store offset=20
                                      local.get 4
                                      local.get 1
                                      i32.store offset=32
                                      local.get 0
                                      i32.const 1
                                      local.get 4
                                      i32.load offset=4
                                      call_indirect (type 2)
                                      block  ;; label = @18
                                        local.get 7
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        i32.const 0
                                        local.set 1
                                        local.get 7
                                        i32.const 1
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 7
                                          i32.const -2
                                          i32.and
                                          local.set 4
                                          i32.const 0
                                          local.set 3
                                          loop  ;; label = @20
                                            local.get 2
                                            local.get 11
                                            local.get 1
                                            i32.const 2
                                            i32.shl
                                            i32.add
                                            local.tee 10
                                            i32.load
                                            i32.eq
                                            if  ;; label = @21
                                              local.get 0
                                              i32.load
                                              local.tee 13
                                              local.get 6
                                              i32.store offset=24
                                              local.get 13
                                              i32.const 5
                                              i32.store offset=20
                                              local.get 0
                                              local.get 0
                                              i32.load
                                              i32.load
                                              call_indirect (type 0)
                                            end
                                            local.get 2
                                            local.get 10
                                            i32.load offset=4
                                            i32.eq
                                            if  ;; label = @21
                                              local.get 0
                                              i32.load
                                              local.tee 10
                                              local.get 6
                                              i32.store offset=24
                                              local.get 10
                                              i32.const 5
                                              i32.store offset=20
                                              local.get 0
                                              local.get 0
                                              i32.load
                                              i32.load
                                              call_indirect (type 0)
                                            end
                                            local.get 1
                                            i32.const 2
                                            i32.add
                                            local.set 1
                                            local.get 3
                                            i32.const 2
                                            i32.add
                                            local.tee 3
                                            local.get 4
                                            i32.ne
                                            br_if 0 (;@20;)
                                          end
                                        end
                                        local.get 7
                                        i32.const 1
                                        i32.and
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 11
                                        local.get 1
                                        i32.const 2
                                        i32.shl
                                        i32.add
                                        i32.load
                                        local.get 2
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.load
                                        local.tee 2
                                        local.get 6
                                        i32.store offset=24
                                        local.get 2
                                        i32.const 5
                                        i32.store offset=20
                                        local.get 0
                                        local.get 0
                                        i32.load
                                        i32.load
                                        call_indirect (type 0)
                                      end
                                      local.get 12
                                      i32.const 1
                                      i32.add
                                      local.set 2
                                      local.get 9
                                      i32.const 1
                                      i32.sub
                                      local.set 1
                                      local.get 7
                                      i32.const 1
                                      i32.add
                                      local.tee 7
                                      local.get 8
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 5
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 1
                                      br 14 (;@3;)
                                    end
                                    local.get 5
                                    i32.load offset=4
                                    local.set 1
                                    local.get 5
                                    i32.load
                                    local.set 2
                                  end
                                  local.get 0
                                  local.get 2
                                  i32.load8_u
                                  i32.store offset=400
                                  local.get 0
                                  local.get 1
                                  i32.const 1
                                  i32.sub
                                  local.tee 3
                                  if (result i32)  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                  else
                                    local.get 0
                                    local.get 5
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 1
                                      br 14 (;@3;)
                                    end
                                    local.get 5
                                    i32.load offset=4
                                    local.set 3
                                    local.get 5
                                    i32.load
                                  end
                                  local.tee 2
                                  i32.load8_u
                                  i32.store offset=404
                                  local.get 0
                                  local.get 3
                                  i32.const 1
                                  i32.sub
                                  local.tee 4
                                  if (result i32)  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                  else
                                    local.get 0
                                    local.get 5
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 1
                                      br 14 (;@3;)
                                    end
                                    local.get 5
                                    i32.load offset=4
                                    local.set 4
                                    local.get 5
                                    i32.load
                                  end
                                  local.tee 3
                                  i32.load8_u
                                  local.tee 2
                                  i32.const 15
                                  i32.and
                                  i32.store offset=412
                                  local.get 0
                                  local.get 2
                                  i32.const 4
                                  i32.shr_u
                                  i32.store offset=408
                                  local.get 0
                                  i32.load
                                  local.tee 2
                                  local.get 0
                                  i32.load offset=400
                                  i32.store offset=24
                                  local.get 2
                                  local.get 0
                                  i32.load offset=404
                                  i32.store offset=28
                                  local.get 2
                                  local.get 0
                                  i32.load offset=408
                                  i32.store offset=32
                                  local.get 2
                                  local.get 0
                                  i32.load offset=412
                                  i32.store offset=36
                                  local.get 2
                                  i32.const 105
                                  i32.store offset=20
                                  i32.const 1
                                  local.set 1
                                  local.get 0
                                  i32.const 1
                                  local.get 2
                                  i32.load offset=4
                                  call_indirect (type 2)
                                  local.get 0
                                  i32.load offset=440
                                  i32.const 0
                                  i32.store offset=20
                                  local.get 0
                                  local.get 0
                                  i32.load offset=144
                                  i32.const 1
                                  i32.add
                                  i32.store offset=144
                                  local.get 5
                                  local.get 4
                                  i32.const 1
                                  i32.sub
                                  i32.store offset=4
                                  local.get 5
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  i32.store
                                  local.get 0
                                  i32.const 0
                                  i32.store offset=416
                                  br 12 (;@3;)
                                end
                                local.get 0
                                i32.load
                                local.tee 2
                                i32.const 85
                                i32.store offset=20
                                local.get 0
                                i32.const 1
                                local.get 2
                                i32.load offset=4
                                call_indirect (type 2)
                                local.get 0
                                i32.const 0
                                i32.store offset=416
                                i32.const 2
                                local.set 1
                                br 11 (;@3;)
                              end
                              local.get 0
                              i32.load offset=24
                              local.tee 5
                              i32.load offset=4
                              local.tee 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                local.get 5
                                i32.load offset=12
                                call_indirect (type 1)
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 1
                                  br 12 (;@3;)
                                end
                                local.get 5
                                i32.load offset=4
                                local.set 1
                              end
                              local.get 5
                              i32.load
                              local.tee 4
                              i32.load8_u
                              local.set 6
                              local.get 1
                              i32.const 1
                              i32.sub
                              local.tee 2
                              if (result i32)  ;; label = @14
                                local.get 4
                                i32.const 1
                                i32.add
                              else
                                local.get 0
                                local.get 5
                                i32.load offset=12
                                call_indirect (type 1)
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 1
                                  br 12 (;@3;)
                                end
                                local.get 5
                                i32.load offset=4
                                local.set 2
                                local.get 5
                                i32.load
                              end
                              local.tee 4
                              i32.const 1
                              i32.add
                              local.set 3
                              local.get 2
                              i32.const 1
                              i32.sub
                              local.set 2
                              local.get 4
                              i32.load8_u
                              local.get 6
                              i32.const 8
                              i32.shl
                              i32.or
                              local.tee 4
                              i32.const 2
                              i32.sub
                              local.set 1
                              local.get 4
                              i32.const 3
                              i32.ge_u
                              if  ;; label = @14
                                loop  ;; label = @15
                                  local.get 1
                                  local.set 4
                                  local.get 2
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 5
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 1
                                      br 14 (;@3;)
                                    end
                                    local.get 5
                                    i32.load
                                    local.set 3
                                    local.get 5
                                    i32.load offset=4
                                    local.set 2
                                  end
                                  local.get 3
                                  i32.load8_u
                                  local.set 1
                                  local.get 2
                                  i32.const 1
                                  i32.sub
                                  local.tee 6
                                  if (result i32)  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                  else
                                    local.get 0
                                    local.get 5
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 1
                                      br 14 (;@3;)
                                    end
                                    local.get 5
                                    i32.load offset=4
                                    local.set 6
                                    local.get 5
                                    i32.load
                                  end
                                  local.tee 3
                                  i32.load8_u
                                  local.set 2
                                  local.get 0
                                  i32.load
                                  local.tee 7
                                  local.get 1
                                  i32.store offset=24
                                  local.get 7
                                  i32.const 79
                                  i32.store offset=20
                                  local.get 0
                                  i32.load
                                  local.get 2
                                  i32.store offset=28
                                  local.get 0
                                  i32.const 1
                                  local.get 0
                                  i32.load
                                  i32.load offset=4
                                  call_indirect (type 2)
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 1
                                        i32.const 32
                                        i32.ge_u
                                        if  ;; label = @19
                                          local.get 0
                                          i32.load
                                          local.tee 7
                                          local.get 1
                                          i32.store offset=24
                                          local.get 7
                                          i32.const 28
                                          i32.store offset=20
                                          local.get 0
                                          local.get 0
                                          i32.load
                                          i32.load
                                          call_indirect (type 0)
                                          br 1 (;@18;)
                                        end
                                        local.get 1
                                        i32.const 16
                                        i32.lt_u
                                        br_if 1 (;@17;)
                                      end
                                      local.get 1
                                      local.get 8
                                      i32.add
                                      i32.const 16
                                      i32.sub
                                      local.get 2
                                      i32.store8
                                      br 1 (;@16;)
                                    end
                                    local.get 1
                                    local.get 27
                                    i32.add
                                    local.get 2
                                    i32.const 15
                                    i32.and
                                    local.tee 7
                                    i32.store8
                                    local.get 1
                                    local.get 11
                                    i32.add
                                    local.get 2
                                    i32.const 4
                                    i32.shr_u
                                    local.tee 1
                                    i32.store8
                                    local.get 1
                                    local.get 7
                                    i32.ge_u
                                    br_if 0 (;@16;)
                                    local.get 0
                                    i32.load
                                    local.tee 1
                                    local.get 2
                                    i32.store offset=24
                                    local.get 1
                                    i32.const 29
                                    i32.store offset=20
                                    local.get 0
                                    local.get 0
                                    i32.load
                                    i32.load
                                    call_indirect (type 0)
                                  end
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.set 3
                                  local.get 6
                                  i32.const 1
                                  i32.sub
                                  local.set 2
                                  local.get 4
                                  i32.const 2
                                  i32.sub
                                  local.set 1
                                  local.get 4
                                  i32.const 2
                                  i32.gt_u
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 1
                              if  ;; label = @14
                                local.get 0
                                i32.load
                                local.tee 4
                                i32.const 11
                                i32.store offset=20
                                local.get 0
                                local.get 4
                                i32.load
                                call_indirect (type 0)
                              end
                              local.get 5
                              local.get 2
                              i32.store offset=4
                              local.get 5
                              local.get 3
                              i32.store
                              br 11 (;@2;)
                            end
                            local.get 0
                            i32.load offset=24
                            local.tee 4
                            i32.load offset=4
                            local.tee 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              local.get 4
                              i32.load offset=12
                              call_indirect (type 1)
                              i32.eqz
                              br_if 9 (;@4;)
                              local.get 4
                              i32.load offset=4
                              local.set 1
                            end
                            local.get 4
                            i32.load
                            local.tee 2
                            i32.load8_u
                            local.set 3
                            local.get 1
                            i32.const 1
                            i32.sub
                            local.tee 1
                            if (result i32)  ;; label = @13
                              local.get 2
                              i32.const 1
                              i32.add
                            else
                              local.get 0
                              local.get 4
                              i32.load offset=12
                              call_indirect (type 1)
                              i32.eqz
                              br_if 9 (;@4;)
                              local.get 4
                              i32.load offset=4
                              local.set 1
                              local.get 4
                              i32.load
                            end
                            local.tee 5
                            i32.const 1
                            i32.add
                            local.set 2
                            local.get 1
                            i32.const 1
                            i32.sub
                            local.set 1
                            local.get 5
                            i32.load8_u
                            local.get 3
                            i32.const 8
                            i32.shl
                            i32.or
                            local.tee 3
                            i32.const 2
                            i32.sub
                            local.set 5
                            local.get 3
                            i32.const 19
                            i32.ge_u
                            if  ;; label = @13
                              loop  ;; label = @14
                                local.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 1
                                  local.get 4
                                  i32.load
                                  local.set 2
                                end
                                local.get 0
                                i32.load
                                local.tee 3
                                local.get 2
                                i32.load8_u
                                local.tee 6
                                i32.store offset=24
                                local.get 3
                                i32.const 80
                                i32.store offset=20
                                local.get 0
                                i32.const 1
                                local.get 0
                                i32.load
                                i32.load offset=4
                                call_indirect (type 2)
                                local.get 1
                                i32.const 1
                                i32.sub
                                local.tee 3
                                if (result i32)  ;; label = @15
                                  local.get 2
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 3
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 9
                                local.get 3
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 12
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 10
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 13
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 15
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 16
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 17
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 18
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 19
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 20
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 21
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 22
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 23
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 24
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 2
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 25
                                local.get 2
                                i32.const 1
                                i32.sub
                                local.tee 3
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                else
                                  local.get 0
                                  local.get 4
                                  i32.load offset=12
                                  call_indirect (type 1)
                                  i32.eqz
                                  br_if 11 (;@4;)
                                  local.get 4
                                  i32.load offset=4
                                  local.set 3
                                  local.get 4
                                  i32.load
                                end
                                local.tee 1
                                i32.load8_u
                                local.set 26
                                local.get 0
                                i32.load
                                local.tee 2
                                local.get 18
                                i32.store offset=52
                                local.get 2
                                local.get 17
                                i32.store offset=48
                                local.get 2
                                local.get 16
                                i32.store offset=44
                                local.get 2
                                local.get 15
                                i32.store offset=40
                                local.get 2
                                local.get 13
                                i32.store offset=36
                                local.get 2
                                local.get 10
                                i32.store offset=32
                                local.get 2
                                local.get 12
                                i32.store offset=28
                                local.get 2
                                local.get 9
                                i32.store offset=24
                                local.get 2
                                i32.const 86
                                i32.store offset=20
                                local.get 0
                                i32.const 2
                                local.get 2
                                i32.load offset=4
                                call_indirect (type 2)
                                local.get 0
                                i32.load
                                local.tee 2
                                local.get 26
                                i32.store offset=52
                                local.get 2
                                local.get 25
                                i32.store offset=48
                                local.get 2
                                local.get 24
                                i32.store offset=44
                                local.get 2
                                local.get 23
                                i32.store offset=40
                                local.get 2
                                local.get 22
                                i32.store offset=36
                                local.get 2
                                local.get 21
                                i32.store offset=32
                                local.get 2
                                local.get 20
                                i32.store offset=28
                                local.get 2
                                local.get 19
                                i32.store offset=24
                                local.get 2
                                i32.const 86
                                i32.store offset=20
                                local.get 0
                                i32.const 2
                                local.get 2
                                i32.load offset=4
                                call_indirect (type 2)
                                local.get 1
                                i32.const 1
                                i32.add
                                local.set 2
                                local.get 3
                                i32.const 1
                                i32.sub
                                local.set 1
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 26
                                    local.get 9
                                    local.get 12
                                    i32.add
                                    local.get 10
                                    i32.add
                                    local.get 13
                                    i32.add
                                    local.get 15
                                    i32.add
                                    local.get 16
                                    i32.add
                                    local.get 17
                                    i32.add
                                    local.get 18
                                    i32.add
                                    local.get 19
                                    i32.add
                                    local.get 20
                                    i32.add
                                    local.get 21
                                    i32.add
                                    local.get 22
                                    i32.add
                                    local.get 23
                                    i32.add
                                    local.get 24
                                    i32.add
                                    local.get 25
                                    i32.add
                                    i32.add
                                    local.tee 7
                                    i32.const 256
                                    i32.le_u
                                    local.get 7
                                    local.get 5
                                    i32.const 17
                                    i32.sub
                                    local.tee 31
                                    i32.le_u
                                    i32.and
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 0
                                      i32.load
                                      local.tee 3
                                      i32.const 8
                                      i32.store offset=20
                                      local.get 0
                                      local.get 3
                                      i32.load
                                      call_indirect (type 0)
                                      br 1 (;@16;)
                                    end
                                    local.get 7
                                    i32.eqz
                                    br_if 1 (;@15;)
                                  end
                                  i32.const 0
                                  local.set 3
                                  loop  ;; label = @16
                                    local.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 4
                                      i32.load offset=12
                                      call_indirect (type 1)
                                      i32.eqz
                                      br_if 13 (;@4;)
                                      local.get 4
                                      i32.load offset=4
                                      local.set 1
                                      local.get 4
                                      i32.load
                                      local.set 2
                                    end
                                    local.get 3
                                    local.get 14
                                    i32.add
                                    local.get 2
                                    i32.load8_u
                                    i32.store8
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.set 2
                                    local.get 1
                                    i32.const 1
                                    i32.sub
                                    local.set 1
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.tee 3
                                    local.get 7
                                    i32.lt_u
                                    br_if 0 (;@16;)
                                  end
                                end
                                i32.const 256
                                local.get 7
                                i32.sub
                                local.tee 3
                                if  ;; label = @15
                                  local.get 7
                                  local.get 14
                                  i32.add
                                  i32.const 0
                                  local.get 3
                                  memory.fill
                                end
                                block (result i32)  ;; label = @15
                                  local.get 6
                                  i32.const 16
                                  i32.and
                                  if  ;; label = @16
                                    local.get 6
                                    i32.const 16
                                    i32.sub
                                    local.set 3
                                    local.get 6
                                    i32.const 20
                                    i32.ge_u
                                    if  ;; label = @17
                                      local.get 0
                                      i32.load
                                      local.tee 5
                                      local.get 3
                                      i32.store offset=24
                                      local.get 5
                                      i32.const 30
                                      i32.store offset=20
                                      local.get 0
                                      local.get 0
                                      i32.load
                                      i32.load
                                      call_indirect (type 0)
                                    end
                                    local.get 29
                                    local.get 3
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  i32.const 4
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 0
                                    i32.load
                                    local.tee 3
                                    local.get 6
                                    i32.store offset=24
                                    local.get 3
                                    i32.const 30
                                    i32.store offset=20
                                    local.get 0
                                    local.get 0
                                    i32.load
                                    i32.load
                                    call_indirect (type 0)
                                  end
                                  local.get 28
                                  local.get 6
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                end
                                local.tee 5
                                i32.load
                                local.tee 3
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  i32.const 0
                                  i32.const 280
                                  local.get 0
                                  i32.load offset=4
                                  i32.load
                                  call_indirect (type 5)
                                  local.tee 3
                                  i32.const 0
                                  i32.store offset=276
                                  local.get 5
                                  local.get 3
                                  i32.store
                                end
                                local.get 3
                                local.get 26
                                i32.store8 offset=16
                                local.get 3
                                local.get 25
                                i32.store8 offset=15
                                local.get 3
                                local.get 24
                                i32.store8 offset=14
                                local.get 3
                                local.get 23
                                i32.store8 offset=13
                                local.get 3
                                local.get 22
                                i32.store8 offset=12
                                local.get 3
                                local.get 21
                                i32.store8 offset=11
                                local.get 3
                                local.get 20
                                i32.store8 offset=10
                                local.get 3
                                local.get 19
                                i32.store8 offset=9
                                local.get 3
                                local.get 18
                                i32.store8 offset=8
                                local.get 3
                                local.get 17
                                i32.store8 offset=7
                                local.get 3
                                local.get 16
                                i32.store8 offset=6
                                local.get 3
                                local.get 15
                                i32.store8 offset=5
                                local.get 3
                                local.get 13
                                i32.store8 offset=4
                                local.get 3
                                local.get 10
                                i32.store8 offset=3
                                local.get 3
                                local.get 12
                                i32.store8 offset=2
                                local.get 3
                                local.get 9
                                i32.store8 offset=1
                                local.get 3
                                i32.const 0
                                i32.store8
                                local.get 5
                                i32.load
                                i32.const 17
                                i32.add
                                local.get 14
                                i32.const 256
                                memory.copy
                                local.get 31
                                local.get 7
                                i32.sub
                                local.tee 5
                                i32.const 16
                                i32.gt_s
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 5
                            if  ;; label = @13
                              local.get 0
                              i32.load
                              local.tee 3
                              i32.const 11
                              i32.store offset=20
                              local.get 0
                              local.get 3
                              i32.load
                              call_indirect (type 0)
                            end
                            local.get 4
                            local.get 1
                            i32.store offset=4
                            local.get 4
                            local.get 2
                            i32.store
                            br 10 (;@2;)
                          end
                          local.get 0
                          i32.load offset=24
                          local.tee 4
                          i32.load offset=4
                          local.tee 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            local.get 4
                            i32.load offset=12
                            call_indirect (type 1)
                            i32.eqz
                            if  ;; label = @13
                              i32.const 0
                              local.set 1
                              br 10 (;@3;)
                            end
                            local.get 4
                            i32.load offset=4
                            local.set 1
                          end
                          local.get 4
                          i32.load
                          local.tee 2
                          i32.load8_u
                          local.set 3
                          local.get 1
                          i32.const 1
                          i32.sub
                          local.tee 1
                          if (result i32)  ;; label = @12
                            local.get 2
                            i32.const 1
                            i32.add
                          else
                            local.get 0
                            local.get 4
                            i32.load offset=12
                            call_indirect (type 1)
                            i32.eqz
                            if  ;; label = @13
                              i32.const 0
                              local.set 1
                              br 10 (;@3;)
                            end
                            local.get 4
                            i32.load offset=4
                            local.set 1
                            local.get 4
                            i32.load
                          end
                          local.tee 5
                          i32.const 1
                          i32.add
                          local.set 2
                          local.get 1
                          i32.const 1
                          i32.sub
                          local.set 1
                          local.get 5
                          i32.load8_u
                          local.get 3
                          i32.const 8
                          i32.shl
                          i32.or
                          local.tee 3
                          i32.const 2
                          i32.sub
                          local.set 9
                          local.get 3
                          i32.const 3
                          i32.ge_u
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                local.get 4
                                i32.load offset=12
                                call_indirect (type 1)
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 1
                                  br 12 (;@3;)
                                end
                                local.get 4
                                i32.load offset=4
                                local.set 1
                                local.get 4
                                i32.load
                                local.set 2
                              end
                              local.get 2
                              i32.load8_u
                              local.set 7
                              local.get 0
                              i32.load
                              local.tee 3
                              i32.const 81
                              i32.store offset=20
                              local.get 3
                              local.get 7
                              i32.const 15
                              i32.and
                              local.tee 3
                              i32.store offset=24
                              local.get 0
                              i32.load
                              local.get 7
                              i32.const 4
                              i32.shr_u
                              i32.store offset=28
                              local.get 0
                              i32.const 1
                              local.get 0
                              i32.load
                              i32.load offset=4
                              call_indirect (type 2)
                              local.get 3
                              i32.const 4
                              i32.ge_u
                              if  ;; label = @14
                                local.get 0
                                i32.load
                                local.tee 5
                                local.get 3
                                i32.store offset=24
                                local.get 5
                                i32.const 31
                                i32.store offset=20
                                local.get 0
                                local.get 0
                                i32.load
                                i32.load
                                call_indirect (type 0)
                              end
                              local.get 30
                              local.get 3
                              i32.const 2
                              i32.shl
                              i32.add
                              local.tee 3
                              i32.load
                              local.tee 5
                              i32.eqz
                              if  ;; label = @14
                                local.get 3
                                local.get 0
                                i32.const 0
                                i32.const 132
                                local.get 0
                                i32.load offset=4
                                i32.load
                                call_indirect (type 5)
                                local.tee 3
                                i32.const 0
                                i32.store offset=128
                                local.get 3
                                local.tee 5
                                i32.store
                              end
                              local.get 2
                              i32.const 1
                              i32.add
                              local.set 2
                              local.get 1
                              i32.const 1
                              i32.sub
                              local.set 1
                              i32.const 0
                              local.set 3
                              block  ;; label = @14
                                local.get 7
                                i32.const 15
                                i32.le_u
                                if  ;; label = @15
                                  loop  ;; label = @16
                                    local.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 4
                                      i32.load offset=12
                                      call_indirect (type 1)
                                      i32.eqz
                                      if  ;; label = @18
                                        i32.const 0
                                        local.set 1
                                        br 15 (;@3;)
                                      end
                                      local.get 4
                                      i32.load offset=4
                                      local.set 1
                                      local.get 4
                                      i32.load
                                      local.set 2
                                    end
                                    local.get 5
                                    local.get 3
                                    i32.const 2
                                    i32.shl
                                    i32.const 812336
                                    i32.add
                                    i32.load
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                    local.get 2
                                    i32.load8_u
                                    i32.store16
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    local.set 2
                                    local.get 1
                                    i32.const 1
                                    i32.sub
                                    local.set 1
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.tee 3
                                    i32.const 64
                                    i32.ne
                                    br_if 0 (;@16;)
                                    br 2 (;@14;)
                                  end
                                  unreachable
                                end
                                loop  ;; label = @15
                                  local.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 4
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 1
                                      br 14 (;@3;)
                                    end
                                    local.get 4
                                    i32.load offset=4
                                    local.set 1
                                    local.get 4
                                    i32.load
                                    local.set 2
                                  end
                                  local.get 2
                                  i32.load8_u
                                  local.set 12
                                  local.get 1
                                  i32.const 1
                                  i32.sub
                                  local.tee 6
                                  if (result i32)  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                  else
                                    local.get 0
                                    local.get 4
                                    i32.load offset=12
                                    call_indirect (type 1)
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 1
                                      br 14 (;@3;)
                                    end
                                    local.get 4
                                    i32.load offset=4
                                    local.set 6
                                    local.get 4
                                    i32.load
                                  end
                                  local.set 2
                                  local.get 5
                                  local.get 3
                                  i32.const 2
                                  i32.shl
                                  i32.const 812336
                                  i32.add
                                  i32.load
                                  i32.const 1
                                  i32.shl
                                  i32.add
                                  local.get 2
                                  i32.load8_u
                                  local.get 12
                                  i32.const 8
                                  i32.shl
                                  i32.or
                                  i32.store16
                                  local.get 2
                                  i32.const 1
                                  i32.add
                                  local.set 2
                                  local.get 6
                                  i32.const 1
                                  i32.sub
                                  local.set 1
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.tee 3
                                  i32.const 64
                                  i32.ne
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 0
                              i32.load
                              local.tee 3
                              i32.load offset=104
                              i32.const 2
                              i32.ge_s
                              if  ;; label = @14
                                local.get 3
                                local.get 5
                                v128.load16x4_u align=2
                                v128.store offset=24 align=4
                                local.get 5
                                v128.load16x4_u offset=8 align=2
                                local.set 32
                                local.get 3
                                i32.const 93
                                i32.store offset=20
                                local.get 3
                                local.get 32
                                v128.store offset=40 align=4
                                local.get 0
                                i32.const 2
                                local.get 3
                                i32.load offset=4
                                call_indirect (type 2)
                                local.get 0
                                i32.load
                                local.tee 3
                                local.get 5
                                v128.load16x4_u offset=16 align=2
                                v128.store offset=24 align=4
                                local.get 5
                                v128.load16x4_u offset=24 align=2
                                local.set 32
                                local.get 3
                                i32.const 93
                                i32.store offset=20
                                local.get 3
                                local.get 32
                                v128.store offset=40 align=4
                                local.get 0
                                i32.const 2
                                local.get 3
                                i32.load offset=4
                                call_indirect (type 2)
                                local.get 0
                                i32.load
                                local.tee 3
                                local.get 5
                                v128.load16x4_u offset=32 align=2
                                v128.store offset=24 align=4
                                local.get 5
                                v128.load16x4_u offset=40 align=2
                                local.set 32
                                local.get 3
                                i32.const 93
                                i32.store offset=20
                                local.get 3
                                local.get 32
                                v128.store offset=40 align=4
                                local.get 0
                                i32.const 2
                                local.get 3
                                i32.load offset=4
                                call_indirect (type 2)
                                local.get 0
                                i32.load
                                local.tee 3
                                local.get 5
                                v128.load16x4_u offset=48 align=2
                                v128.store offset=24 align=4
                                local.get 5
                                v128.load16x4_u offset=56 align=2
                                local.set 32
                                local.get 3
                                i32.const 93
                                i32.store offset=20
                                local.get 3
                                local.get 32
                                v128.store offset=40 align=4
                                local.get 0
                                i32.const 2
                                local.get 3
                                i32.load offset=4
                                call_indirect (type 2)
                                local.get 0
                                i32.load
                                local.tee 3
                                local.get 5
                                v128.load16x4_u offset=64 align=2
                                v128.store offset=24 align=4
                                local.get 5
                                v128.load16x4_u offset=72 align=2
                                local.set 32
                                local.get 3
                                i32.const 93
                                i32.store offset=20
                                local.get 3
                                local.get 32
                                v128.store offset=40 align=4
                                local.get 0
                                i32.const 2
                                local.get 3
                                i32.load offset=4
                                call_indirect (type 2)
                                local.get 0
                                i32.load
                                local.tee 3
                                local.get 5
                                v128.load16x4_u offset=80 align=2
                                v128.store offset=24 align=4
                                local.get 5
                                v128.load16x4_u offset=88 align=2
                                local.set 32
                                local.get 3
                                i32.const 93
                                i32.store offset=20
                                local.get 3
                                local.get 32
                                v128.store offset=40 align=4
                                local.get 0
                                i32.const 2
                                local.get 3
                                i32.load offset=4
                                call_indirect (type 2)
                                local.get 0
                                i32.load
                                local.tee 3
                                local.get 5
                                v128.load16x4_u offset=96 align=2
                                v128.store offset=24 align=4
                                local.get 5
                                v128.load16x4_u offset=104 align=2
                                local.set 32
                                local.get 3
                                i32.const 93
                                i32.store offset=20
                                local.get 3
                                local.get 32
                                v128.store offset=40 align=4
                                local.get 0
                                i32.const 2
                                local.get 3
                                i32.load offset=4
                                call_indirect (type 2)
                                local.get 0
                                i32.load
                                local.tee 3
                                local.get 5
                                v128.load16x4_u offset=112 align=2
                                v128.store offset=24 align=4
                                local.get 5
                                v128.load16x4_u offset=120 align=2
                                local.set 32
                                local.get 3
                                i32.const 93
                                i32.store offset=20
                                local.get 3
                                local.get 32
                                v128.store offset=40 align=4
                                local.get 0
                                i32.const 2
                                local.get 3
                                i32.load offset=4
                                call_indirect (type 2)
                              end
                              i32.const -65
                              i32.const -129
                              local.get 7
                              i32.const 16
                              i32.lt_u
                              select
                              local.get 9
                              i32.add
                              local.tee 9
                              i32.const 0
                              i32.gt_s
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 9
                          if  ;; label = @12
                            local.get 0
                            i32.load
                            local.tee 3
                            i32.const 11
                            i32.store offset=20
                            local.get 0
                            local.get 3
                            i32.load
                            call_indirect (type 0)
                          end
                          local.get 4
                          local.get 1
                          i32.store offset=4
                          local.get 4
                          local.get 2
                          i32.store
                          br 9 (;@2;)
                        end
                        local.get 0
                        i32.load offset=24
                        local.tee 1
                        i32.load offset=4
                        local.tee 2
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          i32.load offset=12
                          call_indirect (type 1)
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 1
                            br 9 (;@3;)
                          end
                          local.get 1
                          i32.load offset=4
                          local.set 2
                        end
                        local.get 1
                        i32.load
                        local.tee 4
                        i32.load8_u
                        local.set 3
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.tee 2
                        if (result i32)  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.add
                        else
                          local.get 0
                          local.get 1
                          i32.load offset=12
                          call_indirect (type 1)
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 1
                            br 9 (;@3;)
                          end
                          local.get 1
                          i32.load offset=4
                          local.set 2
                          local.get 1
                          i32.load
                        end
                        local.set 4
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.set 2
                        local.get 4
                        i32.load8_u
                        local.get 3
                        i32.const 8
                        i32.shl
                        i32.or
                        i32.const 4
                        i32.ne
                        if  ;; label = @11
                          local.get 0
                          i32.load
                          local.tee 3
                          i32.const 11
                          i32.store offset=20
                          local.get 0
                          local.get 3
                          i32.load
                          call_indirect (type 0)
                        end
                        local.get 2
                        if (result i32)  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.add
                        else
                          local.get 0
                          local.get 1
                          i32.load offset=12
                          call_indirect (type 1)
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 1
                            br 9 (;@3;)
                          end
                          local.get 1
                          i32.load offset=4
                          local.set 2
                          local.get 1
                          i32.load
                        end
                        local.tee 3
                        i32.load8_u
                        local.set 5
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.tee 4
                        if (result i32)  ;; label = @11
                          local.get 3
                          i32.const 1
                          i32.add
                        else
                          local.get 0
                          local.get 1
                          i32.load offset=12
                          call_indirect (type 1)
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 1
                            br 9 (;@3;)
                          end
                          local.get 1
                          i32.load offset=4
                          local.set 4
                          local.get 1
                          i32.load
                        end
                        local.tee 2
                        i32.load8_u
                        local.set 3
                        local.get 0
                        i32.load
                        local.tee 6
                        i32.const 82
                        i32.store offset=20
                        local.get 6
                        local.get 3
                        local.get 5
                        i32.const 8
                        i32.shl
                        i32.or
                        local.tee 3
                        i32.store offset=24
                        local.get 0
                        i32.const 1
                        local.get 0
                        i32.load
                        i32.load offset=4
                        call_indirect (type 2)
                        local.get 0
                        local.get 3
                        i32.store offset=276
                        local.get 1
                        local.get 4
                        i32.const 1
                        i32.sub
                        i32.store offset=4
                        local.get 1
                        local.get 2
                        i32.const 1
                        i32.add
                        i32.store
                        br 8 (;@2;)
                      end
                      local.get 0
                      local.get 0
                      i32.load offset=440
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const 864
                      i32.sub
                      i32.load
                      call_indirect (type 1)
                      br_if 7 (;@2;)
                      i32.const 0
                      local.set 1
                      br 6 (;@3;)
                    end
                    local.get 0
                    local.get 0
                    i32.load offset=440
                    i32.load offset=28
                    call_indirect (type 1)
                    br_if 6 (;@2;)
                    i32.const 0
                    local.set 1
                    br 5 (;@3;)
                  end
                  local.get 0
                  i32.load
                  local.tee 2
                  local.get 1
                  i32.store offset=24
                  local.get 2
                  i32.const 92
                  i32.store offset=20
                  local.get 0
                  i32.const 1
                  local.get 0
                  i32.load
                  i32.load offset=4
                  call_indirect (type 2)
                  br 5 (;@2;)
                end
                local.get 0
                i32.load offset=24
                local.tee 4
                i32.load offset=4
                local.tee 2
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  i32.load offset=12
                  call_indirect (type 1)
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 1
                    br 5 (;@3;)
                  end
                  local.get 4
                  i32.load offset=4
                  local.set 2
                end
                local.get 4
                i32.load
                local.tee 1
                i32.load8_u
                local.set 5
                local.get 2
                i32.const 1
                i32.sub
                local.tee 3
                if (result i32)  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.add
                else
                  local.get 0
                  local.get 4
                  i32.load offset=12
                  call_indirect (type 1)
                  i32.eqz
                  if  ;; label = @8
                    i32.const 0
                    local.set 1
                    br 5 (;@3;)
                  end
                  local.get 4
                  i32.load offset=4
                  local.set 3
                  local.get 4
                  i32.load
                end
                local.tee 2
                i32.load8_u
                local.set 1
                local.get 0
                i32.load
                local.tee 6
                i32.const 91
                i32.store offset=20
                local.get 6
                local.get 0
                i32.load offset=416
                i32.store offset=24
                local.get 0
                i32.load
                local.get 1
                local.get 5
                i32.const 8
                i32.shl
                i32.or
                local.tee 1
                i32.const 2
                i32.sub
                local.tee 5
                i32.store offset=28
                local.get 0
                i32.const 1
                local.get 0
                i32.load
                i32.load offset=4
                call_indirect (type 2)
                local.get 4
                local.get 3
                i32.const 1
                i32.sub
                i32.store offset=4
                local.get 4
                local.get 2
                i32.const 1
                i32.add
                i32.store
                local.get 1
                i32.const 3
                i32.lt_u
                br_if 4 (;@2;)
                local.get 0
                local.get 5
                local.get 0
                i32.load offset=24
                i32.load offset=16
                call_indirect (type 2)
                br 4 (;@2;)
              end
              local.get 0
              i32.load
              local.tee 2
              local.get 1
              i32.store offset=24
              local.get 2
              i32.const 68
              i32.store offset=20
              local.get 0
              local.get 0
              i32.load
              i32.load
              call_indirect (type 0)
              br 3 (;@2;)
            end
            i32.const 0
            local.set 1
            local.get 0
            i32.const 0
            i32.const 0
            i32.const 0
            call $fn_1665
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          i32.const 0
          local.set 1
        end
        local.get 14
        i32.const 256
        i32.add
        global.set 0
        local.get 1
        return
      end
      i32.const 0
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=416
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 7551
  ;; Public source: read_restart_marker | third_party/externals/libjpeg-turbo/src/jdmarker.c | match: exact
  ;; Initial table slot: 5495
  (func $fn_7551 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=416
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
        else
          local.get 0
          call $fn_3033
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=416
        end
        local.get 0
        i32.load offset=440
        i32.load offset=20
        local.tee 1
        i32.const 208
        i32.add
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load
          local.tee 2
          local.get 1
          i32.store offset=24
          local.get 2
          i32.const 98
          i32.store offset=20
          local.get 0
          i32.const 3
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 2)
          local.get 0
          i32.const 0
          i32.store offset=416
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        local.get 0
        i32.load offset=24
        i32.load offset=20
        call_indirect (type 3)
        br_if 1 (;@1;)
      end
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=440
    local.tee 0
    local.get 0
    i32.load offset=20
    i32.const 1
    i32.add
    i32.const 7
    i32.and
    i32.store offset=20
    i32.const 1)
  ;; Function 7552
  ;; Public source: skip_variable | third_party/externals/libjpeg-turbo/src/jdmarker.c | match: exact
  ;; Initial table slot: 5494
  (func $fn_7552 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 1
    i32.load offset=4
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 1
      i32.load offset=4
      local.set 2
    end
    local.get 1
    i32.load
    local.tee 3
    i32.load8_u
    local.set 4
    local.get 2
    i32.const 1
    i32.sub
    local.tee 5
    if (result i32)  ;; label = @1
      local.get 3
      i32.const 1
      i32.add
    else
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 1
      i32.load offset=4
      local.set 5
      local.get 1
      i32.load
    end
    local.tee 2
    i32.load8_u
    local.set 3
    local.get 0
    i32.load
    local.tee 6
    i32.const 91
    i32.store offset=20
    local.get 6
    local.get 0
    i32.load offset=416
    i32.store offset=24
    local.get 0
    i32.load
    local.get 3
    local.get 4
    i32.const 8
    i32.shl
    i32.or
    local.tee 3
    i32.const 2
    i32.sub
    local.tee 4
    i32.store offset=28
    local.get 0
    i32.const 1
    local.get 0
    i32.load
    i32.load offset=4
    call_indirect (type 2)
    local.get 1
    local.get 5
    i32.const 1
    i32.sub
    i32.store offset=4
    local.get 1
    local.get 2
    i32.const 1
    i32.add
    i32.store
    local.get 3
    i32.const 3
    i32.ge_u
    if  ;; label = @1
      local.get 0
      local.get 4
      local.get 0
      i32.load offset=24
      i32.load offset=16
      call_indirect (type 2)
    end
    i32.const 1)
  ;; Function 7553
  ;; Public source: jpeg_resync_to_restart | third_party/externals/libjpeg-turbo/src/jdmarker.c | match: exact
  ;; Initial table slot: 5505
  (func $fn_7553 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 3
    local.get 0
    i32.load offset=416
    local.tee 2
    i32.store offset=24
    local.get 3
    i32.const 121
    i32.store offset=20
    local.get 0
    i32.load
    local.get 1
    i32.store offset=28
    local.get 0
    i32.const -1
    local.get 0
    i32.load
    i32.load offset=4
    call_indirect (type 2)
    local.get 1
    i32.const 6
    i32.add
    i32.const 7
    i32.and
    i32.const 208
    i32.or
    local.set 3
    local.get 1
    i32.const 1
    i32.sub
    i32.const 7
    i32.and
    i32.const 208
    i32.or
    local.set 4
    local.get 1
    i32.const 2
    i32.add
    i32.const 7
    i32.and
    i32.const 208
    i32.or
    local.set 5
    local.get 1
    i32.const 1
    i32.add
    i32.const 7
    i32.and
    i32.const 208
    i32.or
    local.set 1
    loop  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 192
          i32.lt_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 216
          i32.sub
          i32.const -8
          i32.lt_u
          br_if 1 (;@2;)
          local.get 1
          local.get 2
          i32.eq
          br_if 1 (;@2;)
          local.get 2
          local.get 5
          i32.eq
          br_if 1 (;@2;)
          local.get 2
          local.get 4
          i32.eq
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 1
          local.get 2
          i32.store offset=24
          local.get 1
          i32.const 97
          i32.store offset=20
          local.get 0
          i32.load
          i32.const 1
          i32.store offset=28
          local.get 0
          i32.const 4
          local.get 0
          i32.load
          i32.load offset=4
          call_indirect (type 2)
          local.get 0
          i32.const 0
          i32.store offset=416
          i32.const 1
          return
        end
        local.get 0
        i32.load
        local.tee 6
        local.get 2
        i32.store offset=24
        local.get 6
        i32.const 97
        i32.store offset=20
        local.get 0
        i32.load
        i32.const 2
        i32.store offset=28
        local.get 0
        i32.const 4
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 2)
        local.get 0
        call $fn_3033
        if  ;; label = @3
          local.get 0
          i32.load offset=416
          local.set 2
          br 2 (;@1;)
        else
          i32.const 0
          return
        end
        unreachable
      end
    end
    local.get 0
    i32.load
    local.tee 1
    local.get 2
    i32.store offset=24
    local.get 1
    i32.const 97
    i32.store offset=20
    local.get 0
    i32.load
    i32.const 3
    i32.store offset=28
    local.get 0
    i32.const 4
    local.get 0
    i32.load
    i32.load offset=4
    call_indirect (type 2)
    i32.const 1)
  ;; Function 7554
  ;; Public source: SkJpegBufferedSourceMgr::skipInputBytes(unsigned long, unsigned char const*&, unsigned long&) | src/codec/SkJpegSourceMgr.cpp | match: exact
  ;; Initial table slot: 5493
  (func $fn_7554 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.load
        local.tee 4
        local.get 1
        i32.ge_u
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          local.get 1
          i32.add
          i32.store
          local.get 3
          local.get 4
          local.get 1
          i32.sub
          i32.store
          br 1 (;@2;)
        end
        i32.const 0
        local.get 0
        i32.load offset=4
        local.tee 5
        i32.const 0
        local.get 1
        local.get 4
        i32.sub
        local.tee 1
        local.get 5
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        local.get 1
        i32.ne
        br_if 1 (;@1;)
        drop
        local.get 3
        i32.const 0
        i32.store
        local.get 2
        local.get 0
        i32.load offset=8
        i32.load offset=12
        i32.store
      end
      i32.const 1
    end)
  ;; Function 7555
  ;; Public source: SkJpegBufferedSourceMgr::fillInputBuffer(unsigned char const*&, unsigned long&) | src/codec/SkJpegSourceMgr.cpp | match: exact
  ;; Initial table slot: 5492
  (func $fn_7555 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 3
    local.get 0
    i32.load offset=8
    local.tee 4
    i32.load offset=12
    local.get 4
    i32.load offset=16
    local.get 3
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    local.tee 3
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=8
      i32.load offset=12
      i32.store
      local.get 2
      local.get 3
      i32.store
    end
    local.get 3
    i32.const 0
    i32.ne)
  ;; Function 7556
  ;; Initial table slot: 5491
  (func $fn_7556 (type 4) (param i32 i32 i32)
    local.get 1
    local.get 0
    i32.load offset=8
    i32.load offset=12
    i32.store
    local.get 2
    i32.const 0
    i32.store)
  ;; Function 7557
  ;; Initial table slot: 5490
  (func $fn_7557 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1828868
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    local.get 0
    call $free)
  ;; Function 7558
  ;; Initial table slot: 5489
  (func $fn_7558 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1828868
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=8
        local.get 2
        call_indirect (type 2)
      end
      local.get 1
      call $free
    end
    local.get 0)
  ;; Function 7559
  ;; Public source: portable::load_f32_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 352
  (func $fn_7559 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 2
    local.get 3
    i32.load offset=4
    i32.mul
    i32.const 4
    i32.shl
    i32.add
    local.get 1
    i32.const 4
    i32.shl
    i32.add
    local.tee 1
    v128.load align=1
    local.tee 4
    local.get 1
    v128.load offset=16 align=1
    local.tee 5
    i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
    local.get 1
    v128.load offset=32 align=1
    local.tee 6
    local.get 1
    v128.load offset=48 align=1
    local.tee 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 4
    local.get 5
    i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 4
    local.get 5
    i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 4
    local.get 5
    i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7560
  ;; Public source: SkJpegMemorySourceMgr::skipInputBytes(unsigned long, unsigned char const*&, unsigned long&) | src/codec/SkJpegSourceMgr.cpp | match: exact
  ;; Initial table slot: 5488
  (func $fn_7560 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 1
    local.get 3
    i32.load
    local.tee 0
    i32.le_u
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      local.get 1
      i32.add
      i32.store
      local.get 3
      local.get 0
      local.get 1
      i32.sub
      i32.store
    end
    local.get 0
    local.get 1
    i32.ge_u)
  ;; Function 7561
  ;; Public source: SkJpegMemorySourceMgr::initSource(unsigned char const*&, unsigned long&) | src/codec/SkJpegSourceMgr.cpp | match: exact
  ;; Initial table slot: 5486
  (func $fn_7561 (type 4) (param i32 i32 i32)
    local.get 1
    local.get 0
    i32.load offset=4
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=48
    call_indirect (type 1)
    i32.store
    local.get 2
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=44
    call_indirect (type 1)
    i32.store)
  ;; Function 7562
  ;; Public source: SkPngInterlacedDecoder::decode(int*) | src/codec/SkPngCodec.cpp | match: exact
  ;; Initial table slot: 5483
  (func $fn_7562 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    call $fn_2333
    local.set 6
    local.get 0
    i32.load offset=1388
    local.tee 3
    i32.eqz
    if  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store
      end
      i32.const 1
      i32.const 2
      local.get 6
      select
      return
    end
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=1192
          local.tee 2
          if  ;; label = @4
            i32.const 1
            local.get 2
            i32.load offset=4
            local.tee 4
            local.get 0
            i32.load offset=1376
            local.get 0
            i32.load offset=1372
            i32.sub
            i32.const 1
            i32.add
            local.tee 2
            i32.gt_s
            br_if 2 (;@2;)
            drop
            local.get 4
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          i32.const 1
          local.set 4
          i32.const 1
          local.get 0
          i32.load offset=1376
          local.get 0
          i32.load offset=1372
          i32.sub
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 1 (;@2;)
          drop
          local.get 2
          i32.const 1
          i32.add
          local.set 2
        end
        local.get 2
        local.get 4
        i32.div_s
      end
      local.set 7
      local.get 4
      i32.const 2
      i32.div_s
      local.set 2
      local.get 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.ge_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=1380
      local.set 3
      loop  ;; label = @2
        local.get 0
        local.get 3
        local.get 0
        i32.load offset=1400
        local.get 0
        i32.load offset=1396
        local.get 2
        i32.mul
        i32.add
        call $fn_2334
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 7
        i32.ge_s
        br_if 1 (;@1;)
        local.get 3
        local.get 0
        i32.load offset=1384
        i32.add
        local.set 3
        local.get 2
        local.get 4
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=1388
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    i32.const 0
    local.set 2
    local.get 6
    local.get 0
    i32.load8_u offset=1392
    i32.and
    if (result i32)  ;; label = @1
      i32.const 0
    else
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 5
        i32.store
      end
      i32.const 1
      i32.const 2
      local.get 6
      select
    end)
  ;; Function 7563
  ;; Initial table slot: 5482
  (func $fn_7563 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    local.get 0
    i32.load offset=1356
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load offset=1352
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=12
      local.set 6
    end
    local.get 0
    local.get 6
    i32.store offset=1396
    i32.const 8
    local.set 5
    block  ;; label = @1
      local.get 6
      i64.extend_i32_u
      local.get 2
      local.get 1
      i32.sub
      i32.const 1
      i32.add
      i64.extend_i32_u
      i64.mul
      local.tee 7
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        i32.wrap_i64
        local.tee 6
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 6
          br 1 (;@2;)
        end
        local.get 6
        i32.const 1
        call $fn_3571
        local.tee 6
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=1400
      local.set 5
      local.get 0
      local.get 6
      i32.store offset=1400
      local.get 5
      if  ;; label = @2
        local.get 5
        call $free_if_nonzero_208
      end
      i32.const 0
      local.set 5
      local.get 0
      i32.const 0
      i32.store8 offset=1392
      local.get 0
      i32.load offset=1352
      local.get 0
      i32.const 0
      i32.const 5464
      i32.const 0
      call $fn_1916
      local.get 0
      i32.const 0
      i32.store offset=1388
      local.get 0
      local.get 4
      i32.store offset=1384
      local.get 0
      local.get 3
      i32.store offset=1380
      local.get 0
      local.get 2
      i32.store offset=1376
      local.get 0
      local.get 1
      i32.store offset=1372
    end
    local.get 5)
  ;; Function 7564
  ;; Initial table slot: 5464
  (func $fn_7564 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 2
      local.get 0
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=188
      else
        i32.const 0
      end
      local.tee 0
      i32.load offset=1372
      local.tee 4
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=1376
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=1392
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=1400
      local.get 0
      i32.load offset=1396
      local.get 2
      local.get 4
      i32.sub
      i32.mul
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=1352
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 4
        i32.const 1
        call $fn_3466
      end
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=1388
        i32.const 1
        i32.add
        i32.store offset=1388
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=1368
      i32.const 1
      i32.sub
      local.get 3
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=1376
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=1392
      local.get 0
      i32.load offset=8
      i32.const 1
      i32.sub
      local.get 2
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=1192
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=1352
      i32.const 1735
      i32.const 156
      call $fn_1782
      i32.const 2
      call $via_image_encode_to_bytes_484
      unreachable
    end)
  ;; Function 7565
  ;; Initial table slot: 5481
  (func $fn_7565 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=8
    local.set 6
    local.get 0
    i32.load offset=1356
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load offset=1352
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=12
      local.set 4
    end
    local.get 0
    local.get 4
    i32.store offset=1396
    i32.const 8
    local.set 5
    block  ;; label = @1
      local.get 4
      i64.extend_i32_u
      local.get 6
      i64.extend_i32_u
      i64.mul
      local.tee 9
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 9
        i32.wrap_i64
        local.tee 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 4
          br 1 (;@2;)
        end
        local.get 4
        i32.const 1
        call $fn_3571
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=1400
      local.set 5
      local.get 0
      local.get 4
      i32.store offset=1400
      local.get 5
      if  ;; label = @2
        local.get 5
        call $free_if_nonzero_208
      end
      i32.const 0
      local.set 5
      local.get 0
      i32.const 0
      i32.store8 offset=1392
      local.get 0
      i32.load offset=1352
      local.get 0
      i32.const 0
      i32.const 5464
      i32.const 0
      call $fn_1916
      local.get 0
      i32.const 0
      i32.store offset=1388
      local.get 0
      local.get 6
      i32.const 1
      i32.sub
      i32.store offset=1376
      local.get 0
      i32.const 0
      i32.store offset=1372
      local.get 0
      call $fn_2333
      local.set 7
      local.get 0
      i32.load offset=1388
      local.tee 4
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=1400
        local.set 6
        loop  ;; label = @3
          local.get 0
          local.get 1
          local.get 6
          call $fn_2334
          local.get 1
          local.get 2
          i32.add
          local.set 1
          local.get 6
          local.get 0
          i32.load offset=1396
          i32.add
          local.set 6
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 0
          i32.load offset=1388
          local.tee 4
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 7
      local.get 0
      i32.load8_u offset=1392
      i32.and
      br_if 0 (;@1;)
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 4
        i32.store
      end
      i32.const 1
      i32.const 2
      local.get 7
      select
      local.set 5
    end
    local.get 5)
  ;; Function 7566
  ;; Initial table slot: 5480
  (func $fn_7566 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=1400
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=1400
    local.get 0
    i32.const 1828688
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 2
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 1828384
    i32.store
    local.get 0
    i32.load offset=1352
    local.tee 2
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=1356
      i32.store offset=8
      local.get 0
      i64.const 0
      i64.store offset=1352 align=4
      local.get 1
      i32.const 12
      i32.add
      local.get 1
      i32.const 8
      i32.add
      i32.const 0
      call $fn_1777
    end
    local.get 0
    call $fn_1914
    call $free
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7567
  ;; Initial table slot: 5479
  (func $fn_7567 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.load offset=1400
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=1400
    local.get 0
    i32.const 1828688
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 2
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 1828384
    i32.store
    local.get 0
    i32.load offset=1352
    local.tee 2
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=1356
      i32.store offset=8
      local.get 0
      i64.const 0
      i64.store offset=1352 align=4
      local.get 1
      i32.const 12
      i32.add
      local.get 1
      i32.const 8
      i32.add
      i32.const 0
      call $fn_1777
    end
    local.get 0
    call $fn_1914
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7568
  ;; Public source: SkPngNormalDecoder::decode(int*) | src/codec/SkPngCodec.cpp | match: exact
  ;; Initial table slot: 5478
  (func $fn_7568 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=1192
    local.tee 2
    if  ;; label = @1
      local.get 0
      block (result i32)  ;; label = @2
        i32.const 1
        local.get 2
        i32.load offset=4
        local.tee 2
        local.get 0
        i32.load offset=1384
        local.get 0
        i32.load offset=1380
        i32.sub
        i32.const 1
        i32.add
        local.tee 3
        i32.gt_s
        br_if 0 (;@2;)
        drop
        i32.const 0
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        drop
        local.get 3
        local.get 2
        i32.div_s
      end
      i32.store offset=1388
    end
    block (result i32)  ;; label = @1
      local.get 0
      call $fn_2333
      local.tee 2
      if  ;; label = @2
        i32.const 0
        local.get 0
        i32.load offset=1368
        local.get 0
        i32.load offset=1388
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=1368
        i32.store
      end
      i32.const 1
      i32.const 2
      local.get 2
      select
    end)
  ;; Function 7569
  ;; Initial table slot: 5463
  (func $fn_7569 (type 6) (param i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      local.get 0
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=188
      else
        i32.const 0
      end
      local.tee 0
      i32.load offset=1380
      local.tee 3
      i32.lt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=1192
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 3
          i32.sub
          local.get 4
          i32.load offset=4
          local.tee 2
          i32.const -2
          i32.div_s
          i32.add
          local.get 2
          i32.rem_s
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=1368
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=1372
        local.get 0
        i32.load offset=1376
        local.get 0
        i32.load offset=1368
        i32.mul
        i32.add
        local.get 1
        call $fn_2334
        local.get 0
        local.get 0
        i32.load offset=1368
        i32.const 1
        i32.add
        local.tee 2
        i32.store offset=1368
      end
      local.get 2
      local.get 0
      i32.load offset=1388
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=1352
      i32.const 1735
      i32.const 156
      call $fn_1782
      i32.const 2
      call $via_image_encode_to_bytes_484
      unreachable
    end)
  ;; Function 7570
  ;; Public source: portable::load_f32(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 351
  (func $fn_7570 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 2
    local.get 3
    i32.load offset=4
    i32.mul
    i32.const 4
    i32.shl
    i32.add
    local.get 1
    i32.const 4
    i32.shl
    i32.add
    local.tee 1
    v128.load align=1
    local.tee 4
    local.get 1
    v128.load offset=16 align=1
    local.tee 5
    i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
    local.get 1
    v128.load offset=32 align=1
    local.tee 6
    local.get 1
    v128.load offset=48 align=1
    local.tee 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 4
    local.get 5
    i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 4
    local.get 5
    i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 4
    local.get 5
    i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
    local.get 6
    local.get 7
    i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7571
  ;; Initial table slot: 5477
  (func $fn_7571 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=1352
    local.get 0
    i32.const 0
    i32.const 5463
    i32.const 0
    call $fn_1916
    local.get 0
    local.get 2
    i32.store offset=1384
    local.get 0
    local.get 1
    i32.store offset=1380
    local.get 0
    local.get 4
    i32.store offset=1376
    local.get 0
    local.get 3
    i32.store offset=1372
    local.get 0
    local.get 2
    local.get 1
    i32.sub
    i32.const 1
    i32.add
    i32.store offset=1388
    local.get 0
    i32.const 0
    i32.store offset=1368
    i32.const 0)
  ;; Function 7572
  ;; Initial table slot: 5462
  (func $fn_7572 (type 6) (param i32 i32 i32 i32)
    local.get 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=188
    else
      i32.const 0
    end
    local.tee 0
    local.get 0
    i32.load offset=1372
    local.get 0
    i32.load offset=1376
    local.get 0
    i32.load offset=1368
    i32.mul
    i32.add
    local.get 1
    call $fn_2334
    local.get 0
    local.get 0
    i32.load offset=1368
    i32.const 1
    i32.add
    i32.store offset=1368)
  ;; Function 7573
  ;; Initial table slot: 5476
  (func $fn_7573 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=8
    local.set 4
    local.get 0
    i32.load offset=1352
    local.get 0
    i32.const 0
    i32.const 5462
    i32.const 0
    call $fn_1916
    local.get 0
    local.get 2
    i32.store offset=1376
    local.get 0
    local.get 1
    i32.store offset=1372
    local.get 0
    local.get 4
    i32.const 1
    i32.sub
    i32.store offset=1384
    local.get 0
    i32.const 0
    i32.store offset=1380
    local.get 0
    i32.const 0
    i32.store offset=1368
    local.get 0
    call $fn_2333
    local.tee 1
    i32.const 0
    local.get 0
    i32.load offset=1368
    local.tee 0
    local.get 4
    i32.eq
    select
    if (result i32)  ;; label = @1
      i32.const 0
    else
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.store
      end
      i32.const 1
      i32.const 2
      local.get 1
      select
    end)
  ;; Function 7574
  ;; Initial table slot: 5475
  (func $fn_7574 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 1828384
    i32.store
    local.get 0
    i32.load offset=1352
    local.tee 2
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=1356
      i32.store offset=8
      local.get 0
      i64.const 0
      i64.store offset=1352 align=4
      local.get 1
      i32.const 12
      i32.add
      local.get 1
      i32.const 8
      i32.add
      i32.const 0
      call $fn_1777
    end
    local.get 0
    call $fn_1914
    call $free
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7575
  ;; Initial table slot: 5465
  (func $fn_7575 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 1828384
    i32.store
    local.get 0
    i32.load offset=1352
    local.tee 2
    if  ;; label = @1
      local.get 1
      local.get 2
      i32.store offset=12
      local.get 1
      local.get 0
      i32.load offset=1356
      i32.store offset=8
      local.get 0
      i64.const 0
      i64.store offset=1352 align=4
      local.get 1
      i32.const 12
      i32.add
      local.get 1
      i32.const 8
      i32.add
      i32.const 0
      call $fn_1777
    end
    local.get 0
    call $fn_1914
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7576
  ;; Initial table slot: 5988
  (func $fn_7576 (type 3) (param i32 i32) (result i32)
    local.get 1
    i32.const 8
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 0
      i64.load align=1
      i64.const 727905341920923785
      i64.eq
    else
      i32.const 0
    end)
  ;; Function 7577
  ;; Initial table slot: 5474
  (func $fn_7577 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 6
        i32.store
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=1184
      local.set 4
      local.get 3
      i32.const 0
      i32.store offset=12
      i32.const 236
      call $allocate_or_abort_207
      local.tee 0
      i32.const 1828360
      i32.store
      local.get 0
      i32.const 1
      i32.store offset=4
      local.get 4
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      i32.const 0
      i32.store8 offset=232
      local.get 0
      i32.const 0
      i32.store8 offset=176
      local.get 0
      i32.const 0
      i32.store8 offset=172
      local.get 0
      i32.const 0
      i32.store8 offset=132
      local.get 0
      i32.const 0
      i32.store8 offset=128
      local.get 0
      i32.const 0
      i32.store8 offset=120
      local.get 0
      i32.const 0
      i32.store offset=116
      local.get 0
      i32.const 0
      i32.store8 offset=112
      local.get 0
      i32.const 0
      i32.store8 offset=12
      local.get 0
      local.get 4
      i32.store offset=8
      local.get 3
      local.get 0
      i32.store offset=8
      local.get 2
      local.get 1
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      i32.const 12
      i32.add
      i32.const 0
      i32.const 0
      call $fn_3034
      local.tee 4
      i32.store
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 7578
  ;; Initial table slot: 5471
  (func $fn_7578 (type 3) (param i32 i32) (result i32)
    local.get 0
    call $fn_4454
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=140
    call_indirect (type 3))
  ;; Function 7579
  ;; Public source: SkPngCodec::onStartIncrementalDecode(SkImageInfo const&, void*, unsigned long, SkCodec::Options const&) | src/codec/SkPngCodec.cpp | match: exact
  ;; Initial table slot: 5470
  (func $fn_7579 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    local.get 4
    call $fn_4452
    local.tee 5
    if (result i32)  ;; label = @1
      local.get 5
    else
      local.get 0
      block (result i32)  ;; label = @2
        local.get 4
        i32.load offset=4
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 12
          i32.add
          local.set 5
          local.get 4
          i32.load offset=4
          br 1 (;@2;)
        end
        local.get 1
        i32.const 16
        i32.add
        local.set 5
        i32.const 0
      end
      local.get 5
      i32.load
      i32.const 1
      i32.sub
      local.get 2
      local.get 3
      local.get 0
      i32.load
      i32.load offset=136
      call_indirect (type 10)
    end)
  ;; Function 7580
  ;; Public source: portable::gather_rgf16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 350
  (func $fn_7580 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load
    local.tee 2
    local.get 1
    v128.load32_splat offset=4
    local.get 1
    v128.load32_splat offset=12
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 5
    local.get 5
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 1
    i32.load8_u offset=80
    i32x4.splat
    local.tee 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.mul
    local.get 1
    v128.load32_splat offset=8
    v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
    i32x4.add
    local.get 5
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    local.get 4
    local.get 4
    v128.const i32x4 0x00800000 0x00800000 0x00800000 0x00800000
    f32x4.lt
    v128.bitselect
    f32x4.pmin
    local.get 5
    i32x4.sub
    i32x4.trunc_sat_f32x4_s
    i32x4.add
    local.tee 4
    i32x4.extract_lane 3
    i32.const 2
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 2
    i32.const 2
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 1
    i32.const 2
    i32.shl
    i32.add
    local.get 2
    local.get 4
    i32x4.extract_lane 0
    i32.const 2
    i32.shl
    i32.add
    v128.load32_zero
    v128.load32_lane 1
    v128.load32_lane 2
    v128.load32_lane 3
    local.tee 4
    v128.const i32x4 0x00007fff 0x00007fff 0x00007fff 0x00007fff
    v128.and
    local.tee 5
    i32.const 13
    i32x4.shl
    local.get 4
    i32.const 16
    i32x4.shl
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x000003ff 0x000003ff 0x000003ff 0x000003ff
    i32x4.gt_u
    v128.bitselect
    local.get 4
    local.get 4
    i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7581
  ;; Public source: SkPngCodec::onGetPixels(SkImageInfo const&, void*, unsigned long, SkCodec::Options const&, int*) | src/codec/SkPngCodec.cpp | match: exact
  ;; Initial table slot: 5467
  (func $fn_7581 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      local.get 4
      call $fn_4452
      local.tee 1
      br_if 0 (;@1;)
      i32.const 9
      local.set 1
      local.get 4
      i32.load offset=4
      br_if 0 (;@1;)
      local.get 0
      call $fn_4454
      local.get 0
      local.get 2
      local.get 3
      local.get 5
      local.get 0
      i32.load
      i32.load offset=132
      call_indirect (type 8)
      local.set 1
    end
    local.get 1)
  ;; Function 7582
  ;; Public source: sk_read_user_chunk(png_struct_def*, png_unknown_chunk_t*) | src/codec/SkPngCodec.cpp | match: exact
  ;; Initial table slot: 5460
  (func $fn_7582 (type 3) (param i32 i32) (result i32)
    i32.const 1
    i32.const -1
    local.get 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=704
    else
      i32.const 0
    end
    local.tee 0
    local.get 1
    local.get 1
    i32.load offset=8
    local.get 1
    i32.load offset=12
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 8)
    select)
  ;; Function 7583
  ;; Initial table slot: 5456
  (func $fn_7583 (type 2) (param i32 i32)
    local.get 0
    i32.const 1735
    i32.const 156
    call $fn_1782
    i32.const 1
    call $via_image_encode_to_bytes_484
    unreachable)
  ;; Function 7584
  ;; Initial table slot: 5468
  (func $fn_7584 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=148
      local.tee 2
      if  ;; label = @2
        i32.const 0
        local.get 2
        local.get 2
        i32.load
        i32.load offset=20
        call_indirect (type 1)
        i32.eqz
        br_if 1 (;@1;)
        drop
      end
      i32.const 1
    end
    if  ;; label = @1
      local.get 0
      i32.load offset=1352
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.store offset=12
        local.get 1
        local.get 0
        i32.load offset=1356
        i32.store offset=8
        local.get 0
        i64.const 0
        i64.store offset=1352 align=4
        local.get 1
        i32.const 12
        i32.add
        local.get 1
        i32.const 8
        i32.add
        i32.const 0
        call $fn_1777
      end
      local.get 0
      i32.load offset=148
      local.get 0
      i32.const 1184
      i32.add
      i32.const 0
      local.get 1
      i32.const 12
      i32.add
      local.get 1
      i32.const 8
      i32.add
      call $fn_3034
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=12
        i32.store offset=1352
        local.get 1
        i32.load offset=8
        local.set 3
        local.get 0
        i32.const 0
        i32.store8 offset=1364
        local.get 0
        local.get 3
        i32.store offset=1356
      end
      local.get 2
      i32.eqz
      local.set 3
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 7585
  ;; Public source: SkPngCodec::onTryGetTrnsChunk() | src/codec/SkPngCodec.cpp | match: exact
  ;; Initial table slot: 5473
  (func $fn_7585 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 1
    i32.load offset=1356
    local.set 3
    local.get 2
    i32.const 12
    i32.add
    local.set 4
    local.get 2
    i32.const 8
    i32.add
    local.set 6
    block  ;; label = @1
      local.get 1
      i32.load offset=1352
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load8_u offset=8
      i32.const 16
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.load8_u offset=25
        i32.const 3
        i32.eq
        if  ;; label = @3
          local.get 4
          if (result i32)  ;; label = @4
            local.get 4
            local.get 3
            i32.load offset=116
            i32.store
            i32.const 16
          else
            i32.const 0
          end
          local.set 5
          br 1 (;@2;)
        end
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        i32.store
      end
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 3
      i32.load16_u offset=22
      i32.store
      i32.const 16
      local.set 5
    end
    block  ;; label = @1
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=12
      local.set 1
      local.get 0
      local.get 2
      i32.load offset=8
      i32.store offset=4
      local.get 0
      local.get 1
      i32.store
      i32.const 1
      local.set 7
    end
    local.get 0
    local.get 7
    i32.store8 offset=8
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7586
  ;; Public source: SkPngCodec::onTryGetPlteChunk() | src/codec/SkPngCodec.cpp | match: exact
  ;; Initial table slot: 5472
  (func $fn_7586 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    block (result i32)  ;; label = @1
      local.get 1
      i32.load offset=1356
      local.set 3
      local.get 2
      i32.const 8
      i32.add
      local.set 4
      block  ;; label = @2
        local.get 1
        i32.load offset=1352
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=8
        i32.const 8
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 3
        i32.load offset=16
        i32.store
        local.get 2
        local.get 3
        i32.load16_u offset=20
        i32.store offset=12
        i32.const 8
        local.set 5
      end
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store8
        i32.const 0
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=8
      local.set 1
      local.get 0
      local.get 2
      i32.load offset=12
      i32.store offset=4
      local.get 0
      local.get 1
      i32.store
      i32.const 1
    end
    i32.store8 offset=8
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 7587
  ;; Initial table slot: 5453
  (func $fn_7587 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 f32 i64)
    global.get 0
    i32.const 496
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load
    local.get 0
    i32.load offset=4
    local.get 4
    i32.const 492
    i32.add
    local.get 4
    i32.const 488
    i32.add
    local.get 4
    i32.const 484
    i32.add
    local.get 4
    i32.const 480
    i32.add
    i32.const 0
    i32.const 0
    i32.const 0
    call $fn_5591
    drop
    block  ;; label = @1
      local.get 4
      i32.load offset=484
      i32.const 16
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.load offset=480
        local.tee 3
        i32.const -5
        i32.and
        br_if 1 (;@1;)
        local.get 4
        i32.const 8
        i32.store offset=484
        local.get 0
        i32.load
        call $fn_5577
      end
      local.get 4
      i32.load offset=480
      local.set 3
    end
    i32.const 1
    local.set 9
    i32.const 1
    local.set 15
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              br_table 2 (;@3;) 3 (;@2;) 1 (;@4;) 0 (;@5;) 4 (;@1;) 3 (;@2;)
            end
            local.get 4
            i32.load offset=484
            i32.const 7
            i32.le_s
            if  ;; label = @5
              local.get 4
              i32.const 8
              i32.store offset=484
              block  ;; label = @6
                local.get 0
                i32.load
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load8_u offset=432
                i32.const 7
                i32.gt_u
                br_if 0 (;@6;)
                local.get 3
                i32.const 8
                i32.store8 offset=433
                local.get 3
                local.get 3
                i32.load offset=216
                i32.const 4
                i32.or
                i32.store offset=216
              end
            end
            local.get 0
            i32.load
            local.get 0
            i32.load offset=4
            i32.const 16
            call $fn_2071
            i32.const 0
            i32.ne
            local.set 15
            i32.const 4
            local.set 9
            br 3 (;@1;)
          end
          local.get 0
          i32.load
          local.get 0
          i32.load offset=4
          i32.const 16
          call $fn_2071
          i32.eqz
          if  ;; label = @4
            i32.const 5
            local.set 9
            i32.const 0
            local.set 15
            br 3 (;@1;)
          end
          local.get 0
          i32.load
          call $fn_2591
          i32.const 6
          local.set 9
          i32.const 2
          local.set 15
          br 2 (;@1;)
        end
        local.get 4
        i32.load offset=484
        i32.const 7
        i32.le_s
        if  ;; label = @3
          local.get 4
          i32.const 8
          i32.store offset=484
          local.get 0
          i32.load
          call $fn_5576
        end
        local.get 0
        i32.load
        local.get 0
        i32.load offset=4
        i32.const 16
        call $fn_2071
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 15
          i32.const 0
          local.set 9
          br 2 (;@1;)
        end
        local.get 0
        i32.load
        call $fn_2591
        i32.const 2
        local.set 15
        br 1 (;@1;)
      end
      i32.const 6
      local.set 9
    end
    i32.const 1
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.load8_u offset=428
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      local.get 8
      i32.load offset=216
      i32.const 2
      i32.or
      i32.store offset=216
      i32.const 7
      local.set 3
    end
    local.get 3
    local.set 8
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 12
        local.get 0
        i32.load offset=4
        local.set 7
        global.get 0
        i32.const 144
        i32.sub
        local.tee 5
        global.set 0
        local.get 5
        i32.const 132
        i32.add
        local.set 10
        local.get 5
        i32.const 128
        i32.add
        local.set 11
        local.get 5
        i32.const 140
        i32.add
        local.set 13
        local.get 5
        i32.const 136
        i32.add
        local.set 14
        i32.const 0
        local.set 3
        block  ;; label = @3
          local.get 12
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 14
          i32.eqz
          br_if 0 (;@3;)
          local.get 13
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.load offset=8
          i32.const 4096
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          local.get 7
          i32.load offset=44
          i32.store
          local.get 13
          local.get 7
          i32.load offset=48
          local.tee 3
          i32.store
          local.get 14
          local.get 3
          i32.load align=1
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
          i32.store
          i32.const 4096
          local.set 3
          local.get 11
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          i32.const 0
          i32.store
        end
        block  ;; label = @3
          local.get 3
          i32.const 4096
          i32.eq
          if  ;; label = @4
            local.get 5
            i32.const 88
            i32.add
            local.get 5
            i32.load offset=140
            local.get 5
            i32.load offset=136
            call $fn_395
            local.get 5
            local.get 5
            i32.load offset=88
            i32.store offset=124
            local.get 5
            i32.const 0
            i32.store offset=88
            local.get 5
            i32.const 124
            i32.add
            call $fn_3080
            local.set 2
            block  ;; label = @5
              local.get 5
              i32.load offset=124
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=4
              local.tee 7
              if  ;; label = @6
                local.get 3
                i32.load offset=12
                local.get 3
                i32.load offset=8
                local.get 7
                call_indirect (type 2)
              end
              local.get 3
              call $free
            end
            local.get 5
            i32.load offset=88
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=4
            local.tee 7
            if  ;; label = @5
              local.get 3
              i32.load offset=12
              local.get 3
              i32.load offset=8
              local.get 7
              call_indirect (type 2)
            end
            local.get 3
            call $free
            br 1 (;@3;)
          end
          local.get 12
          local.get 7
          i32.const 2048
          call $fn_2071
          br_if 0 (;@3;)
          local.get 5
          i32.const 842356
          i32.load
          i32.store offset=120
          local.get 5
          i32.const 842340
          v128.load align=4
          v128.store offset=104 align=8
          local.get 5
          i32.const 842324
          v128.load align=4
          v128.store offset=88 align=8
          local.get 5
          i32.const 48
          i32.add
          local.tee 2
          local.set 3
          local.get 2
          i32.const 4
          i32.or
          local.set 10
          local.get 2
          i32.const 8
          i32.or
          local.set 11
          local.get 2
          i32.const 12
          i32.or
          local.set 13
          local.get 5
          i32.const -64
          i32.sub
          local.set 14
          local.get 5
          i32.const 68
          i32.add
          local.set 16
          local.get 5
          i32.const 72
          i32.add
          local.set 17
          local.get 5
          i32.const 76
          i32.add
          local.set 18
          i32.const 0
          local.set 2
          block  ;; label = @4
            local.get 12
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.load8_u offset=8
            i32.const 4
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            if  ;; label = @5
              local.get 3
              local.get 7
              i32.load offset=260
              i32.store
            end
            local.get 10
            if  ;; label = @5
              local.get 10
              local.get 7
              i32.load offset=264
              i32.store
            end
            local.get 11
            if  ;; label = @5
              local.get 11
              local.get 7
              i32.load offset=236
              i32.store
            end
            local.get 13
            if  ;; label = @5
              local.get 13
              local.get 7
              i32.load offset=240
              i32.store
            end
            local.get 14
            if  ;; label = @5
              local.get 14
              local.get 7
              i32.load offset=244
              i32.store
            end
            local.get 16
            if  ;; label = @5
              local.get 16
              local.get 7
              i32.load offset=248
              i32.store
            end
            local.get 17
            if  ;; label = @5
              local.get 17
              local.get 7
              i32.load offset=252
              i32.store
            end
            i32.const 4
            local.set 2
            local.get 18
            i32.eqz
            br_if 0 (;@4;)
            local.get 18
            local.get 7
            i32.load offset=256
            i32.store
          end
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=56
            f32.convert_i32_s
            f32.const 0x1.4f8b58p-17 (;=1e-05;)
            f32.mul
            local.get 5
            i32.load offset=60
            f32.convert_i32_s
            f32.const 0x1.4f8b58p-17 (;=1e-05;)
            f32.mul
            local.get 5
            i32.load offset=64
            f32.convert_i32_s
            f32.const 0x1.4f8b58p-17 (;=1e-05;)
            f32.mul
            local.get 5
            i32.load offset=68
            f32.convert_i32_s
            f32.const 0x1.4f8b58p-17 (;=1e-05;)
            f32.mul
            local.get 5
            i32.load offset=72
            f32.convert_i32_s
            f32.const 0x1.4f8b58p-17 (;=1e-05;)
            f32.mul
            local.get 5
            i32.load offset=76
            f32.convert_i32_s
            f32.const 0x1.4f8b58p-17 (;=1e-05;)
            f32.mul
            local.get 5
            i32.load offset=48
            f32.convert_i32_s
            f32.const 0x1.4f8b58p-17 (;=1e-05;)
            f32.mul
            local.get 5
            i32.load offset=52
            f32.convert_i32_s
            f32.const 0x1.4f8b58p-17 (;=1e-05;)
            f32.mul
            local.get 5
            i32.const 8
            i32.add
            call $via_images_deferred_from_encoded_data_642
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i32.load offset=40
            i32.store offset=120
            local.get 5
            local.get 5
            v128.load offset=24 align=4
            v128.store offset=104 align=8
            local.get 5
            local.get 5
            v128.load offset=8 align=4
            v128.store offset=88 align=8
          end
          local.get 5
          i32.const 44
          i32.add
          local.set 3
          i32.const 0
          local.set 2
          block  ;; label = @4
            local.get 12
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.load8_u offset=8
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            if  ;; label = @5
              local.get 3
              local.get 7
              i32.load offset=268
              i32.store
            end
            i32.const 1
            local.set 2
          end
          block  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 5
              i32.const 0
              i32.store offset=32
              local.get 5
              i32.const 1065353216
              i32.store offset=12
              local.get 5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=8
              local.get 5
              f32.const 0x1p+0 (;=1;)
              local.get 5
              i32.load offset=44
              f32.convert_i32_s
              f32.const 0x1.4f8b58p-17 (;=1e-05;)
              f32.mul
              f32.div
              f32.store offset=8
              br 1 (;@4;)
            end
            local.get 5
            i32.const 126600
            i32.load
            i32.store offset=32
            local.get 5
            i32.const 126592
            i64.load align=4
            i64.store offset=24
            local.get 5
            i32.const 126576
            v128.load align=4
            v128.store offset=8 align=8
          end
          i32.const 968
          call $allocate_or_abort_207
          local.tee 2
          v128.const i32x4 0x52474220 0x58595a20 0x00000000 0x00000000
          v128.store offset=8 align=4
          local.get 2
          i64.const 0
          i64.store align=4
          local.get 2
          local.get 5
          i64.load offset=8 align=4
          i64.store offset=24 align=4
          local.get 5
          i32.load offset=32
          local.set 3
          local.get 5
          v128.load offset=16 align=4
          local.set 20
          local.get 2
          i32.const 0
          i32.store offset=52
          local.get 2
          local.get 20
          v128.store offset=32 align=4
          local.get 2
          local.get 3
          i32.store offset=48
          local.get 2
          local.get 5
          i64.load offset=8 align=4
          i64.store offset=56 align=4
          local.get 5
          i32.load offset=32
          local.set 3
          local.get 5
          v128.load offset=16 align=4
          local.set 20
          local.get 2
          i32.const 0
          i32.store offset=84
          local.get 2
          i32.const -64
          i32.sub
          local.get 20
          v128.store align=4
          local.get 2
          local.get 3
          i32.store offset=80
          local.get 2
          local.get 5
          i64.load offset=8 align=4
          i64.store offset=88 align=4
          local.get 2
          local.get 5
          v128.load offset=16 align=4
          v128.store offset=96 align=4
          local.get 2
          local.get 5
          i32.load offset=32
          i32.store offset=112
          local.get 2
          local.get 5
          v128.load offset=88 align=4
          v128.store offset=116 align=4
          local.get 2
          local.get 5
          v128.load offset=104 align=4
          v128.store offset=132 align=4
          local.get 2
          local.get 5
          i32.load offset=120
          i32.store offset=148
          local.get 2
          i32.const 152
          i32.add
          i32.const 0
          i32.const 796
          memory.fill
          local.get 2
          i32.const 257
          i32.store16 offset=948
          local.get 2
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=950 align=2
          local.get 2
          i32.const 0
          i32.store16 offset=966
        end
        local.get 5
        i32.const 144
        i32.add
        global.set 0
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 2
              call $fn_1940
              i32.const 1
              i32.sub
              br_table 2 (;@3;) 0 (;@5;) 1 (;@4;)
            end
            local.get 9
            i32.const 1
            i32.gt_u
            br_if 1 (;@3;)
          end
          i32.const 1
          local.set 19
        end
        block  ;; label = @3
          local.get 19
          if  ;; label = @4
            local.get 2
            local.set 6
            br 1 (;@3;)
          end
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 2
            i32.load offset=964
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            br_if 0 (;@4;)
            local.get 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 0)
            block  ;; label = @5
              local.get 3
              i32.load offset=8
              local.tee 5
              if  ;; label = @6
                local.get 3
                local.get 5
                i32.const 1
                i32.sub
                i32.store offset=8
                local.get 5
                br_if 1 (;@5;)
              end
              local.get 3
              local.get 3
              i32.load
              i32.load offset=16
              call_indirect (type 0)
            end
          end
          block  ;; label = @4
            local.get 2
            i32.load offset=956
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4
            local.tee 5
            if  ;; label = @5
              local.get 3
              i32.load offset=12
              local.get 3
              i32.load offset=8
              local.get 5
              call_indirect (type 2)
            end
            local.get 3
            call $free
          end
          local.get 2
          call $free
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load offset=480
              i32.const 2
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 0 (;@5;) 2 (;@3;)
            end
            local.get 0
            i32.load
            local.get 0
            i32.load offset=4
            local.get 4
            i32.const 340
            i32.add
            call $fn_5590
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=340
            local.tee 2
            i32.load8_u offset=4
            i32.const 8
            i32.ne
            br_if 1 (;@3;)
            i32.const 2
            local.get 9
            local.get 2
            i32.load8_u offset=3
            i32.const 1
            i32.eq
            select
            local.set 9
            br 1 (;@3;)
          end
          local.get 0
          i32.load
          local.get 0
          i32.load offset=4
          local.get 4
          i32.const 340
          i32.add
          call $fn_5590
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=340
          local.tee 2
          i32.load8_u
          i32.const 5
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=1
          i32.const 6
          i32.ne
          br_if 0 (;@3;)
          i32.const 3
          local.get 9
          local.get 2
          i32.load8_u offset=2
          i32.const 5
          i32.eq
          select
          local.set 9
        end
        local.get 4
        i32.load offset=492
        local.set 13
        local.get 4
        i32.load offset=488
        local.set 14
        local.get 4
        i32.load offset=484
        local.set 12
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.tee 2
          if  ;; label = @4
            local.get 4
            local.get 2
            i64.load offset=165 align=1
            i64.store offset=269 align=1
            local.get 4
            local.get 2
            v128.load offset=152 align=4
            v128.store offset=256 align=8
            local.get 4
            local.get 2
            v128.load offset=136 align=4
            v128.store offset=240 align=8
            local.get 4
            local.get 2
            v128.load offset=120 align=4
            v128.store offset=224 align=8
            local.get 4
            i32.const 0
            i32.store8 offset=336
            local.get 4
            i32.const 0
            i32.store8 offset=280
            local.get 2
            i32.load8_u offset=232
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            f32.load offset=176
            local.set 23
            local.get 4
            i32.const 0
            i32.store8 offset=332
            local.get 4
            i32.const 0
            i32.store8 offset=284
            local.get 4
            local.get 23
            f32.store offset=280
            local.get 2
            i32.load8_u offset=228
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 4
              local.get 2
              v128.load offset=180 align=4
              v128.store offset=284 align=4
              local.get 4
              local.get 2
              i32.load offset=212
              i32.store offset=316
              local.get 4
              local.get 2
              v128.load offset=196 align=4
              v128.store offset=300 align=4
              local.get 4
              i32.const 0
              i32.store offset=328
              local.get 4
              i64.const 0
              i64.store offset=320
              local.get 2
              i32.load offset=220
              local.tee 10
              local.get 2
              i32.load offset=216
              local.tee 2
              i32.ne
              if  ;; label = @6
                local.get 10
                local.get 2
                i32.sub
                local.tee 5
                i32.const 40
                i32.div_s
                i32.const 107374183
                i32.ge_u
                br_if 5 (;@1;)
                local.get 4
                local.get 5
                call $allocate_or_abort_207
                local.tee 3
                i32.store offset=324
                local.get 4
                local.get 3
                i32.store offset=320
                local.get 4
                local.get 3
                local.get 5
                i32.add
                i32.store offset=328
                loop  ;; label = @7
                  local.get 3
                  local.get 2
                  f32.load
                  f32.store
                  local.get 3
                  local.get 2
                  i64.load offset=4 align=4
                  i64.store offset=4 align=4
                  local.get 2
                  v128.load offset=12 align=4
                  local.set 20
                  local.get 3
                  i32.const 0
                  i32.store offset=36
                  local.get 3
                  i64.const 0
                  i64.store offset=28 align=4
                  local.get 3
                  local.get 20
                  v128.store offset=12 align=4
                  local.get 2
                  i32.load offset=32
                  local.tee 5
                  local.get 2
                  i32.load offset=28
                  local.tee 11
                  i32.ne
                  if  ;; label = @8
                    local.get 5
                    local.get 11
                    i32.sub
                    local.tee 5
                    i32.const 12
                    i32.div_s
                    i32.const 357913942
                    i32.ge_u
                    br_if 7 (;@1;)
                    local.get 3
                    local.get 5
                    call $allocate_or_abort_207
                    local.tee 7
                    i32.store offset=32
                    local.get 3
                    local.get 7
                    i32.store offset=28
                    local.get 3
                    local.get 5
                    local.get 7
                    i32.add
                    local.tee 16
                    i32.store offset=36
                    local.get 5
                    if  ;; label = @9
                      local.get 7
                      local.get 11
                      local.get 5
                      memory.copy
                    end
                    local.get 3
                    local.get 16
                    i32.store offset=32
                  end
                  local.get 3
                  i32.const 40
                  i32.add
                  local.set 3
                  local.get 2
                  i32.const 40
                  i32.add
                  local.tee 2
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 4
                local.get 3
                i32.store offset=324
              end
              local.get 4
              i32.const 1
              i32.store8 offset=332
            end
            local.get 4
            i32.const 1
            i32.store8 offset=336
            br 1 (;@3;)
          end
          local.get 4
          i32.const 224
          i32.add
          i32.const 0
          i32.const 116
          memory.fill
        end
        local.get 4
        i32.const 340
        i32.add
        local.tee 2
        local.get 6
        i32.store offset=20
        local.get 2
        local.get 12
        i32.store8 offset=17
        local.get 2
        local.get 12
        i32.store8 offset=16
        local.get 2
        local.get 15
        i32.store offset=12
        local.get 2
        local.get 9
        i32.store offset=8
        local.get 2
        local.get 14
        i32.store offset=4
        local.get 2
        local.get 13
        i32.store
        local.get 4
        i64.load offset=269 align=1
        local.set 24
        local.get 4
        v128.load offset=256 align=4
        local.set 20
        local.get 4
        v128.load offset=240 align=4
        local.set 21
        local.get 4
        v128.load offset=224 align=4
        local.set 22
        local.get 2
        i32.const 0
        i32.store8 offset=136
        local.get 2
        i32.const 0
        i32.store8 offset=80
        local.get 2
        local.get 22
        v128.store offset=24 align=4
        local.get 2
        local.get 21
        v128.store offset=40 align=4
        local.get 2
        local.get 20
        v128.store offset=56 align=4
        local.get 2
        local.get 24
        i64.store offset=69 align=1
        local.get 4
        i32.load8_u offset=336
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          f32.load offset=280
          local.set 23
          local.get 2
          i32.const 0
          i32.store8 offset=132
          local.get 2
          i32.const 0
          i32.store8 offset=84
          local.get 2
          local.get 23
          f32.store offset=80
          local.get 4
          i32.load8_u offset=332
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 4
            v128.load offset=284 align=4
            v128.store offset=84 align=4
            local.get 2
            local.get 4
            i32.load offset=316
            i32.store offset=116
            local.get 2
            local.get 4
            v128.load offset=300 align=4
            v128.store offset=100 align=4
            local.get 2
            i32.const 0
            i32.store offset=128
            local.get 2
            i64.const 0
            i64.store offset=120 align=4
            local.get 2
            i32.const 120
            i32.add
            local.get 4
            i32.load offset=320
            local.tee 3
            local.get 4
            i32.load offset=324
            local.tee 6
            local.get 6
            local.get 3
            i32.sub
            i32.const 40
            i32.div_s
            call $via_image_encode_to_bytes_3082
            local.get 2
            i32.const 1
            i32.store8 offset=132
          end
          local.get 2
          i32.const 1
          i32.store8 offset=136
        end
        block  ;; label = @3
          local.get 4
          i32.load8_u offset=336
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load8_u offset=332
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=320
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.tee 2
          local.get 4
          i32.load offset=324
          local.tee 3
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              i32.const 12
              i32.sub
              i32.load
              local.tee 2
              if  ;; label = @6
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
              local.get 6
              local.get 3
              i32.const 40
              i32.sub
              local.tee 3
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 4
            i32.load offset=320
            local.set 2
          end
          local.get 4
          local.get 6
          i32.store offset=324
          local.get 4
          i32.load offset=328
          drop
          local.get 2
          call $free
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            i32.const 1
            i32.eq
            if  ;; label = @5
              i32.const 1392
              call $allocate_or_abort_207
              local.get 0
              i32.load offset=8
              local.set 9
              local.get 0
              i32.load offset=12
              local.tee 3
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
              local.get 0
              i32.load offset=12
              local.set 2
              local.get 4
              local.get 3
              i32.store offset=220
              local.get 2
              i32.load offset=116
              local.set 15
              local.get 0
              i32.load offset=4
              local.set 12
              local.get 0
              i32.load
              local.set 10
              local.get 2
              i32.const 0
              i32.store offset=116
              local.get 4
              i32.const 0
              i32.store8 offset=216
              local.get 4
              i32.const 0
              i32.store8 offset=116
              local.get 2
              i32.load8_u offset=112
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 4
                i32.const 116
                i32.add
                local.get 2
                i32.const 12
                i32.add
                i32.const 96
                memory.copy
                local.get 2
                i32.load offset=108
                local.tee 2
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 4
                i32.const 1
                i32.store8 offset=216
                local.get 4
                local.get 2
                i32.store offset=212
              end
              local.get 4
              i32.const 340
              i32.add
              global.get 0
              i32.const 208
              i32.sub
              local.tee 2
              global.set 0
              local.get 4
              i32.const 220
              i32.add
              local.tee 6
              i32.load
              local.set 3
              local.get 6
              i32.const 0
              i32.store
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const 116
                    i32.add
                    local.tee 8
                    i32.load8_u offset=100
                    local.tee 13
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 8
                      i32.load8_u
                      local.set 5
                      local.get 2
                      i32.const 5
                      i32.add
                      local.get 8
                      i32.const 1
                      i32.add
                      local.tee 14
                      i32.const 95
                      memory.copy
                      local.get 8
                      i32.load offset=96
                      local.tee 6
                      br_if 1 (;@8;)
                      local.get 2
                      local.get 3
                      i32.store offset=204
                      local.get 2
                      local.get 5
                      i32.store8 offset=100
                      local.get 2
                      i32.const 100
                      i32.add
                      i32.const 1
                      i32.or
                      local.get 14
                      i32.const 95
                      memory.copy
                      br 2 (;@7;)
                    end
                    local.get 2
                    local.get 3
                    i32.store offset=204
                    local.get 2
                    i32.const 0
                    i32.store8 offset=200
                    local.get 2
                    i32.const 0
                    i32.store8 offset=100
                    br 2 (;@6;)
                  end
                  local.get 6
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                  local.get 2
                  local.get 3
                  i32.store offset=204
                  local.get 2
                  local.get 5
                  i32.store8 offset=100
                  local.get 2
                  i32.const 100
                  i32.add
                  i32.const 1
                  i32.or
                  local.get 2
                  i32.const 5
                  i32.add
                  i32.const 95
                  memory.copy
                  local.get 6
                  i32.const 1
                  i32.atomic.rmw.add
                  drop
                end
                local.get 2
                i32.const 1
                i32.store8 offset=200
                local.get 2
                local.get 6
                i32.store offset=196
              end
              local.get 9
              local.get 2
              i32.const 204
              i32.add
              local.get 15
              local.get 2
              i32.const 100
              i32.add
              call $fn_4456
              local.set 3
              block  ;; label = @6
                local.get 2
                i32.load8_u offset=200
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=196
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 8
                call $free
              end
              block  ;; label = @6
                local.get 2
                i32.load offset=204
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 8
                local.get 8
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 3
              i32.const 0
              i32.store8 offset=1364
              local.get 3
              i32.const 0
              i32.store offset=1360
              local.get 3
              local.get 12
              i32.store offset=1356
              local.get 3
              local.get 10
              i32.store offset=1352
              local.get 3
              i32.const 1828384
              i32.store
              block  ;; label = @6
                local.get 6
                i32.eqz
                br_if 0 (;@6;)
                local.get 13
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 6
                call $free
              end
              local.get 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=1368 align=4
              local.get 3
              i32.const 1384
              i32.add
              i32.const 0
              i32.store
              local.get 3
              i32.const 1828536
              i32.store
              local.get 2
              i32.const 208
              i32.add
              global.set 0
              local.get 0
              i32.load offset=16
              local.get 3
              i32.store
              block  ;; label = @6
                local.get 4
                i32.load8_u offset=216
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=212
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                call $free
              end
              local.get 4
              i32.load offset=220
              local.tee 3
              i32.eqz
              br_if 2 (;@3;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            i32.const 1404
            call $allocate_or_abort_207
            local.get 0
            i32.load offset=8
            local.set 15
            local.get 0
            i32.load offset=12
            local.tee 3
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
            local.get 0
            i32.load offset=12
            local.set 2
            local.get 4
            local.get 3
            i32.store offset=112
            local.get 2
            i32.load offset=116
            local.set 12
            local.get 0
            i32.load offset=4
            local.set 10
            local.get 0
            i32.load
            local.set 11
            local.get 2
            i32.const 0
            i32.store offset=116
            local.get 4
            i32.const 0
            i32.store8 offset=108
            local.get 4
            i32.const 0
            i32.store8 offset=8
            local.get 2
            i32.load8_u offset=112
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 4
              i32.const 8
              i32.add
              local.get 2
              i32.const 12
              i32.add
              i32.const 96
              memory.copy
              local.get 2
              i32.load offset=108
              local.tee 2
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.atomic.rmw.add
                drop
              end
              local.get 4
              i32.const 1
              i32.store8 offset=108
              local.get 4
              local.get 2
              i32.store offset=104
            end
            local.get 4
            i32.const 340
            i32.add
            global.get 0
            i32.const 208
            i32.sub
            local.tee 3
            global.set 0
            local.get 4
            i32.const 112
            i32.add
            local.tee 2
            i32.load
            local.set 6
            local.get 2
            i32.const 0
            i32.store
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.const 8
                  i32.add
                  local.tee 5
                  i32.load8_u offset=100
                  local.tee 14
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 5
                    i32.load8_u
                    local.set 7
                    local.get 3
                    i32.const 5
                    i32.add
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 16
                    i32.const 95
                    memory.copy
                    local.get 5
                    i32.load offset=96
                    local.tee 2
                    br_if 1 (;@7;)
                    local.get 3
                    local.get 6
                    i32.store offset=204
                    local.get 3
                    local.get 7
                    i32.store8 offset=100
                    local.get 3
                    i32.const 100
                    i32.add
                    i32.const 1
                    i32.or
                    local.get 16
                    i32.const 95
                    memory.copy
                    br 2 (;@6;)
                  end
                  local.get 3
                  local.get 6
                  i32.store offset=204
                  local.get 3
                  i32.const 0
                  i32.store8 offset=200
                  local.get 3
                  i32.const 0
                  i32.store8 offset=100
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 1
                i32.atomic.rmw.add
                drop
                local.get 3
                local.get 6
                i32.store offset=204
                local.get 3
                local.get 7
                i32.store8 offset=100
                local.get 3
                i32.const 100
                i32.add
                i32.const 1
                i32.or
                local.get 3
                i32.const 5
                i32.add
                i32.const 95
                memory.copy
                local.get 2
                i32.const 1
                i32.atomic.rmw.add
                drop
              end
              local.get 3
              i32.const 1
              i32.store8 offset=200
              local.get 3
              local.get 2
              i32.store offset=196
            end
            local.get 15
            local.get 3
            i32.const 204
            i32.add
            local.get 12
            local.get 3
            i32.const 100
            i32.add
            call $fn_4456
            local.set 6
            block  ;; label = @5
              local.get 3
              i32.load8_u offset=200
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=196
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
              call $free
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=204
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              local.get 5
              i32.load
              i32.load offset=8
              call_indirect (type 0)
            end
            local.get 6
            i32.const 0
            i32.store8 offset=1364
            local.get 6
            i32.const 0
            i32.store offset=1360
            local.get 6
            local.get 10
            i32.store offset=1356
            local.get 6
            local.get 11
            i32.store offset=1352
            local.get 6
            i32.const 1828384
            i32.store
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 14
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              call $free
            end
            local.get 6
            i64.const 0
            i64.store offset=1396 align=4
            local.get 6
            i32.const 0
            i32.store8 offset=1392
            local.get 6
            i32.const 0
            i32.store offset=1388
            local.get 6
            i32.const 0
            i32.store offset=1380
            local.get 6
            i64.const 0
            i64.store offset=1372 align=4
            local.get 6
            local.get 8
            i32.store offset=1368
            local.get 6
            i32.const 1828688
            i32.store
            local.get 3
            i32.const 208
            i32.add
            global.set 0
            local.get 0
            i32.load offset=16
            local.get 6
            i32.store
            block  ;; label = @5
              local.get 4
              i32.load8_u offset=108
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=104
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              call $free
            end
            local.get 4
            i32.load offset=112
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=16
        i32.load
        local.get 1
        i32.store offset=1360
        local.get 4
        i32.const 340
        i32.add
        call $via_image_encode_to_bytes_466
        drop
      end
      local.get 0
      i64.const 0
      i64.store align=4
      local.get 4
      i32.const 496
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 7588
  ;; Public source: portable::store_rgf16(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 349
  (func $fn_7588 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.get 4
    f32x4.abs
    local.tee 12
    i32.const 13
    i32x4.shr_u
    local.get 4
    i32.const 16
    i32x4.shr_u
    v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
    v128.and
    i32x4.add
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 12
    v128.const i32x4 0x387fffff 0x387fffff 0x387fffff 0x387fffff
    i32x4.gt_u
    v128.bitselect
    local.get 5
    f32x4.abs
    local.tee 12
    i32.const 13
    i32x4.shr_u
    local.get 5
    i32.const 16
    i32x4.shr_u
    v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
    v128.and
    i32x4.add
    v128.const i32x4 0x00004000 0x00004000 0x00004000 0x00004000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 12
    v128.const i32x4 0x387fffff 0x387fffff 0x387fffff 0x387fffff
    i32x4.gt_u
    v128.bitselect
    i8x16.shuffle 0 1 16 17 4 5 20 21 8 9 24 25 12 13 28 29
    v128.store align=2
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7589
  ;; Initial table slot: 5461
  (func $fn_7589 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 4112
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load
    local.set 1
    i32.const 1871220
    i32.const 0
    i32.store
    i32.const 1793
    local.get 1
    i32.const 1735
    i32.const 156
    call $host_b
    local.set 5
    i32.const 1871220
    i32.load
    local.set 1
    i32.const 1871220
    i32.const 0
    i32.store
    i32.const -1
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1871224
        i32.load
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load
        local.get 4
        i32.const 4108
        i32.add
        i32.eq
        if (result i32)  ;; label = @3
          local.get 1
          i32.load offset=4
        else
          i32.const 0
        end
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        global.set 1
      end
      global.get 1
      local.set 1
      local.get 2
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 5
        i32.const 1
        i32.store offset=4
        local.get 5
        local.get 4
        i32.const 4108
        i32.add
        i32.store
        i32.const 0
        local.set 1
      end
      block  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.set 1
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 5451
            local.get 1
            i32.const 0
            i32.const 0
            i32.const 0
            i32.const 0
            call $host_ac
            i32.const 1871220
            i32.load
            local.set 1
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 2
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1871224
              i32.load
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load
              local.get 4
              i32.const 4108
              i32.add
              i32.eq
              if (result i32)  ;; label = @6
                local.get 1
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 2
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              global.set 1
            end
            global.get 1
            local.set 1
            local.get 2
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=8
            local.tee 1
            i32.load
            i32.load offset=8
            i32.const 1871220
            i32.const 0
            i32.store
            local.get 1
            local.get 4
            i32.const 8
            call $host_b
            i32.const 1871220
            i32.load
            local.set 1
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 2
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1871224
              i32.load
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load
              local.get 4
              i32.const 4108
              i32.add
              i32.eq
              if (result i32)  ;; label = @6
                local.get 1
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 2
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              global.set 1
            end
            global.get 1
            local.set 1
            local.get 2
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            i32.const 8
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.set 1
            local.get 0
            i32.load
            local.set 2
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 5452
            local.get 2
            local.get 1
            local.get 4
            i32.const 8
            call $host_e
            i32.const 1871220
            i32.load
            local.set 1
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 2
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1871224
              i32.load
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load
              local.get 4
              i32.const 4108
              i32.add
              i32.eq
              if (result i32)  ;; label = @6
                local.get 1
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 2
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              global.set 1
            end
            global.get 1
            local.set 1
            local.get 2
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=8
            local.tee 1
            i32.load
            i32.load offset=8
            i32.const 1871220
            i32.const 0
            i32.store
            local.get 1
            local.get 4
            i32.const 8
            call $host_b
            i32.const 1871220
            i32.load
            local.set 1
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 2
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1871224
              i32.load
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load
              local.get 4
              i32.const 4108
              i32.add
              i32.eq
              if (result i32)  ;; label = @6
                local.get 1
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 2
              i32.eqz
              br_if 4 (;@1;)
              local.get 3
              global.set 1
            end
            global.get 1
            local.set 1
            local.get 2
            i32.const 1
            i32.eq
            br_if 1 (;@3;)
            i32.const 8
            i32.lt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 4
              i32.load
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
              local.set 6
              local.get 4
              i32.load offset=4
              i32.const 1413563465
              i32.eq
              if  ;; label = @6
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const 5453
                local.get 0
                local.get 6
                call $host_d
                i32.const 1871220
                i32.load
                local.set 1
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const -1
                local.set 2
                block  ;; label = @7
                  local.get 1
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1871224
                  i32.load
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load
                  local.get 4
                  i32.const 4108
                  i32.add
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 1
                    i32.load offset=4
                  else
                    i32.const 0
                  end
                  local.tee 2
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 3
                  global.set 1
                end
                i32.const 1
                local.set 3
                global.get 1
                local.set 1
                local.get 2
                i32.const 1
                i32.eq
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 0
              i32.load offset=4
              local.set 1
              local.get 0
              i32.load
              local.set 2
              i32.const 1871220
              i32.const 0
              i32.store
              i32.const 5452
              local.get 2
              local.get 1
              local.get 4
              i32.const 8
              call $host_e
              i32.const 1871220
              i32.load
              local.set 1
              i32.const 1871220
              i32.const 0
              i32.store
              i32.const -1
              local.set 2
              block  ;; label = @6
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1871224
                i32.load
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load
                local.get 4
                i32.const 4108
                i32.add
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 1
                  i32.load offset=4
                else
                  i32.const 0
                end
                local.tee 2
                i32.eqz
                br_if 5 (;@1;)
                local.get 3
                global.set 1
              end
              global.get 1
              local.set 1
              local.get 2
              i32.const 1
              i32.eq
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=8
              local.set 5
              local.get 6
              i32.const 4
              i32.add
              local.tee 2
              if  ;; label = @6
                local.get 0
                i32.load offset=4
                local.set 9
                local.get 0
                i32.load
                local.set 10
                loop  ;; label = @7
                  local.get 5
                  i32.load
                  i32.load offset=8
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  local.get 5
                  local.get 4
                  i32.const 4096
                  local.get 2
                  local.get 2
                  i32.const 4096
                  i32.ge_u
                  select
                  local.tee 7
                  call $host_b
                  local.set 8
                  i32.const 1871220
                  i32.load
                  local.set 1
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 6
                  block  ;; label = @8
                    local.get 1
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load
                    local.get 4
                    i32.const 4108
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 1
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 6
                    i32.eqz
                    br_if 7 (;@1;)
                    local.get 3
                    global.set 1
                  end
                  global.get 1
                  local.set 1
                  local.get 6
                  i32.const 1
                  i32.eq
                  br_if 4 (;@3;)
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 5452
                  local.get 10
                  local.get 9
                  local.get 4
                  local.get 8
                  call $host_e
                  i32.const 1871220
                  i32.load
                  local.set 1
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 6
                  block  ;; label = @8
                    local.get 1
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load
                    local.get 4
                    i32.const 4108
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 1
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 6
                    i32.eqz
                    br_if 7 (;@1;)
                    local.get 3
                    global.set 1
                  end
                  global.get 1
                  local.set 1
                  local.get 6
                  i32.const 1
                  i32.eq
                  br_if 4 (;@3;)
                  local.get 7
                  local.get 8
                  i32.gt_u
                  br_if 3 (;@4;)
                  local.get 2
                  local.get 7
                  i32.sub
                  local.tee 2
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.load offset=8
                local.set 5
              end
              local.get 5
              i32.load
              i32.load offset=8
              i32.const 1871220
              i32.const 0
              i32.store
              local.get 5
              local.get 4
              i32.const 8
              call $host_b
              i32.const 1871220
              i32.load
              local.set 1
              i32.const 1871220
              i32.const 0
              i32.store
              i32.const -1
              local.set 2
              block  ;; label = @6
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1871224
                i32.load
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load
                local.get 4
                i32.const 4108
                i32.add
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 1
                  i32.load offset=4
                else
                  i32.const 0
                end
                local.tee 2
                i32.eqz
                br_if 5 (;@1;)
                local.get 3
                global.set 1
              end
              global.get 1
              local.set 1
              local.get 2
              i32.const 1
              i32.eq
              br_if 2 (;@3;)
              i32.const 7
              i32.gt_u
              br_if 0 (;@5;)
            end
          end
        end
        i32.const 0
        local.set 3
      end
      local.get 4
      i32.const 4112
      i32.add
      global.set 0
      local.get 3
      return
    end
    local.get 1
    local.get 3
    call $via_image_encode_to_bytes_484
    unreachable)
  ;; Function 7590
  ;; Initial table slot: 5449
  (func $fn_7590 (type 0) (param i32)
    local.get 0
    call $fn_4453
    call $free)
  ;; Function 7591
  ;; Initial table slot: 5450
  (func $fn_7591 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 4
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        i32.load
        i32.load offset=12
        call_indirect (type 8)
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 15
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      i32.const 75018
      local.get 1
      call $fn_235
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 100
        i32.add
        local.get 2
        local.get 3
        i32.const 0
        call $fn_1360
        local.tee 13
        i32.load offset=4
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 5
        i32.const 0
        i32.store offset=96
        local.get 5
        i64.const 0
        i64.store offset=88
        local.get 5
        i64.const 4611686019492741120
        i64.store offset=80
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
        v128.store offset=64
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
        v128.store offset=48
        local.get 5
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        v128.store offset=32
        local.get 5
        v128.const i32x4 0x40000000 0x40000000 0x40000000 0x3f800000
        v128.store offset=16
        local.get 5
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        v128.store
        global.get 0
        i32.const 96
        i32.sub
        local.tee 1
        global.set 0
        local.get 3
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          local.set 2
          local.get 3
          i32.load offset=16
          local.set 4
          i32.const 12
          call $allocate_or_abort_207
          local.get 2
          local.get 4
          i32.const 0
          call $fn_1360
          local.set 2
          local.get 1
          i32.const 0
          i32.store16 offset=72
          block  ;; label = @4
            local.get 2
            local.get 1
            i32.const 72
            i32.add
            local.tee 6
            i32.const 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load16_u offset=72
            local.tee 4
            i32.const 8
            i32.shl
            local.get 4
            i32.const 8
            i32.shr_u
            i32.or
            i32.store16 offset=72
            local.get 4
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store16 offset=56
            local.get 2
            local.get 1
            i32.const 56
            i32.add
            local.tee 7
            i32.const 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store8 offset=87
            local.get 2
            local.get 1
            i32.const 87
            i32.add
            i32.const 1
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=87
            local.set 10
            local.get 1
            i32.const 0
            i32.store offset=72
            local.get 1
            i32.const 0
            i32.store offset=56
            local.get 2
            local.get 6
            i32.const 4
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            i32.const 4
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load offset=72
            local.tee 4
            i32.const 24
            i32.shl
            local.get 4
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 4
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 4
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            i32.store offset=72
            local.get 2
            local.get 7
            i32.const 4
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            i32.const 4
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=56
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=72
            local.get 1
            i32.const 0
            i32.store offset=72
            local.get 1
            i32.const 0
            i32.store offset=56
            local.get 2
            local.get 6
            i32.const 4
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            i32.const 4
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load offset=72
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
            i32.store offset=72
            local.get 2
            local.get 7
            i32.const 4
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            i32.const 4
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=56
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 10
            i32.const 64
            i32.and
            local.set 12
            f64.convert_i32_u
            local.get 4
            i32.const 24
            i32.shl
            local.get 4
            i32.const 65280
            i32.and
            i32.const 8
            i32.shl
            i32.or
            local.get 4
            i32.const 8
            i32.shr_u
            i32.const 65280
            i32.and
            local.get 4
            i32.const 24
            i32.shr_u
            i32.or
            i32.or
            f64.convert_i32_u
            f64.div
            f32.demote_f64
            local.set 17
            local.get 1
            i32.load offset=72
            local.get 1
            i32.const 0
            i32.store offset=80
            local.get 1
            i64.const 0
            i64.store offset=72
            local.get 1
            i32.const -64
            i32.sub
            i32.const 0
            i32.store
            local.get 1
            i64.const 0
            i64.store offset=56
            local.get 1
            i32.const 0
            i32.store offset=48
            local.get 1
            i64.const 0
            i64.store offset=40
            local.get 1
            i32.const 0
            i32.store offset=32
            local.get 1
            i64.const 0
            i64.store offset=24
            local.get 1
            i32.const 0
            i32.store offset=16
            local.get 1
            i64.const 0
            i64.store offset=8
            f64.convert_i32_u
            local.get 6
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
            f64.convert_i32_u
            f64.div
            f32.demote_f64
            local.set 18
            i32.const 3
            i32.const 1
            local.get 10
            i32.extend8_s
            local.tee 10
            i32.const 0
            i32.lt_s
            select
            local.set 11
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=92
              local.get 1
              i32.const 0
              i32.store offset=88
              local.get 2
              local.get 1
              i32.const 92
              i32.add
              local.tee 8
              i32.const 4
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              i32.const 4
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              local.get 1
              i32.load offset=92
              local.tee 4
              i32.const 24
              i32.shl
              local.get 4
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 4
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=92
              local.get 2
              local.get 1
              i32.const 88
              i32.add
              local.tee 9
              i32.const 4
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              i32.const 4
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              i32.load offset=88
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 7
              i32.const 2
              i32.shl
              local.tee 6
              local.get 1
              i32.const 72
              i32.add
              i32.add
              local.get 1
              i32.load offset=92
              f64.convert_i32_s
              local.get 4
              i32.const 24
              i32.shl
              local.get 4
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 4
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              f64.convert_i32_u
              f64.div
              f32.demote_f64
              f32.store
              local.get 1
              i32.const 0
              i32.store offset=92
              local.get 1
              i32.const 0
              i32.store offset=88
              local.get 2
              local.get 8
              i32.const 4
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              i32.const 4
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              local.get 1
              i32.load offset=92
              local.tee 4
              i32.const 24
              i32.shl
              local.get 4
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 4
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=92
              local.get 2
              local.get 9
              i32.const 4
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              i32.const 4
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              i32.load offset=88
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              i32.const 56
              i32.add
              local.get 6
              i32.add
              local.get 1
              i32.load offset=92
              f64.convert_i32_s
              local.get 4
              i32.const 24
              i32.shl
              local.get 4
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 4
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              f64.convert_i32_u
              f64.div
              f32.demote_f64
              f32.store
              local.get 1
              i32.const 0
              i32.store offset=92
              local.get 1
              i32.const 0
              i32.store offset=88
              local.get 2
              local.get 8
              i32.const 4
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              i32.const 4
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              local.get 1
              i32.load offset=92
              local.tee 4
              i32.const 24
              i32.shl
              local.get 4
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 4
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=92
              local.get 2
              local.get 9
              i32.const 4
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              i32.const 4
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              i32.load offset=88
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              i32.const 40
              i32.add
              local.get 6
              i32.add
              local.get 1
              i32.load offset=92
              f64.convert_i32_u
              local.get 4
              i32.const 24
              i32.shl
              local.get 4
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 4
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              f64.convert_i32_u
              f64.div
              f32.demote_f64
              local.tee 19
              f32.store
              local.get 19
              f32.const 0x0p+0 (;=0;)
              f32.eq
              br_if 1 (;@4;)
              local.get 1
              i32.const 0
              i32.store offset=92
              local.get 1
              i32.const 0
              i32.store offset=88
              local.get 2
              local.get 8
              i32.const 4
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              i32.const 4
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              local.get 1
              i32.load offset=92
              local.tee 4
              i32.const 24
              i32.shl
              local.get 4
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 4
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=92
              local.get 2
              local.get 9
              i32.const 4
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              i32.const 4
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              i32.load offset=88
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              i32.const 24
              i32.add
              local.get 6
              i32.add
              local.get 1
              i32.load offset=92
              f64.convert_i32_s
              local.get 4
              i32.const 24
              i32.shl
              local.get 4
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 4
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              f64.convert_i32_u
              f64.div
              f32.demote_f64
              f32.store
              local.get 1
              i32.const 0
              i32.store offset=92
              local.get 1
              i32.const 0
              i32.store offset=88
              local.get 2
              local.get 8
              i32.const 4
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              i32.const 4
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              local.get 1
              i32.load offset=92
              local.tee 4
              i32.const 24
              i32.shl
              local.get 4
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 4
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=92
              local.get 2
              local.get 9
              i32.const 4
              local.get 2
              i32.load
              i32.load offset=8
              call_indirect (type 5)
              i32.const 4
              i32.ne
              br_if 1 (;@4;)
              local.get 1
              i32.load offset=88
              local.tee 4
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              i32.const 8
              i32.add
              local.get 6
              i32.add
              local.get 1
              i32.load offset=92
              f64.convert_i32_s
              local.get 4
              i32.const 24
              i32.shl
              local.get 4
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 4
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 4
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              f64.convert_i32_u
              f64.div
              f32.demote_f64
              f32.store
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            i64.const 0
            i64.store offset=88 align=4
            local.get 5
            i64.const 4611686019492741120
            i64.store offset=80 align=4
            local.get 5
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
            v128.store offset=64 align=4
            local.get 5
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x3f800000
            v128.store offset=48 align=4
            local.get 5
            v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
            v128.store offset=32 align=4
            local.get 5
            v128.const i32x4 0x40000000 0x40000000 0x40000000 0x3f800000
            v128.store offset=16 align=4
            local.get 5
            v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
            v128.store align=4
            local.get 5
            i32.load offset=96
            local.set 4
            local.get 5
            i32.const 0
            i32.store offset=96
            block  ;; label = @5
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              call $free
            end
            block  ;; label = @5
              local.get 12
              br_if 0 (;@5;)
              local.get 1
              i32.const 92
              i32.add
              call $fn_414
              local.get 1
              i32.load offset=92
              local.set 6
              local.get 1
              i32.const 0
              i32.store offset=92
              local.get 5
              i32.load offset=96
              local.set 4
              local.get 5
              local.get 6
              i32.store offset=96
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 4
                call $free
              end
              local.get 1
              i32.load offset=92
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              call $free
            end
            local.get 17
            call $via_image_encode_to_bytes_1064
            local.set 19
            local.get 5
            local.get 18
            call $via_image_encode_to_bytes_1064
            local.tee 20
            local.get 19
            local.get 17
            local.get 18
            f32.lt
            local.tee 4
            select
            f32.store offset=84
            local.get 5
            local.get 19
            local.get 20
            local.get 4
            select
            f32.store offset=80
            i32.const 1
            local.set 14
            local.get 5
            local.get 4
            i32.eqz
            local.tee 7
            i32.store offset=88
            local.get 5
            local.get 1
            f32.load offset=72
            call $via_image_encode_to_bytes_1064
            f32.store
            local.get 5
            local.get 1
            f32.load offset=56
            call $via_image_encode_to_bytes_1064
            f32.store offset=16
            local.get 5
            f32.const 0x1p+0 (;=1;)
            local.get 1
            f32.load offset=40
            f32.div
            f32.store offset=32
            local.get 5
            local.get 1
            f32.load offset=24
            local.tee 17
            local.get 1
            f32.load offset=8
            local.tee 18
            local.get 4
            select
            f32.store offset=48
            local.get 5
            local.get 18
            local.get 17
            local.get 4
            select
            f32.store offset=64
            local.get 5
            local.get 10
            i32.const 29
            i32.shr_u
            i32.const 4
            i32.and
            local.tee 6
            local.get 1
            i32.const 72
            i32.add
            local.tee 11
            i32.or
            f32.load
            call $via_image_encode_to_bytes_1064
            f32.store offset=4
            local.get 5
            local.get 1
            i32.const 56
            i32.add
            local.tee 12
            local.get 6
            i32.or
            f32.load
            call $via_image_encode_to_bytes_1064
            f32.store offset=20
            local.get 5
            f32.const 0x1p+0 (;=1;)
            local.get 1
            i32.const 40
            i32.add
            local.tee 8
            local.get 6
            i32.or
            f32.load
            f32.div
            f32.store offset=36
            local.get 5
            i32.const 52
            i32.const 68
            local.get 4
            select
            i32.add
            local.get 1
            i32.const 24
            i32.add
            local.tee 9
            local.get 6
            i32.or
            f32.load
            f32.store
            local.get 5
            i32.const 68
            i32.const 52
            local.get 4
            select
            i32.add
            local.get 6
            local.get 1
            i32.const 8
            i32.add
            local.tee 16
            i32.or
            f32.load
            f32.store
            local.get 5
            local.get 11
            local.get 10
            i32.const 28
            i32.shr_u
            i32.const 8
            i32.and
            local.tee 4
            i32.add
            f32.load
            call $via_image_encode_to_bytes_1064
            f32.store offset=8
            local.get 5
            local.get 4
            local.get 12
            i32.add
            f32.load
            call $via_image_encode_to_bytes_1064
            f32.store offset=24
            local.get 5
            f32.const 0x1p+0 (;=1;)
            local.get 4
            local.get 8
            i32.add
            f32.load
            f32.div
            f32.store offset=40
            local.get 4
            local.get 16
            i32.add
            local.set 6
            local.get 4
            local.get 9
            i32.add
            f32.load
            local.set 17
            local.get 7
            if  ;; label = @5
              local.get 5
              local.get 17
              f32.store offset=72
              local.get 5
              local.get 6
              f32.load
              f32.store offset=56
              br 1 (;@4;)
            end
            local.get 5
            local.get 17
            f32.store offset=56
            local.get 5
            local.get 6
            f32.load
            f32.store offset=72
          end
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 1
        i32.const 96
        i32.add
        global.set 0
        block  ;; label = @3
          local.get 14
          if  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=112
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=108
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              call $free
            end
            local.get 0
            i32.const 12
            i32.add
            local.get 5
            i32.const 96
            memory.copy
            local.get 5
            i32.load offset=96
            local.set 1
            local.get 0
            i32.const 1
            i32.store8 offset=112
            local.get 0
            local.get 1
            i32.store offset=108
            br 1 (;@3;)
          end
          local.get 5
          i32.load offset=96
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
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=4
          local.tee 0
          if  ;; label = @4
            local.get 3
            i32.load offset=12
            local.get 3
            i32.load offset=8
            local.get 0
            call_indirect (type 2)
          end
          local.get 3
          call $free
        end
        local.get 13
        i32.const 908796
        i32.store
        local.get 13
        i32.load offset=4
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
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
      i32.const 71725
      local.get 1
      call $fn_235
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 3
        call $fn_5383
        local.set 2
        local.get 0
        i32.load offset=116
        local.set 1
        local.get 0
        local.get 2
        i32.store offset=116
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      i32.const 76662
      local.get 1
      call $fn_235
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 100
        i32.add
        local.get 2
        local.get 3
        i32.const 14
        i32.const 0
        call $fn_687
        local.get 5
        i64.const 0
        i64.store align=4
        local.get 5
        i32.load offset=100
        local.set 2
        i32.const 0
        local.set 4
        global.get 0
        i32.const 32
        i32.sub
        local.tee 1
        global.set 0
        block  ;; label = @3
          local.get 2
          i32.load offset=16
          i32.const 8
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.const 20
          i32.add
          local.get 2
          i32.load offset=12
          i32.const 8
          i32.const 0
          call $fn_1360
          local.set 2
          local.get 1
          i32.const 0
          i32.store offset=16
          local.get 1
          i32.const 0
          i32.store offset=12
          block  ;; label = @4
            local.get 2
            local.get 1
            i32.const 16
            i32.add
            i32.const 4
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            i32.const 4
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load offset=16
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
            i32.store offset=16
            local.get 2
            local.get 1
            i32.const 12
            i32.add
            i32.const 4
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            i32.const 4
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=12
            local.set 3
            local.get 5
            local.get 1
            i32.load offset=16
            f32.convert_i32_u
            f32.const 0x1.388p+13 (;=10000;)
            f32.div
            f32.store
            local.get 5
            local.get 3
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
            f32.convert_i32_u
            f32.const 0x1.388p+13 (;=10000;)
            f32.div
            f32.store offset=4
            i32.const 1
            local.set 4
          end
          local.get 2
          i32.const 908796
          i32.store
          local.get 2
          i32.load offset=4
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=4
          local.tee 3
          if  ;; label = @4
            local.get 2
            i32.load offset=12
            local.get 2
            i32.load offset=8
            local.get 3
            call_indirect (type 2)
          end
          local.get 2
          call $free
        end
        local.get 1
        i32.const 32
        i32.add
        global.set 0
        local.get 4
        if  ;; label = @3
          local.get 5
          i64.load align=4
          local.set 21
          local.get 0
          i32.load8_u offset=128
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=128
          end
          local.get 0
          local.get 21
          i64.store offset=120 align=4
        end
        local.get 5
        i32.load offset=100
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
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
      i32.const 71090
      local.get 1
      call $fn_235
      br_if 0 (;@1;)
      local.get 5
      i32.const 100
      i32.add
      local.get 2
      local.get 3
      i32.const 14
      i32.const 0
      call $fn_687
      local.get 5
      i64.const 0
      i64.store offset=32
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 5
      i32.load offset=100
      local.set 2
      i32.const 0
      local.set 4
      global.get 0
      i32.const 48
      i32.sub
      local.tee 1
      global.set 0
      block  ;; label = @2
        local.get 2
        i32.load offset=16
        i32.const 24
        i32.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 1
          i32.const 36
          i32.add
          local.get 2
          i32.load offset=12
          i32.const 24
          i32.const 0
          call $fn_1360
          local.tee 2
          local.get 1
          i32.const 16
          i32.add
          local.tee 3
          i32.const 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load16_u offset=16
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16 offset=16
          local.get 2
          local.get 3
          i32.const 2
          i32.or
          i32.const 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load16_u offset=18
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16 offset=18
          local.get 2
          local.get 3
          i32.const 4
          i32.or
          i32.const 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load16_u offset=20
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16 offset=20
          local.get 2
          local.get 3
          i32.const 6
          i32.or
          i32.const 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load16_u offset=22
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16 offset=22
          local.get 2
          local.get 3
          i32.const 8
          i32.or
          i32.const 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load16_u offset=24
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16 offset=24
          local.get 2
          local.get 3
          i32.const 10
          i32.or
          i32.const 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load16_u offset=26
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16 offset=26
          local.get 2
          local.get 3
          i32.const 12
          i32.or
          i32.const 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load16_u offset=28
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16 offset=28
          local.get 2
          local.get 3
          i32.const 14
          i32.or
          i32.const 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load16_u offset=30
          local.tee 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          i32.store16 offset=30
          local.get 1
          i32.const 0
          i32.store offset=12
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 2
          local.get 1
          i32.const 12
          i32.add
          i32.const 4
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load offset=12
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
          i32.store offset=12
          local.get 2
          local.get 1
          i32.const 8
          i32.add
          i32.const 4
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 5)
          i32.const 4
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          local.set 3
          local.get 5
          local.get 1
          v128.load16x4_u offset=16
          f32x4.convert_i32x4_u
          v128.const i32x4 0x47435000 0x47435000 0x47435000 0x47435000
          f32x4.div
          v128.store align=4
          local.get 5
          local.get 1
          v128.load16x4_u offset=24
          f32x4.convert_i32x4_u
          v128.const i32x4 0x47435000 0x47435000 0x47435000 0x47435000
          f32x4.div
          v128.store offset=16 align=4
          local.get 1
          i32.load offset=12
          local.set 4
          local.get 5
          local.get 3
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
          f32.convert_i32_u
          f32.const 0x1.388p+13 (;=10000;)
          f32.div
          f32.store offset=36
          local.get 5
          local.get 4
          f32.convert_i32_u
          f32.const 0x1.388p+13 (;=10000;)
          f32.div
          f32.store offset=32
          i32.const 1
          local.set 4
        end
        local.get 2
        i32.const 908796
        i32.store
        local.get 2
        i32.load offset=4
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.tee 3
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          local.get 2
          i32.load offset=8
          local.get 3
          call_indirect (type 2)
        end
        local.get 2
        call $free
      end
      local.get 1
      i32.const 48
      i32.add
      global.set 0
      local.get 4
      if  ;; label = @2
        local.get 0
        local.get 5
        i64.load align=4
        i64.store offset=132 align=4
        local.get 0
        local.get 5
        v128.load offset=8 align=4
        v128.store offset=140 align=4
        local.get 0
        local.get 5
        v128.load offset=24 align=4
        v128.store offset=156 align=4
        local.get 0
        i32.load8_u offset=172
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=172
        end
      end
      local.get 5
      i32.load offset=100
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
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
    local.get 5
    i32.const 112
    i32.add
    global.set 0
    local.get 15)
  ;; Function 7592
  ;; Initial table slot: 5422
  (func $fn_7592 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load8_u offset=1348
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.const 1248
      i32.add
      local.tee 2
      i32.const 96
      memory.copy
      local.get 1
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=1344
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 1
      i32.load offset=96
      local.set 0
      local.get 1
      local.get 2
      i32.store offset=96
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      call $free
    end
    local.get 3
    i32.const 1
    i32.and)
  ;; Function 7593
  ;; Initial table slot: 5421
  (func $fn_7593 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=1244
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 12
      i32.add
      local.get 3
      local.get 3
      i32.load
      i32.load offset=52
      call_indirect (type 2)
      local.get 4
      i32.load offset=12
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 3
        i32.load offset=16
        i32.const 8
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=12
        i64.load align=1
        i64.const 727905341920923785
        i64.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=1244
              local.tee 3
              local.get 3
              i32.load
              i32.load offset=56
              call_indirect (type 1)
              local.get 4
              i32.const 8
              i32.add
              local.get 0
              i32.load
              i32.load offset=128
              call_indirect (type 5)
              local.tee 0
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=8
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              local.get 0
              i32.load
              i32.load offset=12
              call_indirect (type 3)
              local.set 5
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.set 3
                br 2 (;@4;)
              end
              local.get 5
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.set 3
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 1
                i32.load offset=96
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=24
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const 4
                i32.add
                local.get 3
                call $via_images_deferred_from_encoded_data_5167
                local.get 4
                i32.load offset=4
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.const 0
                i32.store offset=4
                local.get 1
                i32.load offset=96
                local.set 3
                local.get 1
                local.get 5
                i32.store offset=96
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 3
                  call $free
                end
                local.get 4
                i32.load offset=4
                local.tee 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                call $free
              end
              local.get 2
              i32.load
              local.set 3
              local.get 2
              local.get 0
              i32.store
              i32.const 1
              local.set 5
              local.get 3
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 0
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=12
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 3
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 3
        i32.load offset=12
        local.get 3
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 3
      call $free
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 7594
  ;; Public source: SkPngCodecBase::getSampler(bool) | src/codec/SkPngCodecBase.cpp | match: exact
  ;; Initial table slot: 5446
  (func $fn_7594 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=1192
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.const 160
      i32.add
      local.get 0
      i32.const 180
      i32.add
      i32.const 1
      local.get 0
      i32.load offset=172
      call $fn_4455
      drop
      local.get 0
      i32.load offset=1192
      local.set 2
    end
    local.get 2)
  ;; Function 7595
  ;; Initial table slot: 5418
  (func $fn_7595 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 255
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.const 8
      i32.shl
      local.get 3
      i32.const 16
      i32.shl
      i32.or
      local.get 1
      i32.or
      i32.const -16777216
      i32.or
      return
    end
    local.get 0
    local.get 2
    i32.mul
    i32.const 128
    i32.add
    local.tee 2
    i32.const 8
    i32.shr_u
    local.get 2
    i32.add
    i32.const -256
    i32.and
    local.get 0
    local.get 3
    i32.mul
    i32.const 257
    i32.mul
    i32.const 32896
    i32.add
    i32.const -65536
    i32.and
    local.get 0
    i32.const 24
    i32.shl
    local.get 0
    local.get 1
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
    i32.or
    i32.or
    i32.or)
  ;; Function 7596
  ;; Public source: portable::load_rgf16_dst(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 348
  (func $fn_7596 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.load
    local.get 3
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    v128.load align=1
    local.tee 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    local.tee 5
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 6
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 5
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 6
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    i8x16.shuffle 2 3 6 7 10 11 14 15 0 1 0 1 0 1 0 1
    local.tee 4
    v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
    v128.and
    local.tee 5
    i32x4.extend_low_i16x8_u
    i32.const 13
    i32x4.shl
    local.get 4
    i32x4.extend_low_i16x8_s
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.and
    v128.or
    v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
    i32x4.add
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x03ff03ff 0x03ff03ff 0x03ff03ff 0x03ff03ff
    i16x8.gt_u
    i32x4.extend_low_i16x8_s
    v128.bitselect
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 7597
  ;; Initial table slot: 5417
  (func $fn_7597 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 255
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.const 16
      i32.shl
      local.get 2
      i32.const 8
      i32.shl
      i32.or
      local.get 3
      i32.or
      i32.const -16777216
      i32.or
      return
    end
    local.get 0
    local.get 2
    i32.mul
    i32.const 128
    i32.add
    local.tee 2
    i32.const 8
    i32.shr_u
    local.get 2
    i32.add
    i32.const -256
    i32.and
    local.get 0
    local.get 1
    i32.mul
    i32.const 257
    i32.mul
    i32.const 32896
    i32.add
    i32.const -65536
    i32.and
    local.get 0
    i32.const 24
    i32.shl
    i32.or
    i32.or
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
    i32.or)
  ;; Function 7598
  ;; Initial table slot: 5455
  (func $fn_7598 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 3
      local.get 1
      i32.load offset=12
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=4
      i32.eqz
      br_if 0 (;@1;)
      i32.const 5
      return
    end
    local.get 0
    local.get 3
    i32.store offset=1204
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=12
                local.tee 4
                br_table 0 (;@6;) 1 (;@5;) 1 (;@5;) 3 (;@3;) 2 (;@4;) 3 (;@3;) 4 (;@2;) 3 (;@3;) 4 (;@2;) 4 (;@2;) 3 (;@3;) 4 (;@2;) 4 (;@2;) 4 (;@2;) 5 (;@1;)
              end
              local.get 0
              i32.load8_u offset=20
              local.set 5
              br 4 (;@1;)
            end
            local.get 0
            i32.load8_u offset=20
            i32.const 1
            i32.shl
            local.set 5
            br 3 (;@1;)
          end
          local.get 0
          i32.load8_u offset=20
          local.set 5
          br 2 (;@1;)
        end
        local.get 0
        i32.load8_u offset=20
        i32.const 3
        i32.mul
        local.set 5
        br 1 (;@1;)
      end
      local.get 0
      i32.load8_u offset=20
      i32.const 2
      i32.shl
      local.set 5
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 3
            i32.const 16777215
            i32.ge_u
            br_if 1 (;@3;)
            local.get 5
            i32.extend8_s
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 0
            block (result i32)  ;; label = @5
              local.get 5
              i32.const 255
              i32.and
              local.tee 6
              i32.const 15
              i32.le_u
              if  ;; label = @6
                local.get 3
                i32.const 8
                local.get 6
                i32.div_u
                local.tee 5
                i32.add
                i32.const 1
                i32.sub
                local.get 5
                i32.div_u
                br 1 (;@5;)
              end
              local.get 3
              local.get 5
              i32.const 248
              i32.and
              i32.const 3
              i32.shr_u
              i32.mul
            end
            i32.store offset=1212
            local.get 0
            i32.load offset=1192
            local.set 5
            local.get 0
            i32.const 0
            i32.store offset=1192
            local.get 5
            if  ;; label = @5
              local.get 5
              local.get 5
              i32.load
              i32.load offset=8
              call_indirect (type 0)
              local.get 0
              i32.load offset=12
              local.set 4
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        br_table 1 (;@9;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 0 (;@10;) 1 (;@9;) 2 (;@8;)
                      end
                      local.get 0
                      i32.load8_u offset=20
                      i32.const 16
                      i32.ne
                      br_if 2 (;@7;)
                    end
                    local.get 0
                    i32.load offset=200
                    local.tee 5
                    i32.const 0
                    i32.ne
                    local.set 14
                    local.get 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=4
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 1
                    i32.store offset=1188
                    br 2 (;@6;)
                  end
                  local.get 4
                  i32.const 4
                  i32.ne
                  br_if 0 (;@7;)
                  global.get 0
                  i32.const 1056
                  i32.sub
                  local.tee 5
                  global.set 0
                  local.get 0
                  i32.const 1220
                  i32.add
                  local.set 4
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=1240
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=1232
                      local.get 1
                      i32.load offset=12
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=1236
                      local.get 1
                      i32.load offset=16
                      i32.ne
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 6
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=4
                        local.get 1
                        i32.load offset=4
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 4
                        i32.load offset=8
                        local.get 1
                        i32.load offset=8
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 4
                        i32.load
                        local.get 1
                        i32.load
                        call $via_image_reinterpret_color_space_1028
                        local.set 6
                      end
                      local.get 6
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=1208
                      i32.const 0
                      i32.ne
                      local.set 13
                      br 1 (;@8;)
                    end
                    local.get 0
                    i32.load offset=1208
                    local.set 6
                    local.get 0
                    i32.const 0
                    i32.store offset=1208
                    block  ;; label = @9
                      local.get 6
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 6
                      i32.load
                      i32.load offset=8
                      call_indirect (type 0)
                    end
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=1240
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 4
                        local.get 1
                        call $fn_360
                        local.get 1
                        i64.load offset=12 align=4
                        local.set 20
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.load
                      local.tee 6
                      if  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.atomic.rmw.add
                        drop
                      end
                      local.get 4
                      local.get 6
                      i32.store
                      local.get 4
                      local.get 1
                      i64.load offset=4 align=4
                      i64.store offset=4 align=4
                      local.get 1
                      i64.load offset=12 align=4
                      local.set 20
                      local.get 0
                      i32.const 1
                      i32.store8 offset=1240
                    end
                    local.get 0
                    local.get 20
                    i64.store offset=1232 align=4
                    local.get 5
                    i32.const 1044
                    i32.add
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=120
                    call_indirect (type 2)
                    local.get 5
                    i32.load8_u offset=1052
                    local.tee 13
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=1044
                    local.set 4
                    local.get 5
                    i32.load offset=1048
                    local.set 9
                    local.get 1
                    i32.load offset=4
                    local.set 6
                    local.get 0
                    i32.load offset=200
                    local.set 7
                    local.get 5
                    i32.const 4
                    i32.add
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load offset=124
                    call_indirect (type 2)
                    i32.const 4
                    local.get 6
                    local.get 7
                    select
                    local.set 10
                    i32.const 256
                    local.get 9
                    local.get 9
                    i32.const 256
                    i32.ge_u
                    select
                    local.set 7
                    block  ;; label = @9
                      local.get 5
                      i32.load8_u offset=12
                      i32.const 1
                      i32.ne
                      if  ;; label = @10
                        i32.const 0
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 5
                      i32.load offset=8
                      local.tee 6
                      local.get 6
                      local.get 7
                      i32.gt_u
                      select
                      local.set 6
                      local.get 5
                      i32.load offset=4
                      local.tee 11
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load offset=200
                      if (result i32)  ;; label = @10
                        i32.const 5415
                        i32.const 5416
                        local.get 10
                        i32.const 6
                        i32.eq
                        select
                      else
                        i32.const 5417
                        i32.const 5418
                        local.get 10
                        i32.const 6
                        i32.eq
                        local.tee 8
                        select
                        i32.const 5415
                        i32.const 5416
                        local.get 8
                        select
                        local.get 1
                        i32.load offset=8
                        i32.const 2
                        i32.eq
                        local.get 0
                        i32.load offset=16
                        i32.const 1
                        i32.eq
                        i32.and
                        select
                      end
                      local.set 12
                      local.get 6
                      i32.eqz
                      if  ;; label = @10
                        i32.const 0
                        local.set 6
                        br 1 (;@9;)
                      end
                      local.get 6
                      i32.const 1
                      i32.and
                      block  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          i32.const 0
                          local.set 8
                          br 1 (;@10;)
                        end
                        local.get 6
                        i32.const -2
                        i32.and
                        local.set 16
                        i32.const 0
                        local.set 8
                        loop  ;; label = @11
                          local.get 5
                          i32.const 16
                          i32.add
                          local.tee 17
                          local.get 8
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 8
                          local.get 11
                          i32.add
                          i32.load8_u
                          local.get 4
                          i32.load8_u
                          local.get 4
                          i32.load8_u offset=1
                          local.get 4
                          i32.load8_u offset=2
                          local.get 12
                          call_indirect (type 8)
                          i32.store
                          local.get 17
                          local.get 8
                          i32.const 1
                          i32.or
                          local.tee 18
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 11
                          local.get 18
                          i32.add
                          i32.load8_u
                          local.get 4
                          i32.load8_u offset=3
                          local.get 4
                          i32.load8_u offset=4
                          local.get 4
                          i32.load8_u offset=5
                          local.get 12
                          call_indirect (type 8)
                          i32.store
                          local.get 8
                          i32.const 2
                          i32.add
                          local.set 8
                          local.get 4
                          i32.const 6
                          i32.add
                          local.set 4
                          local.get 19
                          i32.const 2
                          i32.add
                          local.tee 19
                          local.get 16
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 5
                      i32.const 16
                      i32.add
                      local.get 8
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 8
                      local.get 11
                      i32.add
                      i32.load8_u
                      local.get 4
                      i32.load8_u
                      local.get 4
                      i32.load8_u offset=1
                      local.get 4
                      i32.load8_u offset=2
                      local.get 12
                      call_indirect (type 8)
                      i32.store
                      local.get 4
                      i32.const 3
                      i32.add
                      local.set 4
                    end
                    local.get 6
                    local.get 7
                    i32.lt_u
                    if  ;; label = @9
                      local.get 5
                      i32.const 16
                      i32.add
                      local.get 6
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 4
                      local.get 7
                      local.get 6
                      i32.sub
                      i32.const 909828
                      i32.const 909824
                      local.get 10
                      i32.const 6
                      i32.eq
                      select
                      i32.load
                      call_indirect (type 4)
                    end
                    local.get 0
                    i32.load offset=200
                    i32.const -3
                    i32.and
                    if  ;; label = @9
                      local.get 0
                      local.get 5
                      i32.const 16
                      i32.add
                      local.tee 4
                      local.get 4
                      local.get 7
                      call $fn_1086
                    end
                    local.get 7
                    i32.const 1
                    local.get 0
                    i32.load8_u offset=20
                    i32.shl
                    local.tee 4
                    i32.lt_u
                    if  ;; label = @9
                      local.get 7
                      i32.const 2
                      i32.shl
                      local.tee 6
                      local.get 5
                      i32.const 16
                      i32.add
                      i32.add
                      local.get 9
                      if (result i32)  ;; label = @10
                        local.get 5
                        local.get 6
                        i32.add
                        i32.load offset=12
                      else
                        i32.const -16777216
                      end
                      local.get 4
                      local.get 7
                      i32.sub
                      i32.const 909792
                      i32.load
                      call_indirect (type 4)
                    end
                    i32.const 16
                    call $allocate_or_abort_207
                    local.get 5
                    i32.const 16
                    i32.add
                    local.get 4
                    call $fn_3037
                    local.set 6
                    local.get 0
                    i32.load offset=1208
                    local.set 4
                    local.get 0
                    local.get 6
                    i32.store offset=1208
                    local.get 4
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 4
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 4
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 5
                  i32.const 1056
                  i32.add
                  global.set 0
                  local.get 13
                  br_if 0 (;@7;)
                  i32.const 6
                  return
                end
                local.get 0
                local.get 1
                local.get 2
                local.get 14
                local.get 3
                call $fn_4455
                local.tee 3
                br_if 1 (;@5;)
              end
              block (result i32)  ;; label = @6
                local.get 0
                i32.load offset=1196
                local.set 2
                local.get 0
                i32.const 0
                i32.store offset=1196
                local.get 2
                if  ;; label = @7
                  local.get 2
                  call $free_if_nonzero_208
                end
                local.get 0
                i32.const 0
                i32.store offset=1200
                block  ;; label = @7
                  local.get 0
                  i32.load offset=1188
                  i32.const 1
                  i32.sub
                  i32.const 1
                  i32.gt_u
                  br_if 0 (;@7;)
                  i32.const 4
                  local.set 2
                  block  ;; label = @8
                    i32.const 32
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 0
                                i32.load offset=12
                                br_table 0 (;@14;) 1 (;@13;) 1 (;@13;) 3 (;@11;) 2 (;@12;) 3 (;@11;) 4 (;@10;) 3 (;@11;) 4 (;@10;) 4 (;@10;) 3 (;@11;) 4 (;@10;) 4 (;@10;) 4 (;@10;) 6 (;@8;)
                              end
                              local.get 0
                              i32.load8_u offset=20
                              br 4 (;@9;)
                            end
                            local.get 0
                            i32.load8_u offset=20
                            i32.const 1
                            i32.shl
                            br 3 (;@9;)
                          end
                          local.get 0
                          i32.load8_u offset=20
                          br 2 (;@9;)
                        end
                        local.get 0
                        i32.load8_u offset=20
                        i32.const 3
                        i32.mul
                        br 1 (;@9;)
                      end
                      local.get 0
                      i32.load8_u offset=20
                      i32.const 2
                      i32.shl
                    end
                    i32.const 255
                    i32.and
                    local.tee 2
                    local.get 2
                    i32.const 32
                    i32.le_u
                    select
                    i32.const 3
                    i32.shr_u
                    local.set 2
                  end
                  local.get 1
                  i32.load offset=12
                  local.get 2
                  i32.mul
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 0
                  i32.load offset=1176
                  local.tee 2
                  i32.le_u
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    local.get 1
                    i32.sub
                    i32.store offset=1176
                  end
                  i32.const 10
                  local.get 1
                  local.get 2
                  i32.gt_u
                  br_if 1 (;@6;)
                  drop
                  i32.const 8
                  local.get 1
                  i32.const 0
                  call $fn_313
                  local.tee 3
                  i32.eqz
                  br_if 1 (;@6;)
                  drop
                  local.get 0
                  i32.load offset=1196
                  local.set 2
                  local.get 0
                  local.get 3
                  i32.store offset=1196
                  local.get 2
                  if  ;; label = @8
                    local.get 2
                    call $free_if_nonzero_208
                  end
                  local.get 0
                  local.get 1
                  i32.store offset=1200
                end
                i32.const 0
              end
              local.set 3
            end
            local.get 3
            return
          end
          global.get 0
          i32.const 16
          i32.sub
          local.tee 0
          global.set 0
          local.get 0
          i32.const 119
          i32.store offset=4
          local.get 0
          i32.const 54795
          i32.store offset=8
          br 2 (;@1;)
        end
        global.get 0
        i32.const 16
        i32.sub
        local.tee 0
        global.set 0
        local.get 0
        i32.const 120
        i32.store offset=4
        local.get 0
        i32.const 77980
        i32.store offset=8
        br 1 (;@1;)
      end
      global.get 0
      i32.const 16
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      i32.const 121
      i32.store offset=4
      local.get 0
      i32.const 105131
      i32.store offset=8
    end
    local.get 0
    i32.const 44535
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 7599
  ;; Public source: SkSwizzler::fillWidth() const | src/codec/SkSwizzler.cpp | match: exact
  ;; Initial table slot: 5400
  (func $fn_7599 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=52)

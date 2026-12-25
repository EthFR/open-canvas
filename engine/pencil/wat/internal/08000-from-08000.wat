  ;; Function 8000
  ;; Initial table slot: 5021
  (func $fn_8000 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 8
    local.get 4
    local.get 2
    i32.load16_u
    local.tee 6
    local.get 3
    i32.load16_u
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 5
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 5
          local.set 3
          br 1 (;@2;)
        end
        local.get 2
        i32.const 2
        i32.add
        local.set 9
        local.get 4
        i32.const 4
        i32.add
        local.set 10
        local.get 5
        i32.const 3
        i32.and
        local.set 3
        local.get 4
        local.get 5
        i32.const -4
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 2
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.set 2
        local.get 6
        i32x4.splat
        local.set 12
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 10
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 9
          local.get 6
          i32.const 1
          i32.shl
          i32.add
          v128.load16x4_u align=2
          local.tee 11
          local.get 12
          local.get 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          v128.store align=4
          local.get 11
          local.set 12
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 5
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 11
        i32x4.extract_lane 3
        local.set 6
      end
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load16_u offset=2
        local.tee 5
        local.get 6
        i32.sub
        i32.store offset=4
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 5
        local.set 6
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 5020
      i32.store offset=12
    end)
  ;; Function 8001
  ;; Initial table slot: 5020
  (func $fn_8001 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 8
    local.get 4
    local.get 2
    i32.load16_u
    local.tee 3
    i32.const -1
    local.get 0
    i32.load offset=56
    local.get 0
    i32.load offset=328
    i32.const -1
    i32.xor
    i32.add
    i32.shl
    i32.add
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 2
        i32.const 2
        i32.add
        local.set 9
        local.get 4
        i32.const 4
        i32.add
        local.set 10
        local.get 6
        i32.const 3
        i32.and
        local.set 5
        local.get 4
        local.get 6
        i32.const -4
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 2
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.set 2
        local.get 3
        i32x4.splat
        local.set 12
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 10
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 9
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          v128.load16x4_u align=2
          local.tee 11
          local.get 12
          local.get 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          v128.store align=4
          local.get 11
          local.set 12
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 6
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 11
        i32x4.extract_lane 3
        local.set 3
      end
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load16_u offset=2
        local.tee 6
        local.get 3
        i32.sub
        i32.store offset=4
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 6
        local.set 3
        local.get 5
        i32.const 1
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 8
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=200
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          i32.const 52
          i32.add
          local.get 2
          i32.load offset=52
          i32.const 1
          i32.sub
          local.tee 3
          i32.store
          local.get 3
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          i32.load offset=200
          local.get 0
          i32.load offset=264
          i32.div_u
          i32.store offset=52
          i32.const 5020
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=316
        i32.const 1
        i32.sub
        local.tee 0
        i32.const 6
        i32.gt_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 2
        i32.shl
        i32.const 1827304
        i32.add
        i32.load
      end
      i32.store offset=12
    end)
  ;; Function 8002
  ;; Public source: simple_downscale | match: likely
  ;; Initial table slot: 5018
  (func $fn_8002 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=328
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          i32.sub
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 3
          i32.const 7
          i32.and
          local.set 6
          local.get 2
          local.get 3
          i32.const -8
          i32.and
          local.tee 8
          i32.const 1
          i32.shl
          local.tee 0
          i32.add
          local.set 4
          local.get 0
          local.get 1
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 2
            local.get 7
            i32.const 1
            i32.shl
            local.tee 9
            i32.add
            local.get 1
            local.get 9
            i32.add
            v128.load align=2
            local.tee 10
            i32x4.extend_low_i16x8_u
            local.get 5
            i32x4.shr_u
            local.get 10
            i32x4.extend_high_i16x8_u
            local.get 5
            i32x4.shr_u
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 7
            i32.const 8
            i32.add
            local.tee 7
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 0
        local.get 2
        local.set 4
        local.get 3
        local.set 6
      end
      local.get 6
      i32.const 1
      i32.sub
      local.get 6
      i32.const 3
      i32.and
      local.tee 2
      if  ;; label = @2
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 4
          local.get 0
          i32.load16_u
          local.get 5
          i32.shr_u
          i32.store16
          local.get 6
          i32.const 1
          i32.sub
          local.set 6
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 0
          i32.const 2
          i32.add
          local.set 0
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 0
        i32.load16_u
        local.get 5
        i32.shr_u
        i32.store16
        local.get 4
        local.get 0
        i32.load16_u offset=2
        local.get 5
        i32.shr_u
        i32.store16 offset=2
        local.get 4
        local.get 0
        i32.load16_u offset=4
        local.get 5
        i32.shr_u
        i32.store16 offset=4
        local.get 4
        local.get 0
        i32.load16_u offset=6
        local.get 5
        i32.shr_u
        i32.store16 offset=6
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 0
        i32.const 8
        i32.add
        local.set 0
        local.get 6
        i32.const 4
        i32.sub
        local.tee 6
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8003
  ;; Initial table slot: 5017
  (func $fn_8003 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=360
    i32.const 5018
    i32.const 5019
    local.get 0
    i32.load offset=328
    select
    i32.store offset=92
    local.get 0
    i32.load offset=200
    local.tee 1
    local.get 0
    i32.load offset=264
    i32.rem_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.store offset=24
      local.get 2
      i32.const 127
      i32.store offset=20
      local.get 0
      i32.load
      local.get 0
      i32.load offset=264
      i32.store offset=28
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=60
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.load offset=264
        local.set 2
        local.get 0
        i32.load offset=200
        local.set 3
        local.get 0
        i32.load offset=360
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 4
        i32.const 5020
        i32.store offset=12
        local.get 4
        local.get 3
        local.get 2
        i32.div_u
        i32.store offset=52
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=60
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8004
  ;; Initial table slot: 5016
  (func $fn_8004 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 10
    local.get 4
    local.get 2
    i32.load16_s
    local.tee 6
    local.get 3
    i32.load16_s
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        i32.const 2
        i32.add
        local.set 11
        local.get 2
        i32.const 2
        i32.add
        local.set 12
        local.get 4
        i32.const 4
        i32.add
        local.set 13
        local.get 7
        i32.const 3
        i32.and
        local.set 5
        local.get 4
        local.get 7
        i32.const -4
        i32.and
        local.tee 8
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 3
        local.get 8
        i32.const 1
        i32.shl
        local.tee 9
        i32.add
        local.set 3
        local.get 2
        local.get 9
        i32.add
        local.set 2
        local.get 6
        i32x4.splat
        local.set 15
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 13
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 12
          local.get 6
          i32.const 1
          i32.shl
          local.tee 9
          i32.add
          v128.load16x4_s align=2
          local.tee 14
          local.get 15
          local.get 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          local.get 9
          local.get 11
          i32.add
          v128.load16x4_s align=2
          i32x4.add
          i32.const 1
          i32x4.shr_s
          i32x4.sub
          v128.store align=4
          local.get 14
          local.set 15
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 8
        i32.eq
        br_if 1 (;@1;)
        local.get 14
        i32x4.extract_lane 3
        local.set 6
      end
      loop  ;; label = @2
        local.get 6
        local.get 3
        i32.load16_s offset=2
        i32.add
        local.set 7
        local.get 4
        local.get 2
        i32.load16_s offset=2
        local.tee 6
        local.get 7
        i32.const 1
        i32.shr_s
        i32.sub
        i32.store offset=4
        local.get 3
        i32.const 2
        i32.add
        local.set 3
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 5
        i32.const 1
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 5009
      i32.store offset=12
    end)
  ;; Function 8005
  ;; Initial table slot: 5015
  (func $fn_8005 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 11
    local.get 4
    local.get 2
    i32.load16_s
    local.tee 6
    local.get 3
    i32.load16_s
    local.tee 8
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        i32.const 2
        i32.add
        local.set 12
        local.get 2
        i32.const 2
        i32.add
        local.set 13
        local.get 4
        i32.const 4
        i32.add
        local.set 14
        local.get 7
        i32.const 3
        i32.and
        local.set 5
        local.get 4
        local.get 7
        i32.const -4
        i32.and
        local.tee 9
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 3
        local.get 9
        i32.const 1
        i32.shl
        local.tee 10
        i32.add
        local.set 3
        local.get 2
        local.get 10
        i32.add
        local.set 2
        local.get 6
        i32x4.splat
        local.set 17
        local.get 8
        i32x4.splat
        local.set 15
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 14
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 13
          local.get 6
          i32.const 1
          i32.shl
          local.tee 10
          i32.add
          v128.load16x4_s align=2
          local.tee 16
          local.get 17
          local.get 16
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          local.get 15
          local.get 10
          local.get 12
          i32.add
          v128.load16x4_s align=2
          local.tee 15
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          i32.const 1
          i32x4.shr_s
          local.get 15
          i32x4.add
          i32x4.sub
          v128.store align=4
          local.get 16
          local.set 17
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 9
        i32.eq
        br_if 1 (;@1;)
        local.get 16
        i32x4.extract_lane 3
        local.set 6
        local.get 15
        i32x4.extract_lane 3
        local.set 8
      end
      loop  ;; label = @2
        local.get 6
        local.get 8
        i32.sub
        local.set 7
        local.get 4
        local.get 2
        i32.load16_s offset=2
        local.tee 6
        local.get 3
        i32.load16_s offset=2
        local.tee 8
        local.get 7
        i32.const 1
        i32.shr_s
        i32.add
        i32.sub
        i32.store offset=4
        local.get 3
        i32.const 2
        i32.add
        local.set 3
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 5
        i32.const 1
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 2
      i32.const 52
      i32.add
      local.get 2
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 1
      i32.store
      local.get 1
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 2
      i32.const 5009
      i32.store offset=12
    end)
  ;; Function 8006
  ;; Initial table slot: 5014
  (func $fn_8006 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 10
    local.get 4
    local.get 2
    i32.load16_s
    local.tee 6
    local.get 3
    i32.load16_s
    local.tee 7
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 8
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 8
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        i32.const 2
        i32.add
        local.set 11
        local.get 2
        i32.const 2
        i32.add
        local.set 12
        local.get 4
        i32.const 4
        i32.add
        local.set 13
        local.get 8
        i32.const 3
        i32.and
        local.set 5
        local.get 4
        local.get 8
        i32.const -4
        i32.and
        local.tee 9
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 3
        local.get 9
        i32.const 1
        i32.shl
        local.tee 14
        i32.add
        local.set 3
        local.get 2
        local.get 14
        i32.add
        local.set 2
        local.get 6
        i32x4.splat
        local.set 15
        local.get 7
        i32x4.splat
        local.set 16
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 13
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 12
          local.get 6
          i32.const 1
          i32.shl
          local.tee 7
          i32.add
          v128.load16x4_s align=2
          local.tee 17
          local.get 15
          local.get 17
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          local.get 7
          local.get 11
          i32.add
          v128.load16x4_s align=2
          local.tee 15
          local.get 16
          local.get 15
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          i32.const 1
          i32x4.shr_s
          i32x4.add
          i32x4.sub
          v128.store align=4
          local.get 15
          local.set 16
          local.get 17
          local.set 15
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 8
        local.get 9
        i32.eq
        br_if 1 (;@1;)
        local.get 15
        i32x4.extract_lane 3
        local.set 6
        local.get 16
        i32x4.extract_lane 3
        local.set 7
      end
      loop  ;; label = @2
        local.get 6
        local.get 3
        i32.load16_s offset=2
        local.tee 8
        local.get 7
        i32.sub
        i32.const 1
        i32.shr_s
        i32.add
        local.set 7
        local.get 4
        local.get 2
        i32.load16_s offset=2
        local.tee 6
        local.get 7
        i32.sub
        i32.store offset=4
        local.get 3
        i32.const 2
        i32.add
        local.set 3
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 8
        local.set 7
        local.get 5
        i32.const 1
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 5009
      i32.store offset=12
    end)
  ;; Function 8007
  ;; Initial table slot: 5013
  (func $fn_8007 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 10
    local.get 4
    local.get 2
    i32.load16_s
    local.tee 6
    local.get 3
    i32.load16_s
    local.tee 7
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 8
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 8
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        i32.const 2
        i32.add
        local.set 11
        local.get 2
        i32.const 2
        i32.add
        local.set 12
        local.get 4
        i32.const 4
        i32.add
        local.set 13
        local.get 8
        i32.const 3
        i32.and
        local.set 5
        local.get 4
        local.get 8
        i32.const -4
        i32.and
        local.tee 9
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 3
        local.get 9
        i32.const 1
        i32.shl
        local.tee 14
        i32.add
        local.set 3
        local.get 2
        local.get 14
        i32.add
        local.set 2
        local.get 6
        i32x4.splat
        local.set 15
        local.get 7
        i32x4.splat
        local.set 16
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 13
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 16
          local.get 11
          local.get 6
          i32.const 1
          i32.shl
          local.tee 7
          i32.add
          v128.load16x4_s align=2
          local.tee 16
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          local.get 15
          local.get 7
          local.get 12
          i32.add
          v128.load16x4_s align=2
          local.tee 15
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          local.get 16
          i32x4.add
          i32x4.sub
          local.get 15
          i32x4.add
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 8
        local.get 9
        i32.eq
        br_if 1 (;@1;)
        local.get 15
        i32x4.extract_lane 3
        local.set 6
        local.get 16
        i32x4.extract_lane 3
        local.set 7
      end
      loop  ;; label = @2
        local.get 4
        local.get 7
        local.get 6
        local.get 3
        i32.load16_s offset=2
        local.tee 7
        i32.add
        i32.sub
        local.get 2
        i32.load16_s offset=2
        local.tee 6
        i32.add
        i32.store offset=4
        local.get 3
        i32.const 2
        i32.add
        local.set 3
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 5
        i32.const 1
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 5009
      i32.store offset=12
    end)
  ;; Function 8008
  ;; Public source: portable::matrix_perspective(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 285
  (func $fn_8008 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat
    f32x4.mul
    local.get 1
    v128.load32_splat offset=8
    local.get 5
    local.get 1
    v128.load32_splat offset=4
    f32x4.mul
    f32x4.add
    f32x4.add
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 4
    local.get 1
    v128.load32_splat offset=24
    f32x4.mul
    local.get 1
    v128.load32_splat offset=32
    local.get 5
    local.get 1
    v128.load32_splat offset=28
    f32x4.mul
    f32x4.add
    f32x4.add
    f32x4.div
    local.tee 12
    f32x4.mul
    local.get 4
    local.get 1
    v128.load32_splat offset=12
    f32x4.mul
    local.get 1
    v128.load32_splat offset=20
    local.get 5
    local.get 1
    v128.load32_splat offset=16
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 12
    f32x4.mul
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8009
  ;; Initial table slot: 5012
  (func $fn_8009 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=360
    local.set 10
    local.get 4
    local.get 2
    i32.load16_s
    local.get 3
    i32.load16_s
    local.tee 6
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        i32.const 2
        i32.add
        local.set 11
        local.get 2
        i32.const 2
        i32.add
        local.set 12
        local.get 4
        i32.const 4
        i32.add
        local.set 13
        local.get 7
        i32.const 3
        i32.and
        local.set 5
        local.get 4
        local.get 7
        i32.const -4
        i32.and
        local.tee 8
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 3
        local.get 8
        i32.const 1
        i32.shl
        local.tee 9
        i32.add
        local.set 3
        local.get 2
        local.get 9
        i32.add
        local.set 2
        local.get 6
        i32x4.splat
        local.set 14
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 13
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 12
          local.get 6
          i32.const 1
          i32.shl
          local.tee 9
          i32.add
          v128.load16x4_s align=2
          local.get 14
          local.get 9
          local.get 11
          i32.add
          v128.load16x4_s align=2
          local.tee 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 8
        i32.eq
        br_if 1 (;@1;)
        local.get 14
        i32x4.extract_lane 3
        local.set 6
      end
      loop  ;; label = @2
        local.get 2
        i32.load16_s offset=2
        local.get 6
        i32.sub
        local.set 7
        local.get 3
        i32.load16_s offset=2
        local.set 6
        local.get 4
        local.get 7
        i32.store offset=4
        local.get 3
        i32.const 2
        i32.add
        local.set 3
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 5
        i32.const 1
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 5009
      i32.store offset=12
    end)
  ;; Function 8010
  ;; Initial table slot: 5011
  (func $fn_8010 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=360
    local.set 9
    local.get 4
    local.get 2
    i32.load16_s
    local.get 3
    i32.load16_s
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.set 7
          br 1 (;@2;)
        end
        local.get 3
        i32.const 2
        i32.add
        local.set 10
        local.get 2
        i32.const 2
        i32.add
        local.set 11
        local.get 4
        i32.const 4
        i32.add
        local.set 12
        local.get 6
        i32.const 3
        i32.and
        local.set 7
        local.get 3
        local.get 6
        i32.const -4
        i32.and
        local.tee 8
        i32.const 1
        i32.shl
        local.tee 5
        i32.add
        local.set 3
        local.get 4
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 2
        local.get 5
        i32.add
        local.set 2
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 12
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 11
          local.get 5
          i32.const 1
          i32.shl
          local.tee 13
          i32.add
          v128.load16x4_s align=2
          local.get 10
          local.get 13
          i32.add
          v128.load16x4_s align=2
          i32x4.sub
          v128.store align=4
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 6
        local.get 8
        i32.eq
        br_if 1 (;@1;)
      end
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load16_s offset=2
        local.get 3
        i32.load16_s offset=2
        i32.sub
        i32.store offset=4
        local.get 3
        i32.const 2
        i32.add
        local.set 3
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 7
        i32.const 1
        i32.sub
        local.tee 7
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 2
      i32.const 52
      i32.add
      local.get 2
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 1
      i32.store
      local.get 1
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 2
      i32.const 5009
      i32.store offset=12
    end)
  ;; Function 8011
  ;; Initial table slot: 5010
  (func $fn_8011 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 8
    local.get 4
    local.get 2
    i32.load16_s
    local.tee 6
    local.get 3
    i32.load16_s
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 5
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 5
          local.set 3
          br 1 (;@2;)
        end
        local.get 2
        i32.const 2
        i32.add
        local.set 9
        local.get 4
        i32.const 4
        i32.add
        local.set 10
        local.get 5
        i32.const 3
        i32.and
        local.set 3
        local.get 4
        local.get 5
        i32.const -4
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 2
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.set 2
        local.get 6
        i32x4.splat
        local.set 12
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 10
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 9
          local.get 6
          i32.const 1
          i32.shl
          i32.add
          v128.load16x4_s align=2
          local.tee 11
          local.get 12
          local.get 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          v128.store align=4
          local.get 11
          local.set 12
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 5
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 11
        i32x4.extract_lane 3
        local.set 6
      end
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load16_s offset=2
        local.tee 5
        local.get 6
        i32.sub
        i32.store offset=4
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 5
        local.set 6
        local.get 3
        i32.const 1
        i32.sub
        local.tee 3
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 5009
      i32.store offset=12
    end)
  ;; Function 8012
  ;; Initial table slot: 5009
  (func $fn_8012 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 8
    local.get 4
    local.get 2
    i32.load16_s
    local.tee 3
    i32.const -1
    local.get 0
    i32.load offset=56
    local.get 0
    i32.load offset=328
    i32.const -1
    i32.xor
    i32.add
    i32.shl
    i32.add
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 2
        i32.const 2
        i32.add
        local.set 9
        local.get 4
        i32.const 4
        i32.add
        local.set 10
        local.get 6
        i32.const 3
        i32.and
        local.set 5
        local.get 4
        local.get 6
        i32.const -4
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 2
        local.get 7
        i32.const 1
        i32.shl
        i32.add
        local.set 2
        local.get 3
        i32x4.splat
        local.set 12
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 10
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 9
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          v128.load16x4_s align=2
          local.tee 11
          local.get 12
          local.get 11
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          v128.store align=4
          local.get 11
          local.set 12
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 6
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 11
        i32x4.extract_lane 3
        local.set 3
      end
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load16_s offset=2
        local.tee 6
        local.get 3
        i32.sub
        i32.store offset=4
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 6
        local.set 3
        local.get 5
        i32.const 1
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 8
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=200
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          i32.const 52
          i32.add
          local.get 2
          i32.load offset=52
          i32.const 1
          i32.sub
          local.tee 3
          i32.store
          local.get 3
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          i32.load offset=200
          local.get 0
          i32.load offset=264
          i32.div_u
          i32.store offset=52
          i32.const 5009
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=316
        i32.const 1
        i32.sub
        local.tee 0
        i32.const 6
        i32.gt_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 2
        i32.shl
        i32.const 1827276
        i32.add
        i32.load
      end
      i32.store offset=12
    end)
  ;; Function 8013
  ;; Public source: simple_downscale | match: likely
  ;; Initial table slot: 5007
  (func $fn_8013 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=328
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          i32.sub
          i32.const 16
          i32.lt_u
          br_if 0 (;@3;)
          local.get 3
          i32.const 7
          i32.and
          local.set 6
          local.get 2
          local.get 3
          i32.const -8
          i32.and
          local.tee 8
          i32.const 1
          i32.shl
          local.tee 0
          i32.add
          local.set 4
          local.get 0
          local.get 1
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 2
            local.get 7
            i32.const 1
            i32.shl
            local.tee 9
            i32.add
            local.get 1
            local.get 9
            i32.add
            v128.load align=2
            local.tee 10
            i32x4.extend_low_i16x8_s
            local.get 5
            i32x4.shr_s
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            local.get 10
            i32x4.extend_high_i16x8_s
            local.get 5
            i32x4.shr_s
            v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
            v128.and
            i16x8.narrow_i32x4_u
            v128.store align=2
            local.get 7
            i32.const 8
            i32.add
            local.tee 7
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 0
        local.get 2
        local.set 4
        local.get 3
        local.set 6
      end
      local.get 6
      i32.const 1
      i32.sub
      local.get 6
      i32.const 3
      i32.and
      local.tee 2
      if  ;; label = @2
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 4
          local.get 0
          i32.load16_s
          local.get 5
          i32.shr_s
          i32.store16
          local.get 6
          i32.const 1
          i32.sub
          local.set 6
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 0
          i32.const 2
          i32.add
          local.set 0
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 0
        i32.load16_s
        local.get 5
        i32.shr_s
        i32.store16
        local.get 4
        local.get 0
        i32.load16_s offset=2
        local.get 5
        i32.shr_s
        i32.store16 offset=2
        local.get 4
        local.get 0
        i32.load16_s offset=4
        local.get 5
        i32.shr_s
        i32.store16 offset=4
        local.get 4
        local.get 0
        i32.load16_s offset=6
        local.get 5
        i32.shr_s
        i32.store16 offset=6
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 0
        i32.const 8
        i32.add
        local.set 0
        local.get 6
        i32.const 4
        i32.sub
        local.tee 6
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8014
  ;; Initial table slot: 5006
  (func $fn_8014 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=360
    i32.const 5007
    i32.const 5008
    local.get 0
    i32.load offset=328
    select
    i32.store offset=92
    local.get 0
    i32.load offset=200
    local.tee 1
    local.get 0
    i32.load offset=264
    i32.rem_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.store offset=24
      local.get 2
      i32.const 127
      i32.store offset=20
      local.get 0
      i32.load
      local.get 0
      i32.load offset=264
      i32.store offset=28
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=60
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.load offset=264
        local.set 2
        local.get 0
        i32.load offset=200
        local.set 3
        local.get 0
        i32.load offset=360
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 4
        i32.const 5009
        i32.store offset=12
        local.get 4
        local.get 3
        local.get 2
        i32.div_u
        i32.store offset=52
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=60
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8015
  ;; Initial table slot: 5005
  (func $fn_8015 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 11
    local.get 4
    local.get 2
    i32.load8_u
    local.tee 6
    local.get 3
    i32.load8_u
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 4
        i32.const 4
        i32.add
        local.tee 8
        local.get 3
        local.get 5
        i32.add
        i32.lt_u
        local.get 4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.tee 9
        local.get 3
        i32.const 1
        i32.add
        i32.gt_u
        i32.and
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 8
        local.get 2
        local.get 5
        i32.add
        i32.lt_u
        local.get 2
        i32.const 1
        i32.add
        local.get 9
        i32.lt_u
        i32.and
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 9
        local.get 2
        i32.const 1
        i32.add
        local.set 10
        local.get 4
        i32.const 4
        i32.add
        local.set 12
        local.get 7
        i32.const 3
        i32.and
        local.set 5
        local.get 3
        local.get 7
        i32.const -4
        i32.and
        local.tee 8
        i32.add
        local.set 3
        local.get 2
        local.get 8
        i32.add
        local.set 2
        local.get 4
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 6
        i32x4.splat
        local.set 14
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 12
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 6
          local.get 10
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 13
          local.get 14
          local.get 13
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          local.get 6
          local.get 9
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.add
          i32.const 1
          i32x4.shr_u
          i32x4.sub
          v128.store align=4
          local.get 13
          local.set 14
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 8
        i32.eq
        br_if 1 (;@1;)
        local.get 13
        i32x4.extract_lane 3
        local.set 6
      end
      local.get 5
      i32.const 1
      i32.sub
      local.get 5
      i32.const 3
      i32.and
      local.tee 9
      if  ;; label = @2
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 6
          local.get 3
          i32.load8_u offset=1
          i32.add
          local.set 10
          local.get 4
          local.get 2
          i32.load8_u offset=1
          local.tee 6
          local.get 10
          i32.const 1
          i32.shr_u
          i32.sub
          i32.store offset=4
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load8_u offset=1
        local.tee 7
        local.get 6
        local.get 3
        i32.load8_u offset=1
        i32.add
        i32.const 1
        i32.shr_u
        i32.sub
        i32.store offset=4
        local.get 4
        local.get 2
        i32.load8_u offset=2
        local.tee 6
        local.get 7
        local.get 3
        i32.load8_u offset=2
        i32.add
        i32.const 1
        i32.shr_u
        i32.sub
        i32.store offset=8
        local.get 4
        local.get 2
        i32.load8_u offset=3
        local.tee 7
        local.get 6
        local.get 3
        i32.load8_u offset=3
        i32.add
        i32.const 1
        i32.shr_u
        i32.sub
        i32.store offset=12
        local.get 4
        local.get 2
        i32.load8_u offset=4
        local.tee 6
        local.get 7
        local.get 3
        i32.load8_u offset=4
        i32.add
        i32.const 1
        i32.shr_u
        i32.sub
        i32.store offset=16
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 5
        i32.const 4
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 4998
      i32.store offset=12
    end)
  ;; Function 8016
  ;; Initial table slot: 5004
  (func $fn_8016 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 12
    local.get 4
    local.get 2
    i32.load8_u
    local.tee 6
    local.get 3
    i32.load8_u
    local.tee 9
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 8
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 8
          local.set 7
          br 1 (;@2;)
        end
        local.get 4
        i32.const 4
        i32.add
        local.tee 11
        local.get 3
        local.get 5
        i32.add
        i32.lt_u
        local.get 4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.tee 7
        local.get 3
        i32.const 1
        i32.add
        i32.gt_u
        i32.and
        if  ;; label = @3
          local.get 8
          local.set 7
          br 1 (;@2;)
        end
        local.get 11
        local.get 2
        local.get 5
        i32.add
        i32.lt_u
        local.get 2
        i32.const 1
        i32.add
        local.get 7
        i32.lt_u
        i32.and
        if  ;; label = @3
          local.get 8
          local.set 7
          br 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 13
        local.get 2
        i32.const 1
        i32.add
        local.set 11
        local.get 4
        i32.const 4
        i32.add
        local.set 5
        local.get 8
        i32.const 3
        i32.and
        local.set 7
        local.get 3
        local.get 8
        i32.const -4
        i32.and
        local.tee 10
        i32.add
        local.set 3
        local.get 2
        local.get 10
        i32.add
        local.set 2
        local.get 4
        local.get 10
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 6
        i32x4.splat
        local.set 16
        local.get 9
        i32x4.splat
        local.set 14
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 5
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 6
          local.get 11
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 15
          local.get 16
          local.get 15
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          local.get 14
          local.get 6
          local.get 13
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          i32.const 1
          i32x4.shr_s
          local.get 14
          i32x4.add
          i32x4.sub
          v128.store align=4
          local.get 15
          local.set 16
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 8
        local.get 10
        i32.eq
        br_if 1 (;@1;)
        local.get 15
        i32x4.extract_lane 3
        local.set 6
        local.get 14
        i32x4.extract_lane 3
        local.set 9
      end
      local.get 7
      i32.const 1
      i32.and
      if (result i32)  ;; label = @2
        local.get 6
        local.get 9
        i32.sub
        local.set 5
        local.get 4
        local.get 2
        i32.load8_u offset=1
        local.tee 6
        local.get 3
        i32.load8_u offset=1
        local.tee 9
        local.get 5
        i32.const 1
        i32.shr_s
        i32.add
        i32.sub
        i32.store offset=4
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 7
        i32.const 1
        i32.sub
      else
        local.get 7
      end
      local.set 5
      local.get 7
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load8_u offset=1
        local.tee 8
        local.get 3
        i32.load8_u offset=1
        local.tee 7
        local.get 6
        local.get 9
        i32.sub
        i32.const 1
        i32.shr_s
        i32.add
        i32.sub
        i32.store offset=4
        local.get 4
        local.get 2
        i32.load8_u offset=2
        local.tee 6
        local.get 3
        i32.load8_u offset=2
        local.tee 9
        local.get 8
        local.get 7
        i32.sub
        i32.const 1
        i32.shr_s
        i32.add
        i32.sub
        i32.store offset=8
        local.get 3
        i32.const 2
        i32.add
        local.set 3
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 5
        i32.const 2
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 12
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 2
      i32.const 52
      i32.add
      local.get 2
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 1
      i32.store
      local.get 1
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 2
      i32.const 4998
      i32.store offset=12
    end)
  ;; Function 8017
  ;; Initial table slot: 5003
  (func $fn_8017 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 11
    local.get 4
    local.get 2
    i32.load8_u
    local.tee 6
    local.get 3
    i32.load8_u
    local.tee 9
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 7
          local.set 8
          br 1 (;@2;)
        end
        local.get 4
        i32.const 4
        i32.add
        local.tee 8
        local.get 3
        local.get 5
        i32.add
        i32.lt_u
        local.get 4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.tee 10
        local.get 3
        i32.const 1
        i32.add
        i32.gt_u
        i32.and
        if  ;; label = @3
          local.get 7
          local.set 8
          br 1 (;@2;)
        end
        local.get 8
        local.get 2
        local.get 5
        i32.add
        i32.lt_u
        local.get 2
        i32.const 1
        i32.add
        local.get 10
        i32.lt_u
        i32.and
        if  ;; label = @3
          local.get 7
          local.set 8
          br 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 10
        local.get 2
        i32.const 1
        i32.add
        local.set 12
        local.get 4
        i32.const 4
        i32.add
        local.set 13
        local.get 7
        i32.const 3
        i32.and
        local.set 8
        local.get 3
        local.get 7
        i32.const -4
        i32.and
        local.tee 5
        i32.add
        local.set 3
        local.get 2
        local.get 5
        i32.add
        local.set 2
        local.get 4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 6
        i32x4.splat
        local.set 14
        local.get 9
        i32x4.splat
        local.set 15
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 13
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 6
          local.get 12
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 16
          local.get 14
          local.get 16
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          local.get 6
          local.get 10
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 14
          local.get 15
          local.get 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          i32.const 1
          i32x4.shr_s
          i32x4.add
          i32x4.sub
          v128.store align=4
          local.get 14
          local.set 15
          local.get 16
          local.set 14
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 5
        local.get 7
        i32.eq
        br_if 1 (;@1;)
        local.get 14
        i32x4.extract_lane 3
        local.set 6
        local.get 15
        i32x4.extract_lane 3
        local.set 9
      end
      block (result i32)  ;; label = @2
        local.get 8
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 9
          local.set 7
          local.get 8
          br 1 (;@2;)
        end
        local.get 6
        local.get 3
        i32.load8_u offset=1
        local.tee 7
        local.get 9
        i32.sub
        i32.const 1
        i32.shr_s
        i32.add
        local.set 5
        local.get 4
        local.get 2
        i32.load8_u offset=1
        local.tee 6
        local.get 5
        i32.sub
        i32.store offset=4
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 8
        i32.const 1
        i32.sub
      end
      local.set 5
      local.get 8
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load8_u offset=1
        local.tee 8
        local.get 6
        local.get 3
        i32.load8_u offset=1
        local.tee 9
        local.get 7
        i32.sub
        i32.const 1
        i32.shr_s
        i32.add
        i32.sub
        i32.store offset=4
        local.get 4
        local.get 2
        i32.load8_u offset=2
        local.tee 6
        local.get 8
        local.get 3
        i32.load8_u offset=2
        local.tee 7
        local.get 9
        i32.sub
        i32.const 1
        i32.shr_s
        i32.add
        i32.sub
        i32.store offset=8
        local.get 3
        i32.const 2
        i32.add
        local.set 3
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 5
        i32.const 2
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 4998
      i32.store offset=12
    end)
  ;; Function 8018
  ;; Public source: portable::matrix_2x3(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 284
  (func $fn_8018 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat
    f32x4.mul
    local.get 1
    v128.load32_splat offset=8
    local.get 5
    local.get 1
    v128.load32_splat offset=4
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 4
    local.get 1
    v128.load32_splat offset=12
    f32x4.mul
    local.get 1
    v128.load32_splat offset=20
    local.get 5
    local.get 1
    v128.load32_splat offset=16
    f32x4.mul
    f32x4.add
    f32x4.add
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8019
  ;; Initial table slot: 5002
  (func $fn_8019 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 11
    local.get 4
    local.get 2
    i32.load8_u
    local.tee 6
    local.get 3
    i32.load8_u
    local.tee 8
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 4
        i32.const 4
        i32.add
        local.tee 9
        local.get 3
        local.get 5
        i32.add
        i32.lt_u
        local.get 4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.tee 10
        local.get 3
        i32.const 1
        i32.add
        i32.gt_u
        i32.and
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 9
        local.get 2
        local.get 5
        i32.add
        i32.lt_u
        local.get 2
        i32.const 1
        i32.add
        local.get 10
        i32.lt_u
        i32.and
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 10
        local.get 2
        i32.const 1
        i32.add
        local.set 12
        local.get 4
        i32.const 4
        i32.add
        local.set 13
        local.get 7
        i32.const 3
        i32.and
        local.set 5
        local.get 3
        local.get 7
        i32.const -4
        i32.and
        local.tee 9
        i32.add
        local.set 3
        local.get 2
        local.get 9
        i32.add
        local.set 2
        local.get 4
        local.get 9
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 6
        i32x4.splat
        local.set 14
        local.get 8
        i32x4.splat
        local.set 15
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 13
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 15
          local.get 6
          local.get 10
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 15
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          local.get 14
          local.get 6
          local.get 12
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 14
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          local.get 15
          i32x4.add
          i32x4.sub
          local.get 14
          i32x4.add
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 9
        i32.eq
        br_if 1 (;@1;)
        local.get 14
        i32x4.extract_lane 3
        local.set 6
        local.get 15
        i32x4.extract_lane 3
        local.set 8
      end
      local.get 5
      i32.const 1
      i32.sub
      local.get 5
      i32.const 3
      i32.and
      local.tee 10
      if  ;; label = @2
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 4
          local.get 8
          local.get 6
          local.get 3
          i32.load8_u offset=1
          local.tee 8
          i32.add
          i32.sub
          local.get 2
          i32.load8_u offset=1
          local.tee 6
          i32.add
          i32.store offset=4
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load8_u offset=1
        local.tee 7
        local.get 8
        local.get 6
        local.get 3
        i32.load8_u offset=1
        local.tee 8
        i32.add
        i32.sub
        i32.add
        i32.store offset=4
        local.get 4
        local.get 2
        i32.load8_u offset=2
        local.tee 6
        local.get 8
        local.get 7
        local.get 3
        i32.load8_u offset=2
        local.tee 8
        i32.add
        i32.sub
        i32.add
        i32.store offset=8
        local.get 4
        local.get 2
        i32.load8_u offset=3
        local.tee 7
        local.get 8
        local.get 6
        local.get 3
        i32.load8_u offset=3
        local.tee 8
        i32.add
        i32.sub
        i32.add
        i32.store offset=12
        local.get 4
        local.get 2
        i32.load8_u offset=4
        local.tee 6
        local.get 8
        local.get 7
        local.get 3
        i32.load8_u offset=4
        local.tee 8
        i32.add
        i32.sub
        i32.add
        i32.store offset=16
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 5
        i32.const 4
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 4998
      i32.store offset=12
    end)
  ;; Function 8020
  ;; Initial table slot: 5001
  (func $fn_8020 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=360
    local.set 11
    local.get 4
    local.get 2
    i32.load8_u
    local.get 3
    i32.load8_u
    local.tee 6
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        i32.const 12
        i32.lt_u
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 4
        i32.const 4
        i32.add
        local.tee 8
        local.get 3
        local.get 5
        i32.add
        i32.lt_u
        local.get 4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.tee 9
        local.get 3
        i32.const 1
        i32.add
        i32.gt_u
        i32.and
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 8
        local.get 2
        local.get 5
        i32.add
        i32.lt_u
        local.get 2
        i32.const 1
        i32.add
        local.get 9
        i32.lt_u
        i32.and
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 9
        local.get 2
        i32.const 1
        i32.add
        local.set 10
        local.get 4
        i32.const 4
        i32.add
        local.set 12
        local.get 7
        i32.const 3
        i32.and
        local.set 5
        local.get 3
        local.get 7
        i32.const -4
        i32.and
        local.tee 8
        i32.add
        local.set 3
        local.get 2
        local.get 8
        i32.add
        local.set 2
        local.get 4
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 6
        i32x4.splat
        local.set 13
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 12
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 6
          local.get 10
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 13
          local.get 6
          local.get 9
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 13
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 8
        i32.eq
        br_if 1 (;@1;)
        local.get 13
        i32x4.extract_lane 3
        local.set 6
      end
      local.get 5
      i32.const 1
      i32.sub
      local.get 5
      i32.const 3
      i32.and
      local.tee 9
      if  ;; label = @2
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 2
          i32.load8_u offset=1
          local.get 6
          i32.sub
          local.set 10
          local.get 3
          i32.load8_u offset=1
          local.set 6
          local.get 4
          local.get 10
          i32.store offset=4
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 3
        i32.load8_u offset=1
        local.set 7
        local.get 4
        local.get 2
        i32.load8_u offset=1
        local.get 6
        i32.sub
        i32.store offset=4
        local.get 3
        i32.load8_u offset=2
        local.set 6
        local.get 4
        local.get 2
        i32.load8_u offset=2
        local.get 7
        i32.sub
        i32.store offset=8
        local.get 3
        i32.load8_u offset=3
        local.set 7
        local.get 4
        local.get 2
        i32.load8_u offset=3
        local.get 6
        i32.sub
        i32.store offset=12
        local.get 3
        i32.load8_u offset=4
        local.set 6
        local.get 4
        local.get 2
        i32.load8_u offset=4
        local.get 7
        i32.sub
        i32.store offset=16
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 5
        i32.const 4
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 4998
      i32.store offset=12
    end)
  ;; Function 8021
  ;; Initial table slot: 5000
  (func $fn_8021 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=360
    local.set 9
    local.get 4
    local.get 2
    i32.load8_u
    local.get 3
    i32.load8_u
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 7
        i32.const 12
        i32.lt_u
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 4
        i32.const 4
        i32.add
        local.tee 6
        local.get 3
        local.get 5
        i32.add
        i32.lt_u
        local.get 4
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.tee 8
        local.get 3
        i32.const 1
        i32.add
        i32.gt_u
        i32.and
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 6
        local.get 2
        local.get 5
        i32.add
        i32.lt_u
        local.get 2
        i32.const 1
        i32.add
        local.get 8
        i32.lt_u
        i32.and
        if  ;; label = @3
          local.get 7
          local.set 5
          br 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 10
        local.get 2
        i32.const 1
        i32.add
        local.set 11
        local.get 4
        i32.const 4
        i32.add
        local.set 12
        local.get 7
        i32.const 3
        i32.and
        local.set 5
        local.get 3
        local.get 7
        i32.const -4
        i32.and
        local.tee 8
        i32.add
        local.set 3
        local.get 2
        local.get 8
        i32.add
        local.set 2
        local.get 4
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 12
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 6
          local.get 11
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.get 6
          local.get 10
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          i32x4.sub
          v128.store align=4
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 7
        local.get 8
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 5
      i32.const 1
      i32.sub
      local.get 5
      i32.const 3
      i32.and
      local.tee 8
      if  ;; label = @2
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 4
          local.get 2
          i32.load8_u offset=1
          local.get 3
          i32.load8_u offset=1
          i32.sub
          i32.store offset=4
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load8_u offset=1
        local.get 3
        i32.load8_u offset=1
        i32.sub
        i32.store offset=4
        local.get 4
        local.get 2
        i32.load8_u offset=2
        local.get 3
        i32.load8_u offset=2
        i32.sub
        i32.store offset=8
        local.get 4
        local.get 2
        i32.load8_u offset=3
        local.get 3
        i32.load8_u offset=3
        i32.sub
        i32.store offset=12
        local.get 4
        local.get 2
        i32.load8_u offset=4
        local.get 3
        i32.load8_u offset=4
        i32.sub
        i32.store offset=16
        local.get 3
        i32.const 4
        i32.add
        local.set 3
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 5
        i32.const 4
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 4998
      i32.store offset=12
    end)
  ;; Function 8022
  ;; Initial table slot: 4999
  (func $fn_8022 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 10
    local.get 4
    local.get 2
    i32.load8_u
    local.tee 7
    local.get 3
    i32.load8_u
    i32.sub
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.add
        local.set 9
        block  ;; label = @3
          local.get 4
          i32.const 4
          i32.add
          local.tee 11
          local.get 2
          local.get 5
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 9
          local.get 4
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 6
        i32.const 3
        i32.and
        local.set 5
        local.get 2
        local.get 6
        i32.const -4
        i32.and
        local.tee 8
        i32.add
        local.set 2
        local.get 4
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 7
        i32x4.splat
        local.set 13
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 11
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          local.get 9
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 12
          local.get 13
          local.get 12
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          v128.store align=4
          local.get 12
          local.set 13
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 6
        local.get 8
        i32.eq
        br_if 1 (;@1;)
        local.get 12
        i32x4.extract_lane 3
        local.set 7
      end
      local.get 5
      i32.const 1
      i32.sub
      block  ;; label = @2
        local.get 5
        i32.const 3
        i32.and
        local.tee 9
        i32.eqz
        if  ;; label = @3
          local.get 7
          local.set 3
          br 1 (;@2;)
        end
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 4
          local.get 2
          i32.load8_u offset=1
          local.tee 3
          local.get 7
          i32.sub
          i32.store offset=4
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 3
          local.set 7
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load8_u offset=1
        local.tee 6
        local.get 3
        i32.sub
        i32.store offset=4
        local.get 4
        local.get 2
        i32.load8_u offset=2
        local.tee 3
        local.get 6
        i32.sub
        i32.store offset=8
        local.get 4
        local.get 2
        i32.load8_u offset=3
        local.tee 6
        local.get 3
        i32.sub
        i32.store offset=12
        local.get 4
        local.get 2
        i32.load8_u offset=4
        local.tee 3
        local.get 6
        i32.sub
        i32.store offset=16
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 5
        i32.const 4
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=200
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.tee 1
      i32.const 52
      i32.add
      local.get 1
      i32.load offset=52
      i32.const 1
      i32.sub
      local.tee 2
      i32.store
      local.get 2
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=200
      local.get 0
      i32.load offset=264
      i32.div_u
      i32.store offset=52
      local.get 1
      i32.const 4998
      i32.store offset=12
    end)
  ;; Function 8023
  ;; Initial table slot: 4998
  (func $fn_8023 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.load offset=360
    local.set 10
    local.get 4
    local.get 2
    i32.load8_u
    local.tee 7
    i32.const -1
    local.get 0
    i32.load offset=56
    local.get 0
    i32.load offset=328
    i32.const -1
    i32.xor
    i32.add
    i32.shl
    i32.add
    i32.store
    block  ;; label = @1
      local.get 5
      i32.const 1
      i32.sub
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 2
        i32.const 1
        i32.add
        local.set 9
        block  ;; label = @3
          local.get 4
          i32.const 4
          i32.add
          local.tee 11
          local.get 2
          local.get 5
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 9
          local.get 4
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 6
          local.set 5
          br 1 (;@2;)
        end
        local.get 6
        i32.const 3
        i32.and
        local.set 5
        local.get 2
        local.get 6
        i32.const -4
        i32.and
        local.tee 8
        i32.add
        local.set 2
        local.get 4
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        local.get 7
        i32x4.splat
        local.set 13
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 11
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          local.get 3
          local.get 9
          i32.add
          v128.load32_zero align=1
          i16x8.extend_low_i8x16_u
          i32x4.extend_low_i16x8_u
          local.tee 12
          local.get 13
          local.get 12
          i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
          i32x4.sub
          v128.store align=4
          local.get 12
          local.set 13
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 6
        local.get 8
        i32.eq
        br_if 1 (;@1;)
        local.get 12
        i32x4.extract_lane 3
        local.set 7
      end
      local.get 5
      i32.const 1
      i32.sub
      block  ;; label = @2
        local.get 5
        i32.const 3
        i32.and
        local.tee 9
        i32.eqz
        if  ;; label = @3
          local.get 7
          local.set 3
          br 1 (;@2;)
        end
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 4
          local.get 2
          i32.load8_u offset=1
          local.tee 3
          local.get 7
          i32.sub
          i32.store offset=4
          local.get 5
          i32.const 1
          i32.sub
          local.set 5
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 3
          local.set 7
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.load8_u offset=1
        local.tee 6
        local.get 3
        i32.sub
        i32.store offset=4
        local.get 4
        local.get 2
        i32.load8_u offset=2
        local.tee 3
        local.get 6
        i32.sub
        i32.store offset=8
        local.get 4
        local.get 2
        i32.load8_u offset=3
        local.tee 6
        local.get 3
        i32.sub
        i32.store offset=12
        local.get 4
        local.get 2
        i32.load8_u offset=4
        local.tee 3
        local.get 6
        i32.sub
        i32.store offset=16
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        local.get 4
        i32.const 16
        i32.add
        local.set 4
        local.get 5
        i32.const 4
        i32.sub
        local.tee 5
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 10
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=200
          i32.eqz
          br_if 0 (;@3;)
          local.get 10
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.tee 2
          i32.const 52
          i32.add
          local.get 2
          i32.load offset=52
          i32.const 1
          i32.sub
          local.tee 3
          i32.store
          local.get 3
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          i32.load offset=200
          local.get 0
          i32.load offset=264
          i32.div_u
          i32.store offset=52
          i32.const 4998
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=316
        i32.const 1
        i32.sub
        local.tee 0
        i32.const 6
        i32.gt_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 2
        i32.shl
        i32.const 1827248
        i32.add
        i32.load
      end
      i32.store offset=12
    end)
  ;; Function 8024
  ;; Initial table slot: 4997
  (func $fn_8024 (type 6) (param i32 i32 i32 i32)
    local.get 3
    if  ;; label = @1
      local.get 2
      local.get 1
      local.get 3
      memory.copy
    end)
  ;; Function 8025
  ;; Public source: simple_downscale | third_party/externals/libjpeg-turbo/src/jclossls.c | match: exact
  ;; Initial table slot: 4996
  (func $fn_8025 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 328
    i32.add
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 12
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          local.get 1
          local.get 3
          i32.add
          i32.lt_u
          local.get 1
          local.get 2
          local.get 3
          i32.add
          local.tee 4
          i32.lt_u
          i32.and
          br_if 0 (;@3;)
          local.get 2
          local.get 0
          i32.const 332
          i32.add
          i32.lt_u
          local.get 4
          local.get 5
          i32.gt_u
          i32.and
          br_if 0 (;@3;)
          local.get 3
          i32.const 3
          i32.and
          local.set 6
          local.get 2
          local.get 3
          i32.const -4
          i32.and
          local.tee 8
          i32.add
          local.set 4
          local.get 1
          local.get 8
          i32.add
          local.set 0
          local.get 5
          i32.load
          local.set 9
          loop  ;; label = @4
            local.get 2
            local.get 7
            i32.add
            local.get 1
            local.get 7
            i32.add
            v128.load32_zero align=1
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            local.get 9
            i32x4.shr_u
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i8x16.shuffle 0 4 8 12 0 0 0 0 0 0 0 0 0 0 0 0
            v128.store32_lane align=1 0
            local.get 7
            i32.const 4
            i32.add
            local.tee 7
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 8
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        local.set 0
        local.get 2
        local.set 4
        local.get 3
        local.set 6
      end
      local.get 6
      i32.const 1
      i32.sub
      local.get 6
      i32.const 3
      i32.and
      local.tee 2
      if  ;; label = @2
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 4
          local.get 0
          i32.load8_u
          local.get 5
          i32.load
          i32.shr_u
          i32.store8
          local.get 6
          i32.const 1
          i32.sub
          local.set 6
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 3
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        local.get 0
        i32.load8_u
        local.get 5
        i32.load
        i32.shr_u
        i32.store8
        local.get 4
        local.get 0
        i32.load8_u offset=1
        local.get 5
        i32.load
        i32.shr_u
        i32.store8 offset=1
        local.get 4
        local.get 0
        i32.load8_u offset=2
        local.get 5
        i32.load
        i32.shr_u
        i32.store8 offset=2
        local.get 4
        local.get 0
        i32.load8_u offset=3
        local.get 5
        i32.load
        i32.shr_u
        i32.store8 offset=3
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        local.get 6
        i32.const 4
        i32.sub
        local.tee 6
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8026
  ;; Initial table slot: 4995
  (func $fn_8026 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=360
    i32.const 4996
    i32.const 4997
    local.get 0
    i32.load offset=328
    select
    i32.store offset=92
    local.get 0
    i32.load offset=200
    local.tee 1
    local.get 0
    i32.load offset=264
    i32.rem_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      local.get 1
      i32.store offset=24
      local.get 2
      i32.const 129
      i32.store offset=20
      local.get 0
      i32.load
      local.get 0
      i32.load offset=264
      i32.store offset=28
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=60
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      i32.const 0
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.load offset=264
        local.set 2
        local.get 0
        i32.load offset=200
        local.set 3
        local.get 0
        i32.load offset=360
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.tee 4
        i32.const 4998
        i32.store offset=12
        local.get 4
        local.get 3
        local.get 2
        i32.div_u
        i32.store offset=52
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        local.get 0
        i32.load offset=60
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8027
  ;; Public source: pre_process_data | match: likely
  ;; Initial table slot: 4994
  (func $fn_8027 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 7
      local.get 3
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=332
      i32.load offset=20
      local.set 13
      local.get 0
      i32.load offset=340
      local.tee 9
      i32.const 16
      i32.add
      local.set 12
      loop  ;; label = @2
        local.get 5
        i32.load
        local.get 6
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.get 12
        local.get 9
        i32.load offset=60
        local.tee 8
        local.get 0
        i32.load offset=236
        local.get 8
        i32.sub
        local.tee 8
        local.get 3
        local.get 7
        i32.sub
        local.tee 7
        local.get 7
        local.get 8
        i32.gt_u
        select
        local.tee 7
        local.get 0
        i32.load offset=352
        i32.load offset=12
        call_indirect (type 9)
        local.get 2
        local.get 2
        i32.load
        local.get 7
        i32.add
        i32.store
        local.get 9
        local.get 9
        i32.load offset=60
        local.get 7
        i32.add
        local.tee 8
        i32.store offset=60
        local.get 9
        local.get 9
        i32.load offset=56
        local.tee 11
        local.get 7
        i32.sub
        i32.store offset=56
        local.get 0
        i32.load offset=236
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              local.get 11
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              local.get 10
              i32.ge_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 8
              local.get 9
              local.get 0
              i32.load offset=60
              local.tee 11
              i32.const 0
              i32.gt_s
              if (result i32)  ;; label = @6
                loop  ;; label = @7
                  local.get 9
                  i32.load offset=60
                  local.tee 7
                  local.get 0
                  i32.load offset=236
                  local.tee 14
                  i32.lt_s
                  if  ;; label = @8
                    local.get 12
                    local.get 8
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 10
                    local.get 0
                    i32.load offset=28
                    local.set 11
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 15
                    loop  ;; label = @9
                      local.get 10
                      local.get 15
                      local.get 10
                      local.get 7
                      i32.const 1
                      local.get 11
                      call $fn_850
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 7
                      local.get 14
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 0
                    i32.load offset=60
                    local.set 11
                  end
                  local.get 8
                  i32.const 1
                  i32.add
                  local.tee 8
                  local.get 11
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.load offset=236
              else
                local.get 10
              end
              i32.store offset=60
              br 1 (;@4;)
            end
            local.get 8
            local.get 10
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 12
          i32.const 0
          local.get 4
          local.get 5
          i32.load
          local.get 0
          i32.load offset=356
          i32.load offset=12
          call_indirect (type 9)
          local.get 9
          i32.const 0
          i32.store offset=60
          local.get 5
          local.get 5
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        block  ;; label = @3
          local.get 9
          i32.load offset=56
          br_if 0 (;@3;)
          local.get 5
          i32.load
          local.get 6
          i32.ge_u
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=60
          local.tee 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            i32.const 0
            local.set 1
            i32.const 0
            i32.const 3
            local.get 13
            select
            local.set 3
            local.get 0
            i32.load offset=68
            local.set 8
            loop  ;; label = @5
              local.get 8
              i32.load offset=12
              local.tee 9
              local.get 5
              i32.load
              i32.mul
              local.tee 7
              local.get 6
              local.get 9
              i32.mul
              local.tee 9
              i32.lt_s
              if  ;; label = @6
                local.get 8
                i32.load offset=28
                local.get 3
                i32.shl
                local.set 10
                local.get 4
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 2
                local.get 7
                i32.const 1
                i32.sub
                local.set 12
                loop  ;; label = @7
                  local.get 2
                  local.get 12
                  local.get 2
                  local.get 7
                  i32.const 1
                  local.get 10
                  call $fn_850
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.load offset=60
                local.set 2
              end
              local.get 8
              i32.const 84
              i32.add
              local.set 8
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 2
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 6
          i32.store
          return
        end
        local.get 2
        i32.load
        local.tee 7
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8028
  ;; Public source: pre_process_context | match: likely
  ;; Initial table slot: 4993
  (func $fn_8028 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 5
      i32.load
      local.get 6
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=236
      i32.const 3
      i32.mul
      local.set 15
      local.get 0
      i32.load offset=340
      local.tee 8
      i32.const 16
      i32.add
      local.set 12
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load
              local.tee 7
              local.get 3
              i32.lt_u
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                local.get 12
                local.get 8
                i32.load offset=60
                local.tee 9
                local.get 8
                i32.load offset=68
                local.get 9
                i32.sub
                local.tee 9
                local.get 3
                local.get 7
                i32.sub
                local.tee 7
                local.get 7
                local.get 9
                i32.gt_u
                select
                local.tee 11
                local.get 0
                i32.load offset=352
                i32.load offset=12
                call_indirect (type 9)
                block  ;; label = @7
                  local.get 8
                  i32.load offset=56
                  local.get 0
                  i32.load offset=32
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=60
                  local.tee 7
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 10
                  local.get 0
                  i32.load offset=236
                  local.tee 9
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 9
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 12
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 13
                      i32.const 1
                      local.set 7
                      loop  ;; label = @10
                        local.get 13
                        i32.load
                        local.tee 9
                        i32.const 0
                        local.get 9
                        i32.const 0
                        local.get 7
                        i32.sub
                        i32.const 1
                        local.get 0
                        i32.load offset=28
                        call $fn_850
                        local.get 7
                        local.get 0
                        i32.load offset=236
                        local.tee 9
                        i32.lt_s
                        local.get 7
                        i32.const 1
                        i32.add
                        local.set 7
                        br_if 0 (;@10;)
                      end
                      local.get 0
                      i32.load offset=60
                      local.set 7
                    end
                    local.get 10
                    i32.const 1
                    i32.add
                    local.tee 10
                    local.get 7
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                local.get 2
                i32.load
                local.get 11
                i32.add
                i32.store
                local.get 8
                local.get 8
                i32.load offset=60
                local.get 11
                i32.add
                local.tee 10
                i32.store offset=60
                local.get 8
                local.get 8
                i32.load offset=56
                local.get 11
                i32.sub
                i32.store offset=56
                local.get 8
                i32.load offset=68
                local.set 9
                br 1 (;@5;)
              end
              local.get 8
              i32.load offset=56
              br_if 4 (;@1;)
              local.get 8
              i32.load offset=60
              local.tee 10
              local.get 8
              i32.load offset=68
              local.tee 9
              i32.ge_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 11
              local.get 8
              local.get 0
              i32.load offset=60
              local.tee 10
              i32.const 0
              i32.gt_s
              if (result i32)  ;; label = @6
                loop  ;; label = @7
                  local.get 8
                  i32.load offset=60
                  local.tee 7
                  local.get 8
                  i32.load offset=68
                  local.tee 13
                  i32.lt_s
                  if  ;; label = @8
                    local.get 12
                    local.get 11
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 9
                    local.get 0
                    i32.load offset=28
                    local.set 10
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 14
                    loop  ;; label = @9
                      local.get 9
                      local.get 14
                      local.get 9
                      local.get 7
                      i32.const 1
                      local.get 10
                      call $fn_850
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 7
                      local.get 13
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 0
                    i32.load offset=60
                    local.set 10
                  end
                  local.get 11
                  i32.const 1
                  i32.add
                  local.tee 11
                  local.get 10
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                local.get 8
                i32.load offset=68
              else
                local.get 9
              end
              i32.store offset=60
              local.get 5
              i32.load
              local.set 7
              br 1 (;@4;)
            end
            local.get 5
            i32.load
            local.tee 7
            local.get 9
            local.get 10
            i32.ne
            br_if 1 (;@3;)
            drop
          end
          local.get 0
          local.get 12
          local.get 8
          i32.load offset=64
          local.get 4
          local.get 7
          local.get 0
          i32.load offset=356
          i32.load offset=12
          call_indirect (type 9)
          local.get 5
          local.get 5
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 8
          local.get 0
          i32.load offset=236
          local.tee 9
          local.get 8
          i32.load offset=64
          i32.add
          local.tee 7
          i32.const 0
          local.get 7
          local.get 15
          i32.lt_s
          select
          i32.store offset=64
          local.get 8
          local.get 15
          local.get 8
          i32.load offset=60
          local.tee 7
          i32.le_s
          if (result i32)  ;; label = @4
            local.get 8
            i32.const 0
            i32.store offset=60
            i32.const 0
          else
            local.get 7
          end
          local.get 9
          i32.add
          i32.store offset=68
          local.get 5
          i32.load
        end
        local.get 6
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8029
  ;; Public source: portable::matrix_scale_translate(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 283
  (func $fn_8029 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat offset=8
    local.get 4
    local.get 1
    v128.load32_splat
    f32x4.mul
    f32x4.add
    local.get 1
    v128.load32_splat offset=12
    local.get 5
    local.get 1
    v128.load32_splat offset=4
    f32x4.mul
    f32x4.add
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8030
  ;; Public source: int_downsample | match: likely
  ;; Initial table slot: 4991
  (func $fn_8030 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=236
    local.tee 11
    local.get 1
    i32.load offset=12
    local.tee 13
    i32.div_s
    local.tee 15
    local.get 0
    i32.load offset=232
    local.get 1
    i32.load offset=8
    i32.div_s
    local.tee 7
    i32.mul
    local.tee 16
    i32.const 2
    i32.div_s
    local.set 17
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 8
    block  ;; label = @1
      local.get 11
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      local.get 8
      i32.mul
      local.get 0
      i32.load offset=28
      local.tee 14
      i32.sub
      local.tee 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 7
      i32.and
      local.set 6
      local.get 1
      i32.const 2147483640
      i32.and
      local.tee 12
      i32.const 1
      i32.shl
      local.set 18
      local.get 1
      i32.const 8
      i32.lt_u
      local.set 19
      loop  ;; label = @2
        local.get 2
        local.get 10
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 14
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        i32.const 2
        i32.sub
        i32.load16_u
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 19
            if  ;; label = @5
              local.get 9
              local.set 5
              local.get 1
              local.set 0
              br 1 (;@4;)
            end
            local.get 9
            local.get 18
            i32.add
            local.set 5
            local.get 4
            i16x8.splat
            local.set 21
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 9
              local.get 0
              i32.const 1
              i32.shl
              i32.add
              local.get 21
              v128.store align=2
              local.get 0
              i32.const 8
              i32.add
              local.tee 0
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 6
            local.set 0
            local.get 1
            local.get 12
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 4
          i32.store16
          local.get 0
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=2
          local.get 0
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=4
          local.get 0
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=6
          local.get 0
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=8
          local.get 0
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=10
          local.get 0
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=12
        end
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 11
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 13
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 15
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 7
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 7
          i32.const 2147483644
          i32.and
          local.tee 9
          i32.const 1
          i32.shl
          local.set 18
          i32.const 0
          local.set 10
          local.get 7
          i32.const 4
          i32.lt_u
          local.set 19
          i32.const 0
          local.set 11
          loop  ;; label = @4
            local.get 2
            local.get 10
            i32.const 2
            i32.shl
            i32.add
            local.set 20
            local.get 3
            local.get 11
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 12
            i32.const 0
            local.set 5
            i32.const 0
            local.set 14
            loop  ;; label = @5
              i32.const 0
              local.set 1
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 20
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 5
                i32.const 1
                i32.shl
                i32.add
                local.set 6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 19
                    if  ;; label = @9
                      local.get 6
                      local.set 0
                      i32.const 0
                      local.set 6
                      br 1 (;@8;)
                    end
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    local.get 1
                    i32x4.replace_lane 0
                    local.set 21
                    local.get 6
                    local.get 18
                    i32.add
                    local.set 0
                    i32.const 0
                    local.set 1
                    loop  ;; label = @9
                      local.get 21
                      local.get 6
                      local.get 1
                      i32.const 1
                      i32.shl
                      i32.add
                      v128.load16x4_u align=2
                      i32x4.add
                      local.set 21
                      local.get 1
                      i32.const 4
                      i32.add
                      local.tee 1
                      local.get 9
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 21
                    local.get 21
                    local.get 21
                    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                    i32x4.add
                    local.tee 21
                    local.get 21
                    local.get 21
                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                    i32x4.add
                    i32x4.extract_lane 0
                    local.set 1
                    local.get 9
                    local.set 6
                    local.get 7
                    local.get 9
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 1
                    local.get 0
                    i32.load16_u
                    i32.add
                    local.set 1
                    local.get 0
                    i32.const 2
                    i32.add
                    local.set 0
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 6
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 15
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 12
              local.get 1
              local.get 17
              i32.add
              local.get 16
              i32.div_s
              i32.store16
              local.get 5
              local.get 7
              i32.add
              local.set 5
              local.get 12
              i32.const 2
              i32.add
              local.set 12
              local.get 14
              i32.const 1
              i32.add
              local.tee 14
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            local.get 15
            i32.add
            local.set 10
            local.get 11
            i32.const 1
            i32.add
            local.tee 11
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 8
        i32.const -8
        i32.and
        local.tee 5
        i32.const 1
        i32.shl
        local.set 9
        local.get 17
        local.get 16
        i32.div_s
        local.tee 6
        i16x8.splat
        local.set 21
        i32.const 0
        local.set 4
        local.get 8
        i32.const 8
        i32.lt_u
        local.set 7
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              if  ;; label = @6
                local.get 2
                local.set 0
                i32.const 0
                local.set 1
                br 1 (;@5;)
              end
              local.get 2
              local.get 9
              i32.add
              local.set 0
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 2
                local.get 1
                i32.const 1
                i32.shl
                i32.add
                local.get 21
                v128.store align=2
                local.get 1
                i32.const 8
                i32.add
                local.tee 1
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 5
              local.tee 1
              local.get 8
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 0
              local.get 6
              i32.store16
              local.get 0
              i32.const 2
              i32.add
              local.set 0
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 8
      i32.const -8
      i32.and
      local.tee 5
      i32.const 1
      i32.shl
      local.set 9
      local.get 17
      local.get 16
      i32.div_s
      local.tee 6
      i16x8.splat
      local.set 21
      i32.const 0
      local.set 4
      local.get 8
      i32.const 8
      i32.lt_u
      local.set 7
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            if  ;; label = @5
              local.get 2
              local.set 0
              i32.const 0
              local.set 1
              br 1 (;@4;)
            end
            local.get 2
            local.get 9
            i32.add
            local.set 0
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 2
              local.get 1
              i32.const 1
              i32.shl
              i32.add
              local.get 21
              v128.store align=2
              local.get 1
              i32.const 8
              i32.add
              local.tee 1
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            local.tee 1
            local.get 8
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 0
            local.get 6
            i32.store16
            local.get 0
            i32.const 2
            i32.add
            local.set 0
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 13
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8031
  ;; Public source: h2v2_downsample | match: likely
  ;; Initial table slot: 4990
  (func $fn_8031 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 9
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 12
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 9
      i32.const 1
      i32.shl
      local.get 0
      i32.load offset=28
      local.tee 13
      i32.sub
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 7
      i32.and
      local.set 11
      local.get 5
      i32.const 2147483640
      i32.and
      local.tee 10
      i32.const 1
      i32.shl
      local.set 14
      local.get 5
      i32.const 8
      i32.lt_u
      local.set 15
      loop  ;; label = @2
        local.get 2
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 13
        i32.const 1
        i32.shl
        i32.add
        local.tee 7
        i32.const 2
        i32.sub
        i32.load16_u
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 15
            if  ;; label = @5
              local.get 7
              local.set 4
              local.get 5
              local.set 0
              br 1 (;@4;)
            end
            local.get 7
            local.get 14
            i32.add
            local.set 4
            local.get 6
            i16x8.splat
            local.set 16
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 7
              local.get 0
              i32.const 1
              i32.shl
              i32.add
              local.get 16
              v128.store align=2
              local.get 0
              i32.const 8
              i32.add
              local.tee 0
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 11
            local.set 0
            local.get 5
            local.get 10
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 6
          i32.store16
          local.get 0
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=2
          local.get 0
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=4
          local.get 0
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=6
          local.get 0
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=8
          local.get 0
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=10
          local.get 0
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=12
        end
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 12
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 11
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.const -2
      i32.and
      local.set 6
      local.get 9
      i32.const 1
      i32.and
      local.set 10
      i32.const 0
      local.set 4
      i32.const 0
      local.set 7
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 1
        i32.load offset=4
        local.set 0
        local.get 1
        i32.load
        local.set 1
        local.get 3
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 5
        i32.const 0
        local.set 8
        local.get 9
        i32.const 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 0
            i32.load16_u offset=2
            local.get 0
            i32.load16_u
            local.get 1
            i32.load16_u
            local.get 1
            i32.load16_u offset=2
            i32.add
            i32.add
            i32.add
            i32.const 1
            i32.add
            i32.const 2
            i32.shr_u
            i32.store16
            local.get 5
            local.get 0
            i32.load16_u offset=6
            local.get 0
            i32.load16_u offset=4
            local.get 1
            i32.load16_u offset=4
            local.get 1
            i32.load16_u offset=6
            i32.add
            i32.add
            i32.add
            i32.const 2
            i32.add
            i32.const 2
            i32.shr_u
            i32.store16 offset=2
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            local.get 1
            i32.const 8
            i32.add
            local.set 1
            local.get 5
            i32.const 4
            i32.add
            local.set 5
            local.get 8
            i32.const 2
            i32.add
            local.tee 8
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        if  ;; label = @3
          local.get 5
          local.get 0
          i32.load16_u offset=2
          local.get 0
          i32.load16_u
          local.get 1
          i32.load16_u
          local.get 1
          i32.load16_u offset=2
          i32.add
          i32.add
          i32.add
          i32.const 1
          i32.add
          i32.const 2
          i32.shr_u
          i32.store16
        end
        local.get 4
        i32.const 2
        i32.add
        local.set 4
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 11
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8032
  ;; Initial table slot: 4989
  (func $fn_8032 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 11
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 4
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      local.get 11
      i32.const 1
      i32.shl
      local.get 0
      i32.load offset=28
      local.tee 13
      i32.sub
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.sub
      local.set 15
      local.get 5
      i32.const 7
      i32.and
      local.set 10
      local.get 4
      i32.const 1
      i32.add
      local.set 14
      local.get 5
      i32.const 2147483640
      i32.and
      local.tee 12
      i32.const 1
      i32.shl
      local.set 16
      i32.const 0
      local.set 4
      local.get 5
      i32.const 8
      i32.lt_u
      local.set 17
      loop  ;; label = @2
        local.get 15
        local.get 4
        local.tee 8
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 13
        i32.const 1
        i32.shl
        i32.add
        local.tee 6
        i32.const 2
        i32.sub
        i32.load16_u
        local.set 9
        block  ;; label = @3
          block  ;; label = @4
            local.get 17
            if  ;; label = @5
              local.get 6
              local.set 7
              local.get 5
              local.set 4
              br 1 (;@4;)
            end
            local.get 6
            local.get 16
            i32.add
            local.set 7
            local.get 9
            i16x8.splat
            local.set 18
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 6
              local.get 4
              i32.const 1
              i32.shl
              i32.add
              local.get 18
              v128.store align=2
              local.get 4
              i32.const 8
              i32.add
              local.tee 4
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            local.set 4
            local.get 5
            local.get 12
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 7
          local.get 9
          i32.store16
          local.get 4
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=2
          local.get 4
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=4
          local.get 4
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=6
          local.get 4
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=8
          local.get 4
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=10
          local.get 4
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=12
        end
        local.get 8
        i32.const 1
        i32.add
        local.set 4
        local.get 8
        local.get 14
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=12
    local.tee 15
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=192
      local.tee 0
      i32.const 4
      i32.shl
      local.set 9
      local.get 0
      i32.const -80
      i32.mul
      i32.const 16384
      i32.add
      local.set 12
      local.get 11
      i32.const 2
      i32.sub
      local.set 1
      local.get 2
      i32.load
      local.set 4
      i32.const 0
      local.set 11
      i32.const 0
      local.set 13
      loop  ;; label = @2
        local.get 3
        local.get 13
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 5
        local.get 2
        local.get 11
        i32.const 2
        i32.shl
        i32.add
        local.tee 6
        i32.load offset=4
        local.tee 7
        i32.load16_u
        local.get 4
        i32.load16_u
        i32.add
        local.tee 10
        local.get 4
        i32.load16_u offset=2
        i32.add
        local.get 7
        i32.load16_u offset=2
        i32.add
        local.get 12
        i32.mul
        local.get 2
        local.get 11
        i32.const 2
        i32.add
        local.tee 11
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 0
        i32.load16_u
        local.tee 14
        local.get 6
        i32.const 4
        i32.sub
        i32.load
        local.tee 8
        i32.load16_u
        local.tee 6
        i32.add
        local.get 8
        i32.load16_u offset=4
        i32.add
        local.get 0
        i32.load16_u offset=4
        i32.add
        local.get 7
        i32.load16_u offset=4
        local.get 4
        i32.load16_u offset=4
        local.get 0
        i32.load16_u offset=2
        local.get 8
        i32.load16_u offset=2
        local.get 6
        local.get 10
        i32.add
        i32.add
        local.get 14
        i32.add
        i32.add
        i32.add
        i32.add
        i32.const 1
        i32.shl
        i32.add
        local.get 9
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store16
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 5
        i32.const 2
        i32.add
        local.set 10
        local.get 7
        i32.const 4
        i32.add
        local.set 5
        local.get 0
        i32.const 4
        i32.add
        local.set 6
        local.get 8
        i32.const 4
        i32.add
        local.set 8
        local.get 1
        local.tee 7
        if  ;; label = @3
          loop  ;; label = @4
            local.get 10
            local.get 5
            i32.load16_u offset=2
            local.get 5
            i32.load16_u
            local.get 4
            i32.load16_u offset=2
            local.get 4
            i32.load16_u
            i32.add
            i32.add
            i32.add
            local.get 12
            i32.mul
            local.get 6
            i32.load16_u offset=4
            local.get 6
            i32.const 2
            i32.sub
            i32.load16_u
            local.get 8
            i32.load16_u offset=4
            local.get 8
            i32.const 2
            i32.sub
            i32.load16_u
            i32.add
            local.get 5
            i32.load16_u offset=4
            local.get 5
            i32.const 2
            i32.sub
            i32.load16_u
            local.get 4
            i32.load16_u offset=4
            local.get 4
            i32.const 2
            i32.sub
            i32.load16_u
            local.get 6
            i32.load16_u offset=2
            local.get 6
            i32.load16_u
            local.get 8
            i32.load16_u offset=2
            local.get 8
            i32.load16_u
            i32.add
            i32.add
            i32.add
            i32.add
            i32.add
            i32.add
            i32.add
            i32.const 1
            i32.shl
            i32.add
            i32.add
            i32.add
            local.get 9
            i32.mul
            i32.add
            i32.const 32768
            i32.add
            i32.const 16
            i32.shr_u
            i32.store16
            local.get 10
            i32.const 2
            i32.add
            local.set 10
            local.get 6
            i32.const 4
            i32.add
            local.set 6
            local.get 8
            i32.const 4
            i32.add
            local.set 8
            local.get 5
            i32.const 4
            i32.add
            local.set 5
            local.get 4
            i32.const 4
            i32.add
            local.set 4
            local.get 7
            i32.const 1
            i32.sub
            local.tee 7
            br_if 0 (;@4;)
          end
        end
        local.get 10
        local.get 5
        i32.load16_u
        local.get 5
        i32.load16_u offset=2
        local.get 4
        i32.load16_u offset=2
        i32.add
        local.tee 7
        local.get 4
        i32.load16_u
        i32.add
        i32.add
        local.get 12
        i32.mul
        local.get 6
        i32.const 2
        i32.sub
        i32.load16_u
        local.get 8
        i32.const 2
        i32.sub
        i32.load16_u
        local.get 6
        i32.load16_u offset=2
        local.tee 10
        local.get 8
        i32.load16_u offset=2
        local.tee 14
        i32.add
        i32.add
        i32.add
        local.get 5
        i32.const 2
        i32.sub
        i32.load16_u
        local.get 4
        i32.const 2
        i32.sub
        i32.load16_u
        local.get 6
        i32.load16_u
        local.get 7
        local.get 8
        i32.load16_u
        i32.add
        local.get 14
        i32.add
        i32.add
        local.get 10
        i32.add
        i32.add
        i32.add
        i32.const 1
        i32.shl
        i32.add
        local.get 9
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store16
        local.get 0
        local.set 4
        local.get 13
        i32.const 1
        i32.add
        local.tee 13
        local.get 15
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8033
  ;; Public source: h2v1_downsample | match: likely
  ;; Initial table slot: 4988
  (func $fn_8033 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 8
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 13
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.const 1
      i32.shl
      local.get 0
      i32.load offset=28
      local.tee 14
      i32.sub
      local.tee 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 6
      i32.const 7
      i32.and
      local.set 10
      local.get 6
      i32.const 2147483640
      i32.and
      local.tee 12
      i32.const 1
      i32.shl
      local.set 15
      local.get 6
      i32.const 8
      i32.lt_u
      local.set 7
      loop  ;; label = @2
        local.get 2
        local.get 11
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 14
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        i32.const 2
        i32.sub
        i32.load16_u
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            if  ;; label = @5
              local.get 9
              local.set 4
              local.get 6
              local.set 0
              br 1 (;@4;)
            end
            local.get 9
            local.get 15
            i32.add
            local.set 4
            local.get 5
            i16x8.splat
            local.set 16
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 9
              local.get 0
              i32.const 1
              i32.shl
              i32.add
              local.get 16
              v128.store align=2
              local.get 0
              i32.const 8
              i32.add
              local.tee 0
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            local.set 0
            local.get 6
            local.get 12
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 5
          i32.store16
          local.get 0
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=2
          local.get 0
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=4
          local.get 0
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=6
          local.get 0
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=8
          local.get 0
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=10
          local.get 0
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=12
        end
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 13
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const -2
      i32.and
      local.set 9
      local.get 8
      i32.const 1
      i32.and
      local.set 10
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.const 2
        i32.shl
        local.tee 1
        i32.add
        i32.load
        local.set 0
        local.get 1
        local.get 3
        i32.add
        i32.load
        local.set 7
        i32.const 0
        local.set 1
        local.get 8
        i32.const 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 7
            local.get 0
            i32.load16_u
            local.get 0
            i32.load16_u offset=2
            i32.add
            i32.const 1
            i32.shr_u
            i32.store16
            local.get 7
            local.get 0
            i32.load16_u offset=4
            local.get 0
            i32.load16_u offset=6
            i32.add
            i32.const 1
            i32.add
            i32.const 1
            i32.shr_u
            i32.store16 offset=2
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            local.get 7
            i32.const 4
            i32.add
            local.set 7
            local.get 1
            i32.const 2
            i32.add
            local.tee 1
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        if  ;; label = @3
          local.get 7
          local.get 0
          i32.load16_u
          local.get 0
          i32.load16_u offset=2
          i32.add
          i32.const 1
          i32.shr_u
          i32.store16
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8034
  ;; Initial table slot: 4986
  (func $fn_8034 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 9
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 4
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      local.get 9
      local.get 0
      i32.load offset=28
      local.tee 12
      i32.sub
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.sub
      local.set 13
      local.get 5
      i32.const 7
      i32.and
      local.set 11
      local.get 4
      i32.const 1
      i32.add
      local.set 14
      local.get 5
      i32.const 2147483640
      i32.and
      local.tee 17
      i32.const 1
      i32.shl
      local.set 15
      i32.const 0
      local.set 4
      local.get 5
      i32.const 8
      i32.lt_u
      local.set 16
      loop  ;; label = @2
        local.get 13
        local.get 4
        local.tee 10
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 12
        i32.const 1
        i32.shl
        i32.add
        local.tee 8
        i32.const 2
        i32.sub
        i32.load16_u
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            local.get 16
            if  ;; label = @5
              local.get 8
              local.set 6
              local.get 5
              local.set 4
              br 1 (;@4;)
            end
            local.get 8
            local.get 15
            i32.add
            local.set 6
            local.get 7
            i16x8.splat
            local.set 25
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 8
              local.get 4
              i32.const 1
              i32.shl
              i32.add
              local.get 25
              v128.store align=2
              local.get 4
              i32.const 8
              i32.add
              local.tee 4
              local.get 17
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 11
            local.set 4
            local.get 5
            local.get 17
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 6
          local.get 7
          i32.store16
          local.get 4
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=2
          local.get 4
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=4
          local.get 4
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=6
          local.get 4
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=8
          local.get 4
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=10
          local.get 4
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=12
        end
        local.get 10
        i32.const 1
        i32.add
        local.set 4
        local.get 10
        local.get 14
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 19
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=192
      local.tee 0
      i32.const 6
      i32.shl
      local.set 12
      i32.const 65536
      local.get 0
      i32.const 9
      i32.shl
      i32.sub
      local.set 13
      local.get 2
      i32.const 4
      i32.sub
      local.set 20
      local.get 2
      i32.load
      local.set 4
      local.get 9
      i32.const 2
      i32.sub
      local.tee 8
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 3
          local.get 5
          i32.const 2
          i32.shl
          local.tee 1
          i32.add
          i32.load
          local.tee 6
          local.get 13
          local.get 4
          i32.load16_u
          local.tee 0
          i32.mul
          local.get 0
          local.get 2
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 0
          i32.load16_u
          local.get 1
          local.get 20
          i32.add
          i32.load
          local.tee 1
          i32.load16_u
          i32.add
          local.tee 8
          i32.add
          local.tee 10
          local.get 8
          i32.add
          local.get 4
          i32.load16_u offset=2
          local.get 0
          i32.load16_u offset=2
          local.get 1
          i32.load16_u offset=2
          i32.add
          i32.add
          local.tee 1
          i32.add
          local.get 12
          i32.mul
          i32.add
          i32.const 32768
          i32.add
          i32.const 16
          i32.shr_u
          i32.store16
          local.get 6
          local.get 13
          local.get 4
          i32.load16_u offset=2
          local.tee 4
          i32.mul
          local.get 1
          i32.const 1
          i32.shl
          local.get 10
          i32.add
          local.get 4
          i32.sub
          local.get 12
          i32.mul
          i32.add
          i32.const 32768
          i32.add
          i32.const 16
          i32.shr_u
          i32.store16 offset=2
          local.get 0
          local.set 4
          local.get 5
          local.get 19
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 8
      i32.const 7
      i32.and
      local.set 17
      local.get 9
      i32.const 1
      i32.shl
      local.set 15
      local.get 8
      i32.const -8
      i32.and
      local.tee 21
      i32.const 1
      i32.shl
      local.set 16
      local.get 12
      i32x4.splat
      local.set 28
      local.get 13
      i32x4.splat
      local.set 29
      local.get 8
      i32.const 8
      i32.lt_u
      local.set 22
      loop  ;; label = @2
        local.get 3
        local.get 18
        i32.const 2
        i32.shl
        local.tee 0
        i32.add
        i32.load
        local.tee 5
        local.get 13
        local.get 4
        i32.load16_u
        local.tee 1
        i32.mul
        local.get 1
        local.get 2
        local.get 18
        i32.const 1
        i32.add
        local.tee 18
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 10
        i32.load16_u
        local.get 0
        local.get 20
        i32.add
        i32.load
        local.tee 1
        i32.load16_u
        i32.add
        local.tee 0
        i32.add
        local.tee 6
        local.get 0
        i32.add
        local.get 4
        i32.load16_u offset=2
        local.get 10
        i32.load16_u offset=2
        local.get 1
        i32.load16_u offset=2
        i32.add
        i32.add
        local.tee 11
        i32.add
        local.get 12
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store16
        local.get 4
        i32.const 2
        i32.add
        local.set 7
        local.get 5
        i32.const 2
        i32.add
        local.set 0
        local.get 1
        i32.const 2
        i32.add
        local.set 9
        local.get 10
        i32.const 2
        i32.add
        local.set 14
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 22
              br_if 0 (;@5;)
              local.get 0
              local.get 4
              local.get 15
              i32.add
              i32.lt_u
              local.get 7
              local.get 5
              local.get 15
              i32.add
              i32.const 2
              i32.sub
              local.tee 4
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              local.get 15
              i32.add
              i32.lt_u
              local.get 1
              i32.const 4
              i32.add
              local.get 4
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 0
              local.get 10
              local.get 15
              i32.add
              i32.lt_u
              local.get 10
              i32.const 4
              i32.add
              local.get 4
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 14
              i32.const 2
              i32.add
              local.set 23
              local.get 9
              i32.const 2
              i32.add
              local.set 24
              local.get 7
              local.get 16
              i32.add
              local.set 4
              local.get 9
              local.get 16
              i32.add
              local.set 9
              local.get 14
              local.get 16
              i32.add
              local.set 14
              local.get 0
              local.get 16
              i32.add
              local.set 5
              local.get 11
              i32x4.splat
              local.set 25
              local.get 6
              i32x4.splat
              local.set 26
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 0
                local.get 6
                i32.const 1
                i32.shl
                local.tee 1
                i32.add
                local.get 29
                local.get 1
                local.get 7
                i32.add
                local.tee 11
                v128.load align=2
                local.tee 27
                i32x4.extend_low_i16x8_u
                local.tee 30
                i32x4.mul
                local.get 26
                local.get 25
                i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
                local.get 1
                local.get 23
                i32.add
                v128.load align=2
                local.tee 31
                i32x4.extend_low_i16x8_u
                local.get 1
                local.get 24
                i32.add
                v128.load align=2
                local.tee 32
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.get 11
                v128.load offset=2 align=2
                local.tee 33
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.tee 26
                i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                local.get 25
                local.get 26
                i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
                i32x4.add
                local.get 30
                i32x4.sub
                local.get 26
                i32x4.add
                local.get 28
                i32x4.mul
                i32x4.add
                v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
                i32x4.add
                i32.const 16
                i32x4.shr_u
                local.get 29
                local.get 27
                i32x4.extend_high_i16x8_u
                local.tee 27
                i32x4.mul
                local.get 26
                local.get 31
                i32x4.extend_high_i16x8_u
                local.get 32
                i32x4.extend_high_i16x8_u
                i32x4.add
                local.get 33
                i32x4.extend_high_i16x8_u
                i32x4.add
                local.tee 25
                i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
                local.get 26
                local.get 25
                i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
                local.tee 26
                i32x4.add
                local.get 27
                i32x4.sub
                local.get 25
                i32x4.add
                local.get 28
                i32x4.mul
                i32x4.add
                v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
                i32x4.add
                i32.const 16
                i32x4.shr_u
                i16x8.narrow_i32x4_u
                v128.store align=2
                local.get 6
                i32.const 8
                i32.add
                local.tee 6
                local.get 21
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 25
              i32x4.extract_lane 3
              local.set 11
              local.get 25
              i32x4.extract_lane 2
              local.set 0
              local.get 8
              local.get 21
              i32.eq
              br_if 2 (;@3;)
              local.get 0
              local.set 6
              local.get 17
              br 1 (;@4;)
            end
            local.get 0
            local.set 5
            local.get 7
            local.set 4
            local.get 8
          end
          local.set 1
          loop  ;; label = @4
            local.get 5
            local.get 13
            local.get 4
            i32.load16_u
            local.tee 7
            i32.mul
            local.get 6
            local.get 11
            local.tee 0
            i32.add
            local.get 7
            i32.sub
            local.get 4
            i32.load16_u offset=2
            local.get 14
            i32.load16_u offset=2
            local.get 9
            i32.load16_u offset=2
            i32.add
            i32.add
            local.tee 11
            i32.add
            local.get 12
            i32.mul
            i32.add
            i32.const 32768
            i32.add
            i32.const 16
            i32.shr_u
            i32.store16
            local.get 5
            i32.const 2
            i32.add
            local.set 5
            local.get 14
            i32.const 2
            i32.add
            local.set 14
            local.get 9
            i32.const 2
            i32.add
            local.set 9
            local.get 4
            i32.const 2
            i32.add
            local.set 4
            local.get 0
            local.set 6
            local.get 1
            i32.const 1
            i32.sub
            local.tee 1
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 13
        local.get 4
        i32.load16_u
        local.tee 1
        i32.mul
        local.get 11
        i32.const 1
        i32.shl
        local.get 0
        i32.add
        local.get 1
        i32.sub
        local.get 12
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store16
        local.get 10
        local.set 4
        local.get 18
        local.get 19
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8035
  ;; Initial table slot: 4979
  (func $fn_8035 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 1
    i32.const 27
    i32.store offset=20
    local.get 0
    local.get 1
    i32.load
    call_indirect (type 0))
  ;; Function 8036
  ;; Public source: pre_process_data | match: likely
  ;; Initial table slot: 4975
  (func $fn_8036 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 7
      local.get 3
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=332
      i32.load offset=20
      local.set 13
      local.get 0
      i32.load offset=340
      local.tee 9
      i32.const 16
      i32.add
      local.set 12
      loop  ;; label = @2
        local.get 5
        i32.load
        local.get 6
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.get 12
        local.get 9
        i32.load offset=60
        local.tee 8
        local.get 0
        i32.load offset=236
        local.get 8
        i32.sub
        local.tee 8
        local.get 3
        local.get 7
        i32.sub
        local.tee 7
        local.get 7
        local.get 8
        i32.gt_u
        select
        local.tee 7
        local.get 0
        i32.load offset=352
        i32.load offset=8
        call_indirect (type 9)
        local.get 2
        local.get 2
        i32.load
        local.get 7
        i32.add
        i32.store
        local.get 9
        local.get 9
        i32.load offset=60
        local.get 7
        i32.add
        local.tee 8
        i32.store offset=60
        local.get 9
        local.get 9
        i32.load offset=56
        local.tee 11
        local.get 7
        i32.sub
        i32.store offset=56
        local.get 0
        i32.load offset=236
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              local.get 11
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              local.get 10
              i32.ge_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 8
              local.get 9
              local.get 0
              i32.load offset=60
              local.tee 11
              i32.const 0
              i32.gt_s
              if (result i32)  ;; label = @6
                loop  ;; label = @7
                  local.get 9
                  i32.load offset=60
                  local.tee 7
                  local.get 0
                  i32.load offset=236
                  local.tee 14
                  i32.lt_s
                  if  ;; label = @8
                    local.get 12
                    local.get 8
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 10
                    local.get 0
                    i32.load offset=28
                    local.set 11
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 15
                    loop  ;; label = @9
                      local.get 10
                      local.get 15
                      local.get 10
                      local.get 7
                      i32.const 1
                      local.get 11
                      call $fn_850
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 7
                      local.get 14
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 0
                    i32.load offset=60
                    local.set 11
                  end
                  local.get 8
                  i32.const 1
                  i32.add
                  local.tee 8
                  local.get 11
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.load offset=236
              else
                local.get 10
              end
              i32.store offset=60
              br 1 (;@4;)
            end
            local.get 8
            local.get 10
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 12
          i32.const 0
          local.get 4
          local.get 5
          i32.load
          local.get 0
          i32.load offset=356
          i32.load offset=8
          call_indirect (type 9)
          local.get 9
          i32.const 0
          i32.store offset=60
          local.get 5
          local.get 5
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        block  ;; label = @3
          local.get 9
          i32.load offset=56
          br_if 0 (;@3;)
          local.get 5
          i32.load
          local.get 6
          i32.ge_u
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=60
          local.tee 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            i32.const 0
            local.set 1
            i32.const 0
            i32.const 3
            local.get 13
            select
            local.set 3
            local.get 0
            i32.load offset=68
            local.set 8
            loop  ;; label = @5
              local.get 8
              i32.load offset=12
              local.tee 9
              local.get 5
              i32.load
              i32.mul
              local.tee 7
              local.get 6
              local.get 9
              i32.mul
              local.tee 9
              i32.lt_s
              if  ;; label = @6
                local.get 8
                i32.load offset=28
                local.get 3
                i32.shl
                local.set 10
                local.get 4
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 2
                local.get 7
                i32.const 1
                i32.sub
                local.set 12
                loop  ;; label = @7
                  local.get 2
                  local.get 12
                  local.get 2
                  local.get 7
                  i32.const 1
                  local.get 10
                  call $fn_850
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.load offset=60
                local.set 2
              end
              local.get 8
              i32.const 84
              i32.add
              local.set 8
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 2
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 6
          i32.store
          return
        end
        local.get 2
        i32.load
        local.tee 7
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8037
  ;; Public source: pre_process_context | match: likely
  ;; Initial table slot: 4974
  (func $fn_8037 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 5
      i32.load
      local.get 6
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=236
      i32.const 3
      i32.mul
      local.set 15
      local.get 0
      i32.load offset=340
      local.tee 8
      i32.const 16
      i32.add
      local.set 12
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load
              local.tee 7
              local.get 3
              i32.lt_u
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                local.get 12
                local.get 8
                i32.load offset=60
                local.tee 9
                local.get 8
                i32.load offset=68
                local.get 9
                i32.sub
                local.tee 9
                local.get 3
                local.get 7
                i32.sub
                local.tee 7
                local.get 7
                local.get 9
                i32.gt_u
                select
                local.tee 11
                local.get 0
                i32.load offset=352
                i32.load offset=8
                call_indirect (type 9)
                block  ;; label = @7
                  local.get 8
                  i32.load offset=56
                  local.get 0
                  i32.load offset=32
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=60
                  local.tee 7
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 10
                  local.get 0
                  i32.load offset=236
                  local.tee 9
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 9
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 12
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 13
                      i32.const 1
                      local.set 7
                      loop  ;; label = @10
                        local.get 13
                        i32.load
                        local.tee 9
                        i32.const 0
                        local.get 9
                        i32.const 0
                        local.get 7
                        i32.sub
                        i32.const 1
                        local.get 0
                        i32.load offset=28
                        call $fn_850
                        local.get 7
                        local.get 0
                        i32.load offset=236
                        local.tee 9
                        i32.lt_s
                        local.get 7
                        i32.const 1
                        i32.add
                        local.set 7
                        br_if 0 (;@10;)
                      end
                      local.get 0
                      i32.load offset=60
                      local.set 7
                    end
                    local.get 10
                    i32.const 1
                    i32.add
                    local.tee 10
                    local.get 7
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                local.get 2
                i32.load
                local.get 11
                i32.add
                i32.store
                local.get 8
                local.get 8
                i32.load offset=60
                local.get 11
                i32.add
                local.tee 10
                i32.store offset=60
                local.get 8
                local.get 8
                i32.load offset=56
                local.get 11
                i32.sub
                i32.store offset=56
                local.get 8
                i32.load offset=68
                local.set 9
                br 1 (;@5;)
              end
              local.get 8
              i32.load offset=56
              br_if 4 (;@1;)
              local.get 8
              i32.load offset=60
              local.tee 10
              local.get 8
              i32.load offset=68
              local.tee 9
              i32.ge_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 11
              local.get 8
              local.get 0
              i32.load offset=60
              local.tee 10
              i32.const 0
              i32.gt_s
              if (result i32)  ;; label = @6
                loop  ;; label = @7
                  local.get 8
                  i32.load offset=60
                  local.tee 7
                  local.get 8
                  i32.load offset=68
                  local.tee 13
                  i32.lt_s
                  if  ;; label = @8
                    local.get 12
                    local.get 11
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 9
                    local.get 0
                    i32.load offset=28
                    local.set 10
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 14
                    loop  ;; label = @9
                      local.get 9
                      local.get 14
                      local.get 9
                      local.get 7
                      i32.const 1
                      local.get 10
                      call $fn_850
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 7
                      local.get 13
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 0
                    i32.load offset=60
                    local.set 10
                  end
                  local.get 11
                  i32.const 1
                  i32.add
                  local.tee 11
                  local.get 10
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                local.get 8
                i32.load offset=68
              else
                local.get 9
              end
              i32.store offset=60
              local.get 5
              i32.load
              local.set 7
              br 1 (;@4;)
            end
            local.get 5
            i32.load
            local.tee 7
            local.get 9
            local.get 10
            i32.ne
            br_if 1 (;@3;)
            drop
          end
          local.get 0
          local.get 12
          local.get 8
          i32.load offset=64
          local.get 4
          local.get 7
          local.get 0
          i32.load offset=356
          i32.load offset=8
          call_indirect (type 9)
          local.get 5
          local.get 5
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 8
          local.get 0
          i32.load offset=236
          local.tee 9
          local.get 8
          i32.load offset=64
          i32.add
          local.tee 7
          i32.const 0
          local.get 7
          local.get 15
          i32.lt_s
          select
          i32.store offset=64
          local.get 8
          local.get 15
          local.get 8
          i32.load offset=60
          local.tee 7
          i32.le_s
          if (result i32)  ;; label = @4
            local.get 8
            i32.const 0
            i32.store offset=60
            i32.const 0
          else
            local.get 7
          end
          local.get 9
          i32.add
          i32.store offset=68
          local.get 5
          i32.load
        end
        local.get 6
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8038
  ;; Public source: int_downsample | match: likely
  ;; Initial table slot: 4972
  (func $fn_8038 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=236
    local.tee 11
    local.get 1
    i32.load offset=12
    local.tee 13
    i32.div_s
    local.tee 15
    local.get 0
    i32.load offset=232
    local.get 1
    i32.load offset=8
    i32.div_s
    local.tee 7
    i32.mul
    local.tee 16
    i32.const 2
    i32.div_s
    local.set 17
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 8
    block  ;; label = @1
      local.get 11
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      local.get 8
      i32.mul
      local.get 0
      i32.load offset=28
      local.tee 14
      i32.sub
      local.tee 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 7
      i32.and
      local.set 6
      local.get 1
      i32.const 2147483640
      i32.and
      local.tee 12
      i32.const 1
      i32.shl
      local.set 18
      local.get 1
      i32.const 8
      i32.lt_u
      local.set 19
      loop  ;; label = @2
        local.get 2
        local.get 10
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 14
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        i32.const 2
        i32.sub
        i32.load16_u
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 19
            if  ;; label = @5
              local.get 9
              local.set 5
              local.get 1
              local.set 0
              br 1 (;@4;)
            end
            local.get 9
            local.get 18
            i32.add
            local.set 5
            local.get 4
            i16x8.splat
            local.set 21
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 9
              local.get 0
              i32.const 1
              i32.shl
              i32.add
              local.get 21
              v128.store align=2
              local.get 0
              i32.const 8
              i32.add
              local.tee 0
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 6
            local.set 0
            local.get 1
            local.get 12
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 5
          local.get 4
          i32.store16
          local.get 0
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=2
          local.get 0
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=4
          local.get 0
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=6
          local.get 0
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=8
          local.get 0
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=10
          local.get 0
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 4
          i32.store16 offset=12
        end
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 11
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 13
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 15
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 7
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 7
          i32.const 2147483644
          i32.and
          local.tee 9
          i32.const 1
          i32.shl
          local.set 18
          i32.const 0
          local.set 10
          local.get 7
          i32.const 4
          i32.lt_u
          local.set 19
          i32.const 0
          local.set 11
          loop  ;; label = @4
            local.get 2
            local.get 10
            i32.const 2
            i32.shl
            i32.add
            local.set 20
            local.get 3
            local.get 11
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 12
            i32.const 0
            local.set 5
            i32.const 0
            local.set 14
            loop  ;; label = @5
              i32.const 0
              local.set 1
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 20
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 5
                i32.const 1
                i32.shl
                i32.add
                local.set 6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 19
                    if  ;; label = @9
                      local.get 6
                      local.set 0
                      i32.const 0
                      local.set 6
                      br 1 (;@8;)
                    end
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    local.get 1
                    i32x4.replace_lane 0
                    local.set 21
                    local.get 6
                    local.get 18
                    i32.add
                    local.set 0
                    i32.const 0
                    local.set 1
                    loop  ;; label = @9
                      local.get 21
                      local.get 6
                      local.get 1
                      i32.const 1
                      i32.shl
                      i32.add
                      v128.load16x4_s align=2
                      i32x4.add
                      local.set 21
                      local.get 1
                      i32.const 4
                      i32.add
                      local.tee 1
                      local.get 9
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 21
                    local.get 21
                    local.get 21
                    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                    i32x4.add
                    local.tee 21
                    local.get 21
                    local.get 21
                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                    i32x4.add
                    i32x4.extract_lane 0
                    local.set 1
                    local.get 9
                    local.set 6
                    local.get 7
                    local.get 9
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 1
                    local.get 0
                    i32.load16_s
                    i32.add
                    local.set 1
                    local.get 0
                    i32.const 2
                    i32.add
                    local.set 0
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 6
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 15
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 12
              local.get 1
              local.get 17
              i32.add
              local.get 16
              i32.div_s
              i32.store16
              local.get 5
              local.get 7
              i32.add
              local.set 5
              local.get 12
              i32.const 2
              i32.add
              local.set 12
              local.get 14
              i32.const 1
              i32.add
              local.tee 14
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            local.get 15
            i32.add
            local.set 10
            local.get 11
            i32.const 1
            i32.add
            local.tee 11
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 8
        i32.const -8
        i32.and
        local.tee 5
        i32.const 1
        i32.shl
        local.set 9
        local.get 17
        local.get 16
        i32.div_s
        local.tee 6
        i16x8.splat
        local.set 21
        i32.const 0
        local.set 4
        local.get 8
        i32.const 8
        i32.lt_u
        local.set 7
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              if  ;; label = @6
                local.get 2
                local.set 0
                i32.const 0
                local.set 1
                br 1 (;@5;)
              end
              local.get 2
              local.get 9
              i32.add
              local.set 0
              i32.const 0
              local.set 1
              loop  ;; label = @6
                local.get 2
                local.get 1
                i32.const 1
                i32.shl
                i32.add
                local.get 21
                v128.store align=2
                local.get 1
                i32.const 8
                i32.add
                local.tee 1
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 5
              local.tee 1
              local.get 8
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 0
              local.get 6
              i32.store16
              local.get 0
              i32.const 2
              i32.add
              local.set 0
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 8
      i32.const -8
      i32.and
      local.tee 5
      i32.const 1
      i32.shl
      local.set 9
      local.get 17
      local.get 16
      i32.div_s
      local.tee 6
      i16x8.splat
      local.set 21
      i32.const 0
      local.set 4
      local.get 8
      i32.const 8
      i32.lt_u
      local.set 7
      loop  ;; label = @2
        local.get 3
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            if  ;; label = @5
              local.get 2
              local.set 0
              i32.const 0
              local.set 1
              br 1 (;@4;)
            end
            local.get 2
            local.get 9
            i32.add
            local.set 0
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 2
              local.get 1
              i32.const 1
              i32.shl
              i32.add
              local.get 21
              v128.store align=2
              local.get 1
              i32.const 8
              i32.add
              local.tee 1
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            local.tee 1
            local.get 8
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 0
            local.get 6
            i32.store16
            local.get 0
            i32.const 2
            i32.add
            local.set 0
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 13
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8039
  ;; Public source: portable::matrix_translate(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 282
  (func $fn_8039 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load offset=4
    local.tee 1
    v128.load32_splat
    f32x4.add
    local.get 5
    local.get 1
    v128.load32_splat offset=4
    f32x4.add
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8040
  ;; Public source: h2v2_downsample | match: likely
  ;; Initial table slot: 4971
  (func $fn_8040 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 9
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 12
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 9
      i32.const 1
      i32.shl
      local.get 0
      i32.load offset=28
      local.tee 13
      i32.sub
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 7
      i32.and
      local.set 11
      local.get 5
      i32.const 2147483640
      i32.and
      local.tee 10
      i32.const 1
      i32.shl
      local.set 14
      local.get 5
      i32.const 8
      i32.lt_u
      local.set 15
      loop  ;; label = @2
        local.get 2
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 13
        i32.const 1
        i32.shl
        i32.add
        local.tee 7
        i32.const 2
        i32.sub
        i32.load16_u
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 15
            if  ;; label = @5
              local.get 7
              local.set 4
              local.get 5
              local.set 0
              br 1 (;@4;)
            end
            local.get 7
            local.get 14
            i32.add
            local.set 4
            local.get 6
            i16x8.splat
            local.set 16
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 7
              local.get 0
              i32.const 1
              i32.shl
              i32.add
              local.get 16
              v128.store align=2
              local.get 0
              i32.const 8
              i32.add
              local.tee 0
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 11
            local.set 0
            local.get 5
            local.get 10
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 6
          i32.store16
          local.get 0
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=2
          local.get 0
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=4
          local.get 0
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=6
          local.get 0
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=8
          local.get 0
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=10
          local.get 0
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 6
          i32.store16 offset=12
        end
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 12
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 11
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.const -2
      i32.and
      local.set 6
      local.get 9
      i32.const 1
      i32.and
      local.set 10
      i32.const 0
      local.set 4
      i32.const 0
      local.set 7
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        local.tee 1
        i32.load offset=4
        local.set 0
        local.get 1
        i32.load
        local.set 1
        local.get 3
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 5
        i32.const 0
        local.set 8
        local.get 9
        i32.const 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 0
            i32.load16_s offset=2
            local.get 0
            i32.load16_s
            local.get 1
            i32.load16_s
            local.get 1
            i32.load16_s offset=2
            i32.add
            i32.add
            i32.add
            i32.const 1
            i32.add
            i32.const 2
            i32.shr_u
            i32.store16
            local.get 5
            local.get 0
            i32.load16_s offset=6
            local.get 0
            i32.load16_s offset=4
            local.get 1
            i32.load16_s offset=4
            local.get 1
            i32.load16_s offset=6
            i32.add
            i32.add
            i32.add
            i32.const 2
            i32.add
            i32.const 2
            i32.shr_u
            i32.store16 offset=2
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            local.get 1
            i32.const 8
            i32.add
            local.set 1
            local.get 5
            i32.const 4
            i32.add
            local.set 5
            local.get 8
            i32.const 2
            i32.add
            local.tee 8
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        if  ;; label = @3
          local.get 5
          local.get 0
          i32.load16_s offset=2
          local.get 0
          i32.load16_s
          local.get 1
          i32.load16_s
          local.get 1
          i32.load16_s offset=2
          i32.add
          i32.add
          i32.add
          i32.const 1
          i32.add
          i32.const 2
          i32.shr_u
          i32.store16
        end
        local.get 4
        i32.const 2
        i32.add
        local.set 4
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 11
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8041
  ;; Initial table slot: 4970
  (func $fn_8041 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 11
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 4
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      local.get 11
      i32.const 1
      i32.shl
      local.get 0
      i32.load offset=28
      local.tee 13
      i32.sub
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.sub
      local.set 15
      local.get 5
      i32.const 7
      i32.and
      local.set 10
      local.get 4
      i32.const 1
      i32.add
      local.set 14
      local.get 5
      i32.const 2147483640
      i32.and
      local.tee 12
      i32.const 1
      i32.shl
      local.set 16
      i32.const 0
      local.set 4
      local.get 5
      i32.const 8
      i32.lt_u
      local.set 17
      loop  ;; label = @2
        local.get 15
        local.get 4
        local.tee 8
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 13
        i32.const 1
        i32.shl
        i32.add
        local.tee 6
        i32.const 2
        i32.sub
        i32.load16_u
        local.set 9
        block  ;; label = @3
          block  ;; label = @4
            local.get 17
            if  ;; label = @5
              local.get 6
              local.set 7
              local.get 5
              local.set 4
              br 1 (;@4;)
            end
            local.get 6
            local.get 16
            i32.add
            local.set 7
            local.get 9
            i16x8.splat
            local.set 18
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 6
              local.get 4
              i32.const 1
              i32.shl
              i32.add
              local.get 18
              v128.store align=2
              local.get 4
              i32.const 8
              i32.add
              local.tee 4
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            local.set 4
            local.get 5
            local.get 12
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 7
          local.get 9
          i32.store16
          local.get 4
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=2
          local.get 4
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=4
          local.get 4
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=6
          local.get 4
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=8
          local.get 4
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=10
          local.get 4
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 7
          local.get 9
          i32.store16 offset=12
        end
        local.get 8
        i32.const 1
        i32.add
        local.set 4
        local.get 8
        local.get 14
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=12
    local.tee 15
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=192
      local.tee 0
      i32.const 4
      i32.shl
      local.set 9
      local.get 0
      i32.const -80
      i32.mul
      i32.const 16384
      i32.add
      local.set 12
      local.get 11
      i32.const 2
      i32.sub
      local.set 1
      local.get 2
      i32.load
      local.set 4
      i32.const 0
      local.set 11
      i32.const 0
      local.set 13
      loop  ;; label = @2
        local.get 3
        local.get 13
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 5
        local.get 2
        local.get 11
        i32.const 2
        i32.shl
        i32.add
        local.tee 6
        i32.load offset=4
        local.tee 7
        i32.load16_s
        local.get 4
        i32.load16_s
        i32.add
        local.tee 10
        local.get 4
        i32.load16_s offset=2
        i32.add
        local.get 7
        i32.load16_s offset=2
        i32.add
        local.get 12
        i32.mul
        local.get 2
        local.get 11
        i32.const 2
        i32.add
        local.tee 11
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 0
        i32.load16_s
        local.tee 14
        local.get 6
        i32.const 4
        i32.sub
        i32.load
        local.tee 8
        i32.load16_s
        local.tee 6
        i32.add
        local.get 8
        i32.load16_s offset=4
        i32.add
        local.get 0
        i32.load16_s offset=4
        i32.add
        local.get 7
        i32.load16_s offset=4
        local.get 4
        i32.load16_s offset=4
        local.get 0
        i32.load16_s offset=2
        local.get 8
        i32.load16_s offset=2
        local.get 6
        local.get 10
        i32.add
        i32.add
        local.get 14
        i32.add
        i32.add
        i32.add
        i32.add
        i32.const 1
        i32.shl
        i32.add
        local.get 9
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store16
        local.get 4
        i32.const 4
        i32.add
        local.set 4
        local.get 5
        i32.const 2
        i32.add
        local.set 10
        local.get 7
        i32.const 4
        i32.add
        local.set 5
        local.get 0
        i32.const 4
        i32.add
        local.set 6
        local.get 8
        i32.const 4
        i32.add
        local.set 8
        local.get 1
        local.tee 7
        if  ;; label = @3
          loop  ;; label = @4
            local.get 10
            local.get 5
            i32.load16_s offset=2
            local.get 5
            i32.load16_s
            local.get 4
            i32.load16_s offset=2
            local.get 4
            i32.load16_s
            i32.add
            i32.add
            i32.add
            local.get 12
            i32.mul
            local.get 6
            i32.load16_s offset=4
            local.get 6
            i32.const 2
            i32.sub
            i32.load16_s
            local.get 8
            i32.load16_s offset=4
            local.get 8
            i32.const 2
            i32.sub
            i32.load16_s
            i32.add
            local.get 5
            i32.load16_s offset=4
            local.get 5
            i32.const 2
            i32.sub
            i32.load16_s
            local.get 4
            i32.load16_s offset=4
            local.get 4
            i32.const 2
            i32.sub
            i32.load16_s
            local.get 6
            i32.load16_s offset=2
            local.get 6
            i32.load16_s
            local.get 8
            i32.load16_s offset=2
            local.get 8
            i32.load16_s
            i32.add
            i32.add
            i32.add
            i32.add
            i32.add
            i32.add
            i32.add
            i32.const 1
            i32.shl
            i32.add
            i32.add
            i32.add
            local.get 9
            i32.mul
            i32.add
            i32.const 32768
            i32.add
            i32.const 16
            i32.shr_u
            i32.store16
            local.get 10
            i32.const 2
            i32.add
            local.set 10
            local.get 6
            i32.const 4
            i32.add
            local.set 6
            local.get 8
            i32.const 4
            i32.add
            local.set 8
            local.get 5
            i32.const 4
            i32.add
            local.set 5
            local.get 4
            i32.const 4
            i32.add
            local.set 4
            local.get 7
            i32.const 1
            i32.sub
            local.tee 7
            br_if 0 (;@4;)
          end
        end
        local.get 10
        local.get 5
        i32.load16_s
        local.get 5
        i32.load16_s offset=2
        local.get 4
        i32.load16_s offset=2
        i32.add
        local.tee 7
        local.get 4
        i32.load16_s
        i32.add
        i32.add
        local.get 12
        i32.mul
        local.get 6
        i32.const 2
        i32.sub
        i32.load16_s
        local.get 8
        i32.const 2
        i32.sub
        i32.load16_s
        local.get 6
        i32.load16_s offset=2
        local.tee 10
        local.get 8
        i32.load16_s offset=2
        local.tee 14
        i32.add
        i32.add
        i32.add
        local.get 5
        i32.const 2
        i32.sub
        i32.load16_s
        local.get 4
        i32.const 2
        i32.sub
        i32.load16_s
        local.get 6
        i32.load16_s
        local.get 7
        local.get 8
        i32.load16_s
        i32.add
        local.get 14
        i32.add
        i32.add
        local.get 10
        i32.add
        i32.add
        i32.add
        i32.const 1
        i32.shl
        i32.add
        local.get 9
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store16
        local.get 0
        local.set 4
        local.get 13
        i32.const 1
        i32.add
        local.tee 13
        local.get 15
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8042
  ;; Public source: h2v1_downsample | match: likely
  ;; Initial table slot: 4969
  (func $fn_8042 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 8
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 13
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.const 1
      i32.shl
      local.get 0
      i32.load offset=28
      local.tee 14
      i32.sub
      local.tee 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 6
      i32.const 7
      i32.and
      local.set 10
      local.get 6
      i32.const 2147483640
      i32.and
      local.tee 12
      i32.const 1
      i32.shl
      local.set 15
      local.get 6
      i32.const 8
      i32.lt_u
      local.set 7
      loop  ;; label = @2
        local.get 2
        local.get 11
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 14
        i32.const 1
        i32.shl
        i32.add
        local.tee 9
        i32.const 2
        i32.sub
        i32.load16_u
        local.set 5
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            if  ;; label = @5
              local.get 9
              local.set 4
              local.get 6
              local.set 0
              br 1 (;@4;)
            end
            local.get 9
            local.get 15
            i32.add
            local.set 4
            local.get 5
            i16x8.splat
            local.set 16
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 9
              local.get 0
              i32.const 1
              i32.shl
              i32.add
              local.get 16
              v128.store align=2
              local.get 0
              i32.const 8
              i32.add
              local.tee 0
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            local.set 0
            local.get 6
            local.get 12
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 4
          local.get 5
          i32.store16
          local.get 0
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=2
          local.get 0
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=4
          local.get 0
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=6
          local.get 0
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=8
          local.get 0
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=10
          local.get 0
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 5
          i32.store16 offset=12
        end
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 13
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const -2
      i32.and
      local.set 9
      local.get 8
      i32.const 1
      i32.and
      local.set 10
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.const 2
        i32.shl
        local.tee 1
        i32.add
        i32.load
        local.set 0
        local.get 1
        local.get 3
        i32.add
        i32.load
        local.set 7
        i32.const 0
        local.set 1
        local.get 8
        i32.const 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 7
            local.get 0
            i32.load16_s
            local.get 0
            i32.load16_s offset=2
            i32.add
            i32.const 1
            i32.shr_u
            i32.store16
            local.get 7
            local.get 0
            i32.load16_s offset=4
            local.get 0
            i32.load16_s offset=6
            i32.add
            i32.const 1
            i32.add
            i32.const 1
            i32.shr_u
            i32.store16 offset=2
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            local.get 7
            i32.const 4
            i32.add
            local.set 7
            local.get 1
            i32.const 2
            i32.add
            local.tee 1
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 10
        if  ;; label = @3
          local.get 7
          local.get 0
          i32.load16_s
          local.get 0
          i32.load16_s offset=2
          i32.add
          i32.const 1
          i32.shr_u
          i32.store16
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8043
  ;; Initial table slot: 4967
  (func $fn_8043 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 9
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 4
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      local.get 9
      local.get 0
      i32.load offset=28
      local.tee 12
      i32.sub
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.sub
      local.set 13
      local.get 5
      i32.const 7
      i32.and
      local.set 11
      local.get 4
      i32.const 1
      i32.add
      local.set 14
      local.get 5
      i32.const 2147483640
      i32.and
      local.tee 17
      i32.const 1
      i32.shl
      local.set 15
      i32.const 0
      local.set 4
      local.get 5
      i32.const 8
      i32.lt_u
      local.set 16
      loop  ;; label = @2
        local.get 13
        local.get 4
        local.tee 10
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 12
        i32.const 1
        i32.shl
        i32.add
        local.tee 8
        i32.const 2
        i32.sub
        i32.load16_u
        local.set 7
        block  ;; label = @3
          block  ;; label = @4
            local.get 16
            if  ;; label = @5
              local.get 8
              local.set 6
              local.get 5
              local.set 4
              br 1 (;@4;)
            end
            local.get 8
            local.get 15
            i32.add
            local.set 6
            local.get 7
            i16x8.splat
            local.set 25
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 8
              local.get 4
              i32.const 1
              i32.shl
              i32.add
              local.get 25
              v128.store align=2
              local.get 4
              i32.const 8
              i32.add
              local.tee 4
              local.get 17
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 11
            local.set 4
            local.get 5
            local.get 17
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 6
          local.get 7
          i32.store16
          local.get 4
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=2
          local.get 4
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=4
          local.get 4
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=6
          local.get 4
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=8
          local.get 4
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=10
          local.get 4
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 7
          i32.store16 offset=12
        end
        local.get 10
        i32.const 1
        i32.add
        local.set 4
        local.get 10
        local.get 14
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 19
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=192
      local.tee 0
      i32.const 6
      i32.shl
      local.set 12
      i32.const 65536
      local.get 0
      i32.const 9
      i32.shl
      i32.sub
      local.set 13
      local.get 2
      i32.const 4
      i32.sub
      local.set 20
      local.get 2
      i32.load
      local.set 4
      local.get 9
      i32.const 2
      i32.sub
      local.tee 8
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 3
          local.get 5
          i32.const 2
          i32.shl
          local.tee 1
          i32.add
          i32.load
          local.tee 6
          local.get 13
          local.get 4
          i32.load16_s
          local.tee 0
          i32.mul
          local.get 0
          local.get 2
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 0
          i32.load16_s
          local.get 1
          local.get 20
          i32.add
          i32.load
          local.tee 1
          i32.load16_s
          i32.add
          local.tee 8
          i32.add
          local.tee 10
          local.get 8
          i32.add
          local.get 4
          i32.load16_s offset=2
          local.get 0
          i32.load16_s offset=2
          local.get 1
          i32.load16_s offset=2
          i32.add
          i32.add
          local.tee 1
          i32.add
          local.get 12
          i32.mul
          i32.add
          i32.const 32768
          i32.add
          i32.const 16
          i32.shr_u
          i32.store16
          local.get 6
          local.get 13
          local.get 4
          i32.load16_s offset=2
          local.tee 4
          i32.mul
          local.get 1
          i32.const 1
          i32.shl
          local.get 10
          i32.add
          local.get 4
          i32.sub
          local.get 12
          i32.mul
          i32.add
          i32.const 32768
          i32.add
          i32.const 16
          i32.shr_u
          i32.store16 offset=2
          local.get 0
          local.set 4
          local.get 5
          local.get 19
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 8
      i32.const 7
      i32.and
      local.set 17
      local.get 9
      i32.const 1
      i32.shl
      local.set 15
      local.get 8
      i32.const -8
      i32.and
      local.tee 21
      i32.const 1
      i32.shl
      local.set 16
      local.get 12
      i32x4.splat
      local.set 28
      local.get 13
      i32x4.splat
      local.set 29
      local.get 8
      i32.const 8
      i32.lt_u
      local.set 22
      loop  ;; label = @2
        local.get 3
        local.get 18
        i32.const 2
        i32.shl
        local.tee 0
        i32.add
        i32.load
        local.tee 5
        local.get 13
        local.get 4
        i32.load16_s
        local.tee 1
        i32.mul
        local.get 1
        local.get 2
        local.get 18
        i32.const 1
        i32.add
        local.tee 18
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 10
        i32.load16_s
        local.get 0
        local.get 20
        i32.add
        i32.load
        local.tee 1
        i32.load16_s
        i32.add
        local.tee 0
        i32.add
        local.tee 6
        local.get 0
        i32.add
        local.get 4
        i32.load16_s offset=2
        local.get 10
        i32.load16_s offset=2
        local.get 1
        i32.load16_s offset=2
        i32.add
        i32.add
        local.tee 11
        i32.add
        local.get 12
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store16
        local.get 4
        i32.const 2
        i32.add
        local.set 7
        local.get 5
        i32.const 2
        i32.add
        local.set 0
        local.get 1
        i32.const 2
        i32.add
        local.set 9
        local.get 10
        i32.const 2
        i32.add
        local.set 14
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 22
              br_if 0 (;@5;)
              local.get 0
              local.get 4
              local.get 15
              i32.add
              i32.lt_u
              local.get 7
              local.get 5
              local.get 15
              i32.add
              i32.const 2
              i32.sub
              local.tee 4
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              local.get 15
              i32.add
              i32.lt_u
              local.get 1
              i32.const 4
              i32.add
              local.get 4
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 0
              local.get 10
              local.get 15
              i32.add
              i32.lt_u
              local.get 10
              i32.const 4
              i32.add
              local.get 4
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 14
              i32.const 2
              i32.add
              local.set 23
              local.get 9
              i32.const 2
              i32.add
              local.set 24
              local.get 7
              local.get 16
              i32.add
              local.set 4
              local.get 9
              local.get 16
              i32.add
              local.set 9
              local.get 14
              local.get 16
              i32.add
              local.set 14
              local.get 0
              local.get 16
              i32.add
              local.set 5
              local.get 11
              i32x4.splat
              local.set 25
              local.get 6
              i32x4.splat
              local.set 26
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 0
                local.get 6
                i32.const 1
                i32.shl
                local.tee 1
                i32.add
                local.get 29
                local.get 1
                local.get 7
                i32.add
                local.tee 11
                v128.load align=2
                local.tee 27
                i32x4.extend_low_i16x8_s
                local.tee 30
                i32x4.mul
                local.get 26
                local.get 25
                i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
                local.get 1
                local.get 23
                i32.add
                v128.load align=2
                local.tee 31
                i32x4.extend_low_i16x8_s
                local.get 1
                local.get 24
                i32.add
                v128.load align=2
                local.tee 32
                i32x4.extend_low_i16x8_s
                i32x4.add
                local.get 11
                v128.load offset=2 align=2
                local.tee 33
                i32x4.extend_low_i16x8_s
                i32x4.add
                local.tee 26
                i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                local.get 25
                local.get 26
                i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
                i32x4.add
                local.get 30
                i32x4.sub
                local.get 26
                i32x4.add
                local.get 28
                i32x4.mul
                i32x4.add
                v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
                i32x4.add
                i32.const 16
                i32x4.shr_u
                local.get 29
                local.get 27
                i32x4.extend_high_i16x8_s
                local.tee 27
                i32x4.mul
                local.get 26
                local.get 31
                i32x4.extend_high_i16x8_s
                local.get 32
                i32x4.extend_high_i16x8_s
                i32x4.add
                local.get 33
                i32x4.extend_high_i16x8_s
                i32x4.add
                local.tee 25
                i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
                local.get 26
                local.get 25
                i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
                local.tee 26
                i32x4.add
                local.get 27
                i32x4.sub
                local.get 25
                i32x4.add
                local.get 28
                i32x4.mul
                i32x4.add
                v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
                i32x4.add
                i32.const 16
                i32x4.shr_u
                i16x8.narrow_i32x4_u
                v128.store align=2
                local.get 6
                i32.const 8
                i32.add
                local.tee 6
                local.get 21
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 25
              i32x4.extract_lane 3
              local.set 11
              local.get 25
              i32x4.extract_lane 2
              local.set 0
              local.get 8
              local.get 21
              i32.eq
              br_if 2 (;@3;)
              local.get 0
              local.set 6
              local.get 17
              br 1 (;@4;)
            end
            local.get 0
            local.set 5
            local.get 7
            local.set 4
            local.get 8
          end
          local.set 1
          loop  ;; label = @4
            local.get 5
            local.get 13
            local.get 4
            i32.load16_s
            local.tee 7
            i32.mul
            local.get 6
            local.get 11
            local.tee 0
            i32.add
            local.get 7
            i32.sub
            local.get 4
            i32.load16_s offset=2
            local.get 14
            i32.load16_s offset=2
            local.get 9
            i32.load16_s offset=2
            i32.add
            i32.add
            local.tee 11
            i32.add
            local.get 12
            i32.mul
            i32.add
            i32.const 32768
            i32.add
            i32.const 16
            i32.shr_u
            i32.store16
            local.get 5
            i32.const 2
            i32.add
            local.set 5
            local.get 14
            i32.const 2
            i32.add
            local.set 14
            local.get 9
            i32.const 2
            i32.add
            local.set 9
            local.get 4
            i32.const 2
            i32.add
            local.set 4
            local.get 0
            local.set 6
            local.get 1
            i32.const 1
            i32.sub
            local.tee 1
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 13
        local.get 4
        i32.load16_s
        local.tee 1
        i32.mul
        local.get 11
        i32.const 1
        i32.shl
        local.get 0
        i32.add
        local.get 1
        i32.sub
        local.get 12
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store16
        local.get 10
        local.set 4
        local.get 18
        local.get 19
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8044
  ;; Initial table slot: 4964
  (func $fn_8044 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 11
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=352
      i32.load offset=16
      local.set 8
      local.get 2
      i32.load offset=12
      local.set 12
      local.get 2
      i32.load offset=8
      local.set 13
      local.get 2
      i32.load offset=4
      local.set 14
      local.get 2
      i32.load
      local.set 15
      loop  ;; label = @2
        local.get 4
        i32.const 1
        i32.sub
        local.get 12
        local.get 3
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        i32.load
        local.set 16
        local.get 2
        local.get 13
        i32.add
        i32.load
        local.set 17
        local.get 2
        local.get 14
        i32.add
        i32.load
        local.set 18
        local.get 2
        local.get 15
        i32.add
        i32.load
        local.set 19
        local.get 1
        i32.load
        local.set 2
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 2
          i32.load16_u offset=4
          local.set 5
          local.get 2
          i32.load16_u offset=2
          local.set 6
          local.get 2
          i32.load16_u
          local.set 7
          local.get 16
          local.get 9
          i32.const 1
          i32.shl
          local.tee 10
          i32.add
          local.get 2
          i32.load16_u offset=6
          i32.store16
          local.get 10
          local.get 19
          i32.add
          local.get 8
          local.get 5
          i32.const -1
          i32.xor
          i32.const 4095
          i32.and
          i32.const 2
          i32.shl
          i32.add
          local.tee 5
          i32.load offset=32768
          local.get 8
          local.get 6
          i32.const -1
          i32.xor
          i32.const 4095
          i32.and
          i32.const 2
          i32.shl
          i32.add
          local.tee 6
          i32.load offset=16384
          local.get 8
          local.get 7
          i32.const -1
          i32.xor
          i32.const 4095
          i32.and
          i32.const 2
          i32.shl
          i32.add
          local.tee 7
          i32.load
          i32.add
          i32.add
          i32.const 16
          i32.shr_u
          i32.store16
          local.get 10
          local.get 18
          i32.add
          local.get 5
          i32.load offset=81920
          local.get 6
          i32.load offset=65536
          local.get 7
          i32.load offset=49152
          i32.add
          i32.add
          i32.const 16
          i32.shr_u
          i32.store16
          local.get 10
          local.get 17
          i32.add
          local.get 5
          i32.load offset=114688
          local.get 6
          i32.load offset=98304
          local.get 7
          i32.load offset=81920
          i32.add
          i32.add
          i32.const 16
          i32.shr_u
          i32.store16
          local.get 2
          i32.const 8
          i32.add
          local.set 2
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 4
        i32.const 1
        i32.gt_u
        local.set 2
        local.set 4
        local.get 2
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8045
  ;; Initial table slot: 4963
  (func $fn_8045 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=40
                    i32.const 6
                    i32.sub
                    br_table 0 (;@8;) 6 (;@2;) 5 (;@3;) 4 (;@4;) 3 (;@5;) 2 (;@6;) 6 (;@2;) 4 (;@4;) 3 (;@5;) 2 (;@6;) 1 (;@7;)
                  end
                  local.get 4
                  i32.const 0
                  i32.le_s
                  br_if 6 (;@1;)
                  local.get 0
                  i32.load offset=28
                  local.set 5
                  local.get 0
                  i32.load offset=352
                  i32.load offset=16
                  local.set 6
                  local.get 2
                  i32.load offset=8
                  local.set 11
                  local.get 2
                  i32.load offset=4
                  local.set 12
                  local.get 2
                  i32.load
                  local.set 13
                  loop  ;; label = @8
                    local.get 5
                    if  ;; label = @9
                      local.get 11
                      local.get 3
                      i32.const 2
                      i32.shl
                      local.tee 0
                      i32.add
                      i32.load
                      local.set 14
                      local.get 0
                      local.get 12
                      i32.add
                      i32.load
                      local.set 15
                      local.get 0
                      local.get 13
                      i32.add
                      i32.load
                      local.set 16
                      local.get 1
                      i32.load
                      local.set 0
                      i32.const 0
                      local.set 2
                      loop  ;; label = @10
                        local.get 16
                        local.get 2
                        i32.const 1
                        i32.shl
                        local.tee 7
                        i32.add
                        local.get 6
                        local.get 0
                        i32.load16_u offset=4
                        i32.const 4095
                        i32.and
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 8
                        i32.load offset=32768
                        local.get 6
                        local.get 0
                        i32.load16_u offset=2
                        i32.const 4095
                        i32.and
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 9
                        i32.load offset=16384
                        local.get 6
                        local.get 0
                        i32.load16_u
                        i32.const 4095
                        i32.and
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 10
                        i32.load
                        i32.add
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.store16
                        local.get 7
                        local.get 15
                        i32.add
                        local.get 8
                        i32.load offset=81920
                        local.get 9
                        i32.load offset=65536
                        local.get 10
                        i32.load offset=49152
                        i32.add
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.store16
                        local.get 7
                        local.get 14
                        i32.add
                        local.get 8
                        i32.load offset=114688
                        local.get 9
                        i32.load offset=98304
                        local.get 10
                        i32.load offset=81920
                        i32.add
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.store16
                        local.get 0
                        i32.const 6
                        i32.add
                        local.set 0
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 2
                        local.get 5
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 1
                    i32.const 4
                    i32.add
                    local.set 1
                    local.get 4
                    local.tee 0
                    i32.const 1
                    i32.sub
                    local.set 4
                    local.get 0
                    i32.const 2
                    i32.ge_u
                    br_if 0 (;@8;)
                  end
                  br 6 (;@1;)
                end
                local.get 4
                i32.const 0
                i32.le_s
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=28
                local.set 5
                local.get 0
                i32.load offset=352
                i32.load offset=16
                local.set 6
                local.get 2
                i32.load offset=8
                local.set 11
                local.get 2
                i32.load offset=4
                local.set 12
                local.get 2
                i32.load
                local.set 13
                loop  ;; label = @7
                  local.get 5
                  if  ;; label = @8
                    local.get 11
                    local.get 3
                    i32.const 2
                    i32.shl
                    local.tee 0
                    i32.add
                    i32.load
                    local.set 14
                    local.get 0
                    local.get 12
                    i32.add
                    i32.load
                    local.set 15
                    local.get 0
                    local.get 13
                    i32.add
                    i32.load
                    local.set 16
                    local.get 1
                    i32.load
                    local.set 0
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 16
                      local.get 2
                      i32.const 1
                      i32.shl
                      local.tee 7
                      i32.add
                      local.get 6
                      local.get 0
                      i32.load16_u offset=4
                      i32.const 4095
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 8
                      i32.load offset=32768
                      local.get 6
                      local.get 0
                      i32.load16_u offset=2
                      i32.const 4095
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 9
                      i32.load offset=16384
                      local.get 6
                      local.get 0
                      i32.load16_u
                      i32.const 4095
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 10
                      i32.load
                      i32.add
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.store16
                      local.get 7
                      local.get 15
                      i32.add
                      local.get 8
                      i32.load offset=81920
                      local.get 9
                      i32.load offset=65536
                      local.get 10
                      i32.load offset=49152
                      i32.add
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.store16
                      local.get 7
                      local.get 14
                      i32.add
                      local.get 8
                      i32.load offset=114688
                      local.get 9
                      i32.load offset=98304
                      local.get 10
                      i32.load offset=81920
                      i32.add
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.store16
                      local.get 0
                      i32.const 6
                      i32.add
                      local.set 0
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 4
                  local.tee 0
                  i32.const 1
                  i32.sub
                  local.set 4
                  local.get 0
                  i32.const 2
                  i32.ge_u
                  br_if 0 (;@7;)
                end
                br 5 (;@1;)
              end
              local.get 4
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=28
              local.tee 11
              i32.eqz
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=352
              i32.load offset=16
              local.set 5
              local.get 2
              i32.load offset=8
              local.set 12
              local.get 2
              i32.load offset=4
              local.set 13
              local.get 2
              i32.load
              local.set 14
              loop  ;; label = @6
                local.get 4
                i32.const 1
                i32.sub
                local.get 12
                local.get 3
                i32.const 2
                i32.shl
                local.tee 0
                i32.add
                i32.load
                local.set 15
                local.get 0
                local.get 13
                i32.add
                i32.load
                local.set 16
                local.get 0
                local.get 14
                i32.add
                i32.load
                local.set 17
                local.get 1
                i32.load
                local.set 0
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 17
                  local.get 2
                  i32.const 1
                  i32.shl
                  local.tee 7
                  i32.add
                  local.get 5
                  local.get 0
                  i32.load16_u offset=6
                  i32.const 4095
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.load offset=32768
                  local.get 5
                  local.get 0
                  i32.load16_u offset=4
                  i32.const 4095
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 9
                  i32.load offset=16384
                  local.get 5
                  local.get 0
                  i32.load16_u offset=2
                  i32.const 4095
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 10
                  i32.load
                  i32.add
                  i32.add
                  i32.const 16
                  i32.shr_u
                  i32.store16
                  local.get 7
                  local.get 16
                  i32.add
                  local.get 8
                  i32.load offset=81920
                  local.get 9
                  i32.load offset=65536
                  local.get 10
                  i32.load offset=49152
                  i32.add
                  i32.add
                  i32.const 16
                  i32.shr_u
                  i32.store16
                  local.get 7
                  local.get 15
                  i32.add
                  local.get 8
                  i32.load offset=114688
                  local.get 9
                  i32.load offset=98304
                  local.get 10
                  i32.load offset=81920
                  i32.add
                  i32.add
                  i32.const 16
                  i32.shr_u
                  i32.store16
                  local.get 0
                  i32.const 8
                  i32.add
                  local.set 0
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 1
                i32.const 4
                i32.add
                local.set 1
                local.get 4
                i32.const 1
                i32.gt_u
                local.set 0
                local.set 4
                local.get 0
                br_if 0 (;@6;)
              end
              br 4 (;@1;)
            end
            local.get 4
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=28
            local.tee 11
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=352
            i32.load offset=16
            local.set 5
            local.get 2
            i32.load offset=8
            local.set 12
            local.get 2
            i32.load offset=4
            local.set 13
            local.get 2
            i32.load
            local.set 14
            loop  ;; label = @5
              local.get 4
              i32.const 1
              i32.sub
              local.get 12
              local.get 3
              i32.const 2
              i32.shl
              local.tee 0
              i32.add
              i32.load
              local.set 15
              local.get 0
              local.get 13
              i32.add
              i32.load
              local.set 16
              local.get 0
              local.get 14
              i32.add
              i32.load
              local.set 17
              local.get 1
              i32.load
              local.set 0
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 17
                local.get 2
                i32.const 1
                i32.shl
                local.tee 7
                i32.add
                local.get 5
                local.get 0
                i32.load16_u offset=2
                i32.const 4095
                i32.and
                i32.const 2
                i32.shl
                i32.add
                local.tee 8
                i32.load offset=32768
                local.get 5
                local.get 0
                i32.load16_u offset=4
                i32.const 4095
                i32.and
                i32.const 2
                i32.shl
                i32.add
                local.tee 9
                i32.load offset=16384
                local.get 5
                local.get 0
                i32.load16_u offset=6
                i32.const 4095
                i32.and
                i32.const 2
                i32.shl
                i32.add
                local.tee 10
                i32.load
                i32.add
                i32.add
                i32.const 16
                i32.shr_u
                i32.store16
                local.get 7
                local.get 16
                i32.add
                local.get 8
                i32.load offset=81920
                local.get 9
                i32.load offset=65536
                local.get 10
                i32.load offset=49152
                i32.add
                i32.add
                i32.const 16
                i32.shr_u
                i32.store16
                local.get 7
                local.get 15
                i32.add
                local.get 8
                i32.load offset=114688
                local.get 9
                i32.load offset=98304
                local.get 10
                i32.load offset=81920
                i32.add
                i32.add
                i32.const 16
                i32.shr_u
                i32.store16
                local.get 0
                i32.const 8
                i32.add
                local.set 0
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 11
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 4
              i32.const 1
              i32.gt_u
              local.set 0
              local.set 4
              local.get 0
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=28
          local.tee 11
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=352
          i32.load offset=16
          local.set 5
          local.get 2
          i32.load offset=8
          local.set 12
          local.get 2
          i32.load offset=4
          local.set 13
          local.get 2
          i32.load
          local.set 14
          loop  ;; label = @4
            local.get 4
            i32.const 1
            i32.sub
            local.get 12
            local.get 3
            i32.const 2
            i32.shl
            local.tee 0
            i32.add
            i32.load
            local.set 15
            local.get 0
            local.get 13
            i32.add
            i32.load
            local.set 16
            local.get 0
            local.get 14
            i32.add
            i32.load
            local.set 17
            local.get 1
            i32.load
            local.set 0
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 17
              local.get 2
              i32.const 1
              i32.shl
              local.tee 7
              i32.add
              local.get 5
              local.get 0
              i32.load16_u
              i32.const 4095
              i32.and
              i32.const 2
              i32.shl
              i32.add
              local.tee 8
              i32.load offset=32768
              local.get 5
              local.get 0
              i32.load16_u offset=2
              i32.const 4095
              i32.and
              i32.const 2
              i32.shl
              i32.add
              local.tee 9
              i32.load offset=16384
              local.get 5
              local.get 0
              i32.load16_u offset=4
              i32.const 4095
              i32.and
              i32.const 2
              i32.shl
              i32.add
              local.tee 10
              i32.load
              i32.add
              i32.add
              i32.const 16
              i32.shr_u
              i32.store16
              local.get 7
              local.get 16
              i32.add
              local.get 8
              i32.load offset=81920
              local.get 9
              i32.load offset=65536
              local.get 10
              i32.load offset=49152
              i32.add
              i32.add
              i32.const 16
              i32.shr_u
              i32.store16
              local.get 7
              local.get 15
              i32.add
              local.get 8
              i32.load offset=114688
              local.get 9
              i32.load offset=98304
              local.get 10
              i32.load offset=81920
              i32.add
              i32.add
              i32.const 16
              i32.shr_u
              i32.store16
              local.get 0
              i32.const 8
              i32.add
              local.set 0
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 4
            i32.const 1
            i32.gt_u
            local.set 0
            local.set 4
            local.get 0
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=28
        local.set 5
        local.get 0
        i32.load offset=352
        i32.load offset=16
        local.set 6
        local.get 2
        i32.load offset=8
        local.set 11
        local.get 2
        i32.load offset=4
        local.set 12
        local.get 2
        i32.load
        local.set 13
        loop  ;; label = @3
          local.get 5
          if  ;; label = @4
            local.get 11
            local.get 3
            i32.const 2
            i32.shl
            local.tee 0
            i32.add
            i32.load
            local.set 14
            local.get 0
            local.get 12
            i32.add
            i32.load
            local.set 15
            local.get 0
            local.get 13
            i32.add
            i32.load
            local.set 16
            local.get 1
            i32.load
            local.set 0
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 16
              local.get 2
              i32.const 1
              i32.shl
              local.tee 7
              i32.add
              local.get 6
              local.get 0
              i32.load16_u
              i32.const 4095
              i32.and
              i32.const 2
              i32.shl
              i32.add
              local.tee 8
              i32.load offset=32768
              local.get 6
              local.get 0
              i32.load16_u offset=2
              i32.const 4095
              i32.and
              i32.const 2
              i32.shl
              i32.add
              local.tee 9
              i32.load offset=16384
              local.get 6
              local.get 0
              i32.load16_u offset=4
              i32.const 4095
              i32.and
              i32.const 2
              i32.shl
              i32.add
              local.tee 10
              i32.load
              i32.add
              i32.add
              i32.const 16
              i32.shr_u
              i32.store16
              local.get 7
              local.get 15
              i32.add
              local.get 8
              i32.load offset=81920
              local.get 9
              i32.load offset=65536
              local.get 10
              i32.load offset=49152
              i32.add
              i32.add
              i32.const 16
              i32.shr_u
              i32.store16
              local.get 7
              local.get 14
              i32.add
              local.get 8
              i32.load offset=114688
              local.get 9
              i32.load offset=98304
              local.get 10
              i32.load offset=81920
              i32.add
              i32.add
              i32.const 16
              i32.shr_u
              i32.store16
              local.get 0
              i32.const 6
              i32.add
              local.set 0
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 4
          local.tee 0
          i32.const 1
          i32.sub
          local.set 4
          local.get 0
          i32.const 2
          i32.ge_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.set 5
      local.get 0
      i32.load offset=352
      i32.load offset=16
      local.set 6
      local.get 2
      i32.load offset=8
      local.set 11
      local.get 2
      i32.load offset=4
      local.set 12
      local.get 2
      i32.load
      local.set 13
      loop  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 11
          local.get 3
          i32.const 2
          i32.shl
          local.tee 0
          i32.add
          i32.load
          local.set 14
          local.get 0
          local.get 12
          i32.add
          i32.load
          local.set 15
          local.get 0
          local.get 13
          i32.add
          i32.load
          local.set 16
          local.get 1
          i32.load
          local.set 0
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 16
            local.get 2
            i32.const 1
            i32.shl
            local.tee 7
            i32.add
            local.get 6
            local.get 0
            i32.load16_u offset=4
            i32.const 4095
            i32.and
            i32.const 2
            i32.shl
            i32.add
            local.tee 8
            i32.load offset=32768
            local.get 6
            local.get 0
            i32.load16_u offset=2
            i32.const 4095
            i32.and
            i32.const 2
            i32.shl
            i32.add
            local.tee 9
            i32.load offset=16384
            local.get 6
            local.get 0
            i32.load16_u
            i32.const 4095
            i32.and
            i32.const 2
            i32.shl
            i32.add
            local.tee 10
            i32.load
            i32.add
            i32.add
            i32.const 16
            i32.shr_u
            i32.store16
            local.get 7
            local.get 15
            i32.add
            local.get 8
            i32.load offset=81920
            local.get 9
            i32.load offset=65536
            local.get 10
            i32.load offset=49152
            i32.add
            i32.add
            i32.const 16
            i32.shr_u
            i32.store16
            local.get 7
            local.get 14
            i32.add
            local.get 8
            i32.load offset=114688
            local.get 9
            i32.load offset=98304
            local.get 10
            i32.load offset=81920
            i32.add
            i32.add
            i32.const 16
            i32.shr_u
            i32.store16
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 4
        local.tee 0
        i32.const 1
        i32.sub
        local.set 4
        local.get 0
        i32.const 2
        i32.ge_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8046
  ;; Public source: portable::srcover_rgba_8888(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 281
  (func $fn_8046 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local i32 v128 v128)
    local.get 0
    i32.load offset=4
    local.tee 12
    i32.load
    local.get 12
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
    local.tee 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 7
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.tee 7
    local.get 12
    v128.load align=1
    local.tee 8
    i32.const 24
    i32x4.shr_u
    f32x4.convert_i32x4_u
    local.tee 10
    f32x4.mul
    f32x4.add
    local.tee 9
    f32x4.add
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 11
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 11
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 24
    i32x4.shl
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.get 7
    local.get 8
    v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
    v128.and
    f32x4.convert_i32x4_u
    local.tee 11
    f32x4.mul
    f32x4.add
    local.tee 4
    f32x4.add
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 13
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 13
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.get 7
    local.get 8
    i32.const 8
    i32x4.shr_u
    v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
    v128.and
    f32x4.convert_i32x4_u
    local.tee 13
    f32x4.mul
    f32x4.add
    local.tee 5
    f32x4.add
    local.get 5
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 14
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 14
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 8
    i32x4.shl
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 6
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.get 7
    local.get 8
    i32.const 16
    i32x4.shr_u
    v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
    v128.and
    f32x4.convert_i32x4_u
    local.tee 7
    f32x4.mul
    f32x4.add
    local.tee 6
    f32x4.add
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 8
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 8
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 16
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
    local.get 9
    local.get 11
    local.get 13
    local.get 7
    local.get 10
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8047
  ;; Initial table slot: 4960
  (func $fn_8047 (type 0) (param i32)
    (local v128 i32 i32)
    local.get 0
    i32.load offset=352
    local.get 0
    i32.const 1
    i32.const 131072
    local.get 0
    i32.load offset=4
    i32.load
    call_indirect (type 5)
    local.tee 3
    i32.store offset=16
    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
    local.set 1
    loop  ;; label = @1
      local.get 3
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      local.get 1
      v128.const i32x4 0xffffeb2f 0xffffeb2f 0xffffeb2f 0xffffeb2f
      i32x4.mul
      v128.store offset=114688 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0xffff94d1 0xffff94d1 0xffff94d1 0xffff94d1
      i32x4.mul
      v128.store offset=98304 align=4
      local.get 0
      local.get 1
      i32.const 15
      i32x4.shl
      v128.const i32x4 0x08007fff 0x08007fff 0x08007fff 0x08007fff
      i32x4.add
      v128.store offset=81920 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0xffffab33 0xffffab33 0xffffab33 0xffffab33
      i32x4.mul
      v128.store offset=65536 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0xffffd4cd 0xffffd4cd 0xffffd4cd 0xffffd4cd
      i32x4.mul
      v128.store offset=49152 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0x00001d2f 0x00001d2f 0x00001d2f 0x00001d2f
      i32x4.mul
      v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
      i32x4.add
      v128.store offset=32768 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0x00009646 0x00009646 0x00009646 0x00009646
      i32x4.mul
      v128.store offset=16384 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0x00004c8b 0x00004c8b 0x00004c8b 0x00004c8b
      i32x4.mul
      v128.store align=4
      local.get 1
      v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
      i32x4.add
      local.set 1
      local.get 2
      i32.const 4
      i32.add
      local.tee 2
      i32.const 4096
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 8048
  ;; Initial table slot: 4959
  (func $fn_8048 (type 9) (param i32 i32 i32 i32 i32)
    (local v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=40
                    i32.const 6
                    i32.sub
                    br_table 0 (;@8;) 1 (;@7;) 2 (;@6;) 3 (;@5;) 4 (;@4;) 5 (;@3;) 1 (;@7;) 3 (;@5;) 4 (;@4;) 5 (;@3;) 6 (;@2;)
                  end
                  local.get 4
                  i32.const 0
                  i32.le_s
                  br_if 6 (;@1;)
                  local.get 0
                  i32.load offset=28
                  local.tee 8
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 0
                  i32.load offset=352
                  i32.load offset=16
                  local.tee 9
                  i32.const 32768
                  i32.add
                  local.set 10
                  local.get 9
                  i32.const 16384
                  i32.add
                  local.set 11
                  local.get 2
                  i32.load
                  local.set 15
                  local.get 8
                  i32.const 6
                  i32.mul
                  local.set 16
                  local.get 8
                  i32.const 1
                  i32.shl
                  local.set 17
                  local.get 8
                  i32.const -4
                  i32.and
                  local.tee 14
                  i32.const 6
                  i32.mul
                  local.set 18
                  local.get 8
                  i32.const 4
                  i32.lt_u
                  local.set 19
                  loop  ;; label = @8
                    local.get 15
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 12
                    local.get 1
                    i32.load
                    local.set 13
                    i32.const 0
                    local.set 2
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 19
                        if  ;; label = @11
                          local.get 13
                          local.set 0
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 12
                          local.get 13
                          local.get 16
                          i32.add
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 13
                          local.get 12
                          local.get 17
                          i32.add
                          i32.ge_u
                          br_if 0 (;@11;)
                          local.get 13
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 13
                        local.get 18
                        i32.add
                        local.set 0
                        loop  ;; label = @11
                          local.get 12
                          local.get 2
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 11
                          local.get 13
                          local.get 2
                          i32.const 6
                          i32.mul
                          i32.add
                          local.tee 20
                          v128.load align=2
                          local.tee 6
                          local.get 20
                          v128.load64_zero offset=16 align=2
                          local.tee 7
                          i8x16.shuffle 2 3 8 9 14 15 20 21 0 1 0 1 0 1 0 1
                          v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                          v128.and
                          i32x4.extend_low_i16x8_u
                          local.tee 5
                          i32x4.extract_lane 3
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 11
                          local.get 5
                          i32x4.extract_lane 2
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 11
                          local.get 5
                          i32x4.extract_lane 1
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 11
                          local.get 5
                          i32x4.extract_lane 0
                          i32.const 2
                          i32.shl
                          i32.add
                          v128.load32_zero
                          v128.load32_lane 1
                          v128.load32_lane 2
                          v128.load32_lane 3
                          local.get 9
                          local.get 6
                          local.get 7
                          i8x16.shuffle 0 1 6 7 12 13 18 19 0 1 0 1 0 1 0 1
                          v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                          v128.and
                          i32x4.extend_low_i16x8_u
                          local.tee 5
                          i32x4.extract_lane 3
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 9
                          local.get 5
                          i32x4.extract_lane 2
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 9
                          local.get 5
                          i32x4.extract_lane 1
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 9
                          local.get 5
                          i32x4.extract_lane 0
                          i32.const 2
                          i32.shl
                          i32.add
                          v128.load32_zero
                          v128.load32_lane 1
                          v128.load32_lane 2
                          v128.load32_lane 3
                          i32x4.add
                          local.get 10
                          local.get 6
                          local.get 7
                          i8x16.shuffle 4 5 10 11 16 17 22 23 0 1 0 1 0 1 0 1
                          v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                          v128.and
                          i32x4.extend_low_i16x8_u
                          local.tee 5
                          i32x4.extract_lane 3
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 10
                          local.get 5
                          i32x4.extract_lane 2
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 10
                          local.get 5
                          i32x4.extract_lane 1
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 10
                          local.get 5
                          i32x4.extract_lane 0
                          i32.const 2
                          i32.shl
                          i32.add
                          v128.load32_zero
                          v128.load32_lane 1
                          v128.load32_lane 2
                          v128.load32_lane 3
                          i32x4.add
                          i32.const 16
                          i32x4.shr_u
                          local.get 5
                          i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
                          v128.store64_lane align=2 0
                          local.get 2
                          i32.const 4
                          i32.add
                          local.tee 2
                          local.get 14
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 14
                        local.tee 2
                        local.get 8
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      loop  ;; label = @10
                        local.get 12
                        local.get 2
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 10
                        local.get 0
                        i32.load16_u offset=4
                        i32.const 4095
                        i32.and
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 11
                        local.get 0
                        i32.load16_u offset=2
                        i32.const 4095
                        i32.and
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 9
                        local.get 0
                        i32.load16_u
                        i32.const 4095
                        i32.and
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.add
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.store16
                        local.get 0
                        i32.const 6
                        i32.add
                        local.set 0
                        local.get 2
                        i32.const 1
                        i32.add
                        local.tee 2
                        local.get 8
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 1
                    i32.const 4
                    i32.add
                    local.set 1
                    local.get 4
                    i32.const 1
                    i32.gt_u
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.set 4
                    br_if 0 (;@8;)
                  end
                  br 6 (;@1;)
                end
                local.get 4
                i32.const 0
                i32.le_s
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=28
                local.tee 8
                i32.eqz
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=352
                i32.load offset=16
                local.tee 9
                i32.const 32768
                i32.add
                local.set 10
                local.get 9
                i32.const 16384
                i32.add
                local.set 11
                local.get 2
                i32.load
                local.set 15
                local.get 8
                i32.const 3
                i32.shl
                local.set 16
                local.get 8
                i32.const 1
                i32.shl
                local.set 17
                local.get 8
                local.get 8
                i32.const 3
                i32.and
                local.tee 0
                i32.const 4
                local.get 0
                select
                i32.sub
                local.tee 13
                i32.const 3
                i32.shl
                local.set 18
                local.get 8
                i32.const 5
                i32.lt_u
                local.set 19
                loop  ;; label = @7
                  local.get 15
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 12
                  local.get 1
                  i32.load
                  local.set 0
                  i32.const 0
                  local.set 2
                  block  ;; label = @8
                    local.get 19
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 12
                    local.get 17
                    i32.add
                    i32.lt_u
                    local.get 0
                    local.get 16
                    i32.add
                    i32.const 2
                    i32.sub
                    local.get 12
                    i32.gt_u
                    i32.and
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 18
                    i32.add
                    loop  ;; label = @9
                      local.get 12
                      local.get 2
                      i32.const 1
                      i32.shl
                      i32.add
                      local.get 11
                      local.get 0
                      local.get 2
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 20
                      v128.load align=2
                      local.tee 6
                      local.get 20
                      v128.load offset=16 align=2
                      local.tee 7
                      i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
                      v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                      v128.and
                      i32x4.extend_low_i16x8_u
                      local.tee 5
                      i32x4.extract_lane 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 11
                      local.get 5
                      i32x4.extract_lane 2
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 11
                      local.get 5
                      i32x4.extract_lane 1
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 11
                      local.get 5
                      i32x4.extract_lane 0
                      i32.const 2
                      i32.shl
                      i32.add
                      v128.load32_zero
                      v128.load32_lane 1
                      v128.load32_lane 2
                      v128.load32_lane 3
                      local.get 9
                      local.get 6
                      local.get 7
                      i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
                      v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                      v128.and
                      i32x4.extend_low_i16x8_u
                      local.tee 5
                      i32x4.extract_lane 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 9
                      local.get 5
                      i32x4.extract_lane 2
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 9
                      local.get 5
                      i32x4.extract_lane 1
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 9
                      local.get 5
                      i32x4.extract_lane 0
                      i32.const 2
                      i32.shl
                      i32.add
                      v128.load32_zero
                      v128.load32_lane 1
                      v128.load32_lane 2
                      v128.load32_lane 3
                      i32x4.add
                      local.get 10
                      local.get 6
                      local.get 7
                      i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
                      v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                      v128.and
                      i32x4.extend_low_i16x8_u
                      local.tee 5
                      i32x4.extract_lane 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 10
                      local.get 5
                      i32x4.extract_lane 2
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 10
                      local.get 5
                      i32x4.extract_lane 1
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 10
                      local.get 5
                      i32x4.extract_lane 0
                      i32.const 2
                      i32.shl
                      i32.add
                      v128.load32_zero
                      v128.load32_lane 1
                      v128.load32_lane 2
                      v128.load32_lane 3
                      i32x4.add
                      i32.const 16
                      i32x4.shr_u
                      local.get 5
                      i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
                      v128.store64_lane align=2 0
                      local.get 2
                      i32.const 4
                      i32.add
                      local.tee 2
                      local.get 13
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 13
                    local.set 2
                    local.set 0
                  end
                  local.get 4
                  i32.const 1
                  i32.sub
                  loop  ;; label = @8
                    local.get 12
                    local.get 2
                    i32.const 1
                    i32.shl
                    i32.add
                    local.get 10
                    local.get 0
                    i32.load16_u offset=4
                    i32.const 4095
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 11
                    local.get 0
                    i32.load16_u offset=2
                    i32.const 4095
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 9
                    local.get 0
                    i32.load16_u
                    i32.const 4095
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    i32.add
                    i32.add
                    i32.const 16
                    i32.shr_u
                    i32.store16
                    local.get 0
                    i32.const 8
                    i32.add
                    local.set 0
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 4
                  i32.const 1
                  i32.gt_u
                  local.set 0
                  local.set 4
                  local.get 0
                  br_if 0 (;@7;)
                end
                br 5 (;@1;)
              end
              local.get 4
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=28
              local.tee 8
              i32.eqz
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=352
              i32.load offset=16
              local.tee 9
              i32.const 32768
              i32.add
              local.set 10
              local.get 9
              i32.const 16384
              i32.add
              local.set 11
              local.get 2
              i32.load
              local.set 15
              local.get 8
              i32.const 6
              i32.mul
              local.set 16
              local.get 8
              i32.const 1
              i32.shl
              local.set 17
              local.get 8
              i32.const -4
              i32.and
              local.tee 14
              i32.const 6
              i32.mul
              local.set 18
              local.get 8
              i32.const 4
              i32.lt_u
              local.set 19
              loop  ;; label = @6
                local.get 15
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 12
                local.get 1
                i32.load
                local.set 13
                i32.const 0
                local.set 2
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 19
                    if  ;; label = @9
                      local.get 13
                      local.set 0
                      br 1 (;@8;)
                    end
                    block  ;; label = @9
                      local.get 12
                      local.get 13
                      local.get 16
                      i32.add
                      i32.ge_u
                      br_if 0 (;@9;)
                      local.get 13
                      local.get 12
                      local.get 17
                      i32.add
                      i32.ge_u
                      br_if 0 (;@9;)
                      local.get 13
                      local.set 0
                      br 1 (;@8;)
                    end
                    local.get 13
                    local.get 18
                    i32.add
                    local.set 0
                    loop  ;; label = @9
                      local.get 12
                      local.get 2
                      i32.const 1
                      i32.shl
                      i32.add
                      local.get 11
                      local.get 13
                      local.get 2
                      i32.const 6
                      i32.mul
                      i32.add
                      local.tee 20
                      v128.load align=2
                      local.tee 6
                      local.get 20
                      v128.load64_zero offset=16 align=2
                      local.tee 7
                      i8x16.shuffle 2 3 8 9 14 15 20 21 0 1 0 1 0 1 0 1
                      v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                      v128.and
                      i32x4.extend_low_i16x8_u
                      local.tee 5
                      i32x4.extract_lane 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 11
                      local.get 5
                      i32x4.extract_lane 2
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 11
                      local.get 5
                      i32x4.extract_lane 1
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 11
                      local.get 5
                      i32x4.extract_lane 0
                      i32.const 2
                      i32.shl
                      i32.add
                      v128.load32_zero
                      v128.load32_lane 1
                      v128.load32_lane 2
                      v128.load32_lane 3
                      local.get 9
                      local.get 6
                      local.get 7
                      i8x16.shuffle 4 5 10 11 16 17 22 23 0 1 0 1 0 1 0 1
                      v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                      v128.and
                      i32x4.extend_low_i16x8_u
                      local.tee 5
                      i32x4.extract_lane 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 9
                      local.get 5
                      i32x4.extract_lane 2
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 9
                      local.get 5
                      i32x4.extract_lane 1
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 9
                      local.get 5
                      i32x4.extract_lane 0
                      i32.const 2
                      i32.shl
                      i32.add
                      v128.load32_zero
                      v128.load32_lane 1
                      v128.load32_lane 2
                      v128.load32_lane 3
                      i32x4.add
                      local.get 10
                      local.get 6
                      local.get 7
                      i8x16.shuffle 0 1 6 7 12 13 18 19 0 1 0 1 0 1 0 1
                      v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                      v128.and
                      i32x4.extend_low_i16x8_u
                      local.tee 5
                      i32x4.extract_lane 3
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 10
                      local.get 5
                      i32x4.extract_lane 2
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 10
                      local.get 5
                      i32x4.extract_lane 1
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 10
                      local.get 5
                      i32x4.extract_lane 0
                      i32.const 2
                      i32.shl
                      i32.add
                      v128.load32_zero
                      v128.load32_lane 1
                      v128.load32_lane 2
                      v128.load32_lane 3
                      i32x4.add
                      i32.const 16
                      i32x4.shr_u
                      local.get 5
                      i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
                      v128.store64_lane align=2 0
                      local.get 2
                      i32.const 4
                      i32.add
                      local.tee 2
                      local.get 14
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 14
                    local.tee 2
                    local.get 8
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 12
                    local.get 2
                    i32.const 1
                    i32.shl
                    i32.add
                    local.get 10
                    local.get 0
                    i32.load16_u
                    i32.const 4095
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 11
                    local.get 0
                    i32.load16_u offset=2
                    i32.const 4095
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.get 9
                    local.get 0
                    i32.load16_u offset=4
                    i32.const 4095
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    i32.add
                    i32.add
                    i32.const 16
                    i32.shr_u
                    i32.store16
                    local.get 0
                    i32.const 6
                    i32.add
                    local.set 0
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 8
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 1
                i32.const 4
                i32.add
                local.set 1
                local.get 4
                i32.const 1
                i32.gt_u
                local.get 4
                i32.const 1
                i32.sub
                local.set 4
                br_if 0 (;@6;)
              end
              br 4 (;@1;)
            end
            local.get 4
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=28
            local.tee 8
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=352
            i32.load offset=16
            local.tee 9
            i32.const 32768
            i32.add
            local.set 10
            local.get 9
            i32.const 16384
            i32.add
            local.set 11
            local.get 2
            i32.load
            local.set 15
            local.get 8
            i32.const 3
            i32.shl
            local.set 16
            local.get 8
            i32.const 1
            i32.shl
            local.set 17
            local.get 8
            local.get 8
            i32.const 3
            i32.and
            local.tee 0
            i32.const 4
            local.get 0
            select
            i32.sub
            local.tee 13
            i32.const 3
            i32.shl
            local.set 18
            local.get 8
            i32.const 5
            i32.lt_u
            local.set 19
            loop  ;; label = @5
              local.get 15
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 12
              local.get 1
              i32.load
              local.set 0
              i32.const 0
              local.set 2
              block  ;; label = @6
                local.get 19
                br_if 0 (;@6;)
                local.get 0
                local.get 12
                local.get 17
                i32.add
                i32.lt_u
                local.get 0
                local.get 16
                i32.add
                i32.const 2
                i32.sub
                local.get 12
                i32.gt_u
                i32.and
                br_if 0 (;@6;)
                local.get 0
                local.get 18
                i32.add
                loop  ;; label = @7
                  local.get 12
                  local.get 2
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 11
                  local.get 0
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 20
                  v128.load align=2
                  local.tee 6
                  local.get 20
                  v128.load offset=16 align=2
                  local.tee 7
                  i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
                  v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                  v128.and
                  i32x4.extend_low_i16x8_u
                  local.tee 5
                  i32x4.extract_lane 3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 11
                  local.get 5
                  i32x4.extract_lane 2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 11
                  local.get 5
                  i32x4.extract_lane 1
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 11
                  local.get 5
                  i32x4.extract_lane 0
                  i32.const 2
                  i32.shl
                  i32.add
                  v128.load32_zero
                  v128.load32_lane 1
                  v128.load32_lane 2
                  v128.load32_lane 3
                  local.get 9
                  local.get 6
                  local.get 7
                  i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
                  v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                  v128.and
                  i32x4.extend_low_i16x8_u
                  local.tee 5
                  i32x4.extract_lane 3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 9
                  local.get 5
                  i32x4.extract_lane 2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 9
                  local.get 5
                  i32x4.extract_lane 1
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 9
                  local.get 5
                  i32x4.extract_lane 0
                  i32.const 2
                  i32.shl
                  i32.add
                  v128.load32_zero
                  v128.load32_lane 1
                  v128.load32_lane 2
                  v128.load32_lane 3
                  i32x4.add
                  local.get 10
                  local.get 6
                  local.get 7
                  i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
                  v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                  v128.and
                  i32x4.extend_low_i16x8_u
                  local.tee 5
                  i32x4.extract_lane 3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 10
                  local.get 5
                  i32x4.extract_lane 2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 10
                  local.get 5
                  i32x4.extract_lane 1
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 10
                  local.get 5
                  i32x4.extract_lane 0
                  i32.const 2
                  i32.shl
                  i32.add
                  v128.load32_zero
                  v128.load32_lane 1
                  v128.load32_lane 2
                  v128.load32_lane 3
                  i32x4.add
                  i32.const 16
                  i32x4.shr_u
                  local.get 5
                  i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
                  v128.store64_lane align=2 0
                  local.get 2
                  i32.const 4
                  i32.add
                  local.tee 2
                  local.get 13
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 13
                local.set 2
                local.set 0
              end
              local.get 4
              i32.const 1
              i32.sub
              loop  ;; label = @6
                local.get 12
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.get 10
                local.get 0
                i32.load16_u
                i32.const 4095
                i32.and
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 11
                local.get 0
                i32.load16_u offset=2
                i32.const 4095
                i32.and
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 9
                local.get 0
                i32.load16_u offset=4
                i32.const 4095
                i32.and
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.add
                i32.add
                i32.const 16
                i32.shr_u
                i32.store16
                local.get 0
                i32.const 8
                i32.add
                local.set 0
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 4
              i32.const 1
              i32.gt_u
              local.set 0
              local.set 4
              local.get 0
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=28
          local.tee 8
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=352
          i32.load offset=16
          local.tee 9
          i32.const 32768
          i32.add
          local.set 10
          local.get 9
          i32.const 16384
          i32.add
          local.set 11
          local.get 2
          i32.load
          local.set 15
          local.get 8
          i32.const 3
          i32.shl
          local.set 16
          local.get 8
          i32.const 1
          i32.shl
          local.set 17
          local.get 8
          local.get 8
          i32.const 3
          i32.and
          local.tee 0
          i32.const 4
          local.get 0
          select
          i32.sub
          local.tee 13
          i32.const 3
          i32.shl
          local.set 18
          local.get 8
          i32.const 5
          i32.lt_u
          local.set 19
          loop  ;; label = @4
            local.get 15
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 12
            local.get 1
            i32.load
            local.set 0
            i32.const 0
            local.set 2
            block  ;; label = @5
              local.get 19
              br_if 0 (;@5;)
              local.get 0
              i32.const 2
              i32.add
              local.tee 14
              local.get 12
              local.get 17
              i32.add
              i32.lt_u
              local.get 0
              local.get 16
              i32.add
              local.get 12
              i32.gt_u
              i32.and
              br_if 0 (;@5;)
              local.get 0
              local.get 18
              i32.add
              local.set 0
              loop  ;; label = @6
                local.get 12
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.get 11
                local.get 14
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.tee 20
                v128.load align=2
                local.tee 6
                local.get 20
                v128.load offset=16 align=2
                local.tee 7
                i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
                v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                v128.and
                i32x4.extend_low_i16x8_u
                local.tee 5
                i32x4.extract_lane 3
                i32.const 2
                i32.shl
                i32.add
                local.get 11
                local.get 5
                i32x4.extract_lane 2
                i32.const 2
                i32.shl
                i32.add
                local.get 11
                local.get 5
                i32x4.extract_lane 1
                i32.const 2
                i32.shl
                i32.add
                local.get 11
                local.get 5
                i32x4.extract_lane 0
                i32.const 2
                i32.shl
                i32.add
                v128.load32_zero
                v128.load32_lane 1
                v128.load32_lane 2
                v128.load32_lane 3
                local.get 9
                local.get 6
                local.get 7
                i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
                v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                v128.and
                i32x4.extend_low_i16x8_u
                local.tee 5
                i32x4.extract_lane 3
                i32.const 2
                i32.shl
                i32.add
                local.get 9
                local.get 5
                i32x4.extract_lane 2
                i32.const 2
                i32.shl
                i32.add
                local.get 9
                local.get 5
                i32x4.extract_lane 1
                i32.const 2
                i32.shl
                i32.add
                local.get 9
                local.get 5
                i32x4.extract_lane 0
                i32.const 2
                i32.shl
                i32.add
                v128.load32_zero
                v128.load32_lane 1
                v128.load32_lane 2
                v128.load32_lane 3
                i32x4.add
                local.get 10
                local.get 6
                local.get 7
                i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
                v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
                v128.and
                i32x4.extend_low_i16x8_u
                local.tee 5
                i32x4.extract_lane 3
                i32.const 2
                i32.shl
                i32.add
                local.get 10
                local.get 5
                i32x4.extract_lane 2
                i32.const 2
                i32.shl
                i32.add
                local.get 10
                local.get 5
                i32x4.extract_lane 1
                i32.const 2
                i32.shl
                i32.add
                local.get 10
                local.get 5
                i32x4.extract_lane 0
                i32.const 2
                i32.shl
                i32.add
                v128.load32_zero
                v128.load32_lane 1
                v128.load32_lane 2
                v128.load32_lane 3
                i32x4.add
                i32.const 16
                i32x4.shr_u
                local.get 5
                i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
                v128.store64_lane align=2 0
                local.get 2
                i32.const 4
                i32.add
                local.tee 2
                local.get 13
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 13
              local.set 2
            end
            local.get 4
            i32.const 1
            i32.sub
            loop  ;; label = @5
              local.get 12
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.get 10
              local.get 0
              i32.load16_u offset=2
              i32.const 4095
              i32.and
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 11
              local.get 0
              i32.load16_u offset=4
              i32.const 4095
              i32.and
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 9
              local.get 0
              i32.load16_u offset=6
              i32.const 4095
              i32.and
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.add
              i32.add
              i32.const 16
              i32.shr_u
              i32.store16
              local.get 0
              i32.const 8
              i32.add
              local.set 0
              local.get 2
              i32.const 1
              i32.add
              local.tee 2
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 4
            i32.const 1
            i32.gt_u
            local.set 0
            local.set 4
            local.get 0
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=28
        local.tee 8
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=352
        i32.load offset=16
        local.tee 9
        i32.const 32768
        i32.add
        local.set 10
        local.get 9
        i32.const 16384
        i32.add
        local.set 11
        local.get 2
        i32.load
        local.set 15
        local.get 8
        i32.const 3
        i32.shl
        local.set 16
        local.get 8
        i32.const 1
        i32.shl
        local.set 17
        local.get 8
        local.get 8
        i32.const 3
        i32.and
        local.tee 0
        i32.const 4
        local.get 0
        select
        i32.sub
        local.tee 13
        i32.const 3
        i32.shl
        local.set 18
        local.get 8
        i32.const 5
        i32.lt_u
        local.set 19
        loop  ;; label = @3
          local.get 15
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 12
          local.get 1
          i32.load
          local.set 0
          i32.const 0
          local.set 2
          block  ;; label = @4
            local.get 19
            br_if 0 (;@4;)
            local.get 0
            i32.const 2
            i32.add
            local.tee 14
            local.get 12
            local.get 17
            i32.add
            i32.lt_u
            local.get 0
            local.get 16
            i32.add
            local.get 12
            i32.gt_u
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 18
            i32.add
            local.set 0
            loop  ;; label = @5
              local.get 12
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.get 11
              local.get 14
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.tee 20
              v128.load align=2
              local.tee 6
              local.get 20
              v128.load offset=16 align=2
              local.tee 7
              i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
              v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
              v128.and
              i32x4.extend_low_i16x8_u
              local.tee 5
              i32x4.extract_lane 3
              i32.const 2
              i32.shl
              i32.add
              local.get 11
              local.get 5
              i32x4.extract_lane 2
              i32.const 2
              i32.shl
              i32.add
              local.get 11
              local.get 5
              i32x4.extract_lane 1
              i32.const 2
              i32.shl
              i32.add
              local.get 11
              local.get 5
              i32x4.extract_lane 0
              i32.const 2
              i32.shl
              i32.add
              v128.load32_zero
              v128.load32_lane 1
              v128.load32_lane 2
              v128.load32_lane 3
              local.get 9
              local.get 6
              local.get 7
              i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
              v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
              v128.and
              i32x4.extend_low_i16x8_u
              local.tee 5
              i32x4.extract_lane 3
              i32.const 2
              i32.shl
              i32.add
              local.get 9
              local.get 5
              i32x4.extract_lane 2
              i32.const 2
              i32.shl
              i32.add
              local.get 9
              local.get 5
              i32x4.extract_lane 1
              i32.const 2
              i32.shl
              i32.add
              local.get 9
              local.get 5
              i32x4.extract_lane 0
              i32.const 2
              i32.shl
              i32.add
              v128.load32_zero
              v128.load32_lane 1
              v128.load32_lane 2
              v128.load32_lane 3
              i32x4.add
              local.get 10
              local.get 6
              local.get 7
              i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
              v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
              v128.and
              i32x4.extend_low_i16x8_u
              local.tee 5
              i32x4.extract_lane 3
              i32.const 2
              i32.shl
              i32.add
              local.get 10
              local.get 5
              i32x4.extract_lane 2
              i32.const 2
              i32.shl
              i32.add
              local.get 10
              local.get 5
              i32x4.extract_lane 1
              i32.const 2
              i32.shl
              i32.add
              local.get 10
              local.get 5
              i32x4.extract_lane 0
              i32.const 2
              i32.shl
              i32.add
              v128.load32_zero
              v128.load32_lane 1
              v128.load32_lane 2
              v128.load32_lane 3
              i32x4.add
              i32.const 16
              i32x4.shr_u
              local.get 5
              i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
              v128.store64_lane align=2 0
              local.get 2
              i32.const 4
              i32.add
              local.tee 2
              local.get 13
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 13
            local.set 2
          end
          local.get 4
          i32.const 1
          i32.sub
          loop  ;; label = @4
            local.get 12
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.get 10
            local.get 0
            i32.load16_u offset=6
            i32.const 4095
            i32.and
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 11
            local.get 0
            i32.load16_u offset=4
            i32.const 4095
            i32.and
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 9
            local.get 0
            i32.load16_u offset=2
            i32.const 4095
            i32.and
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.add
            i32.add
            i32.const 16
            i32.shr_u
            i32.store16
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 4
          i32.const 1
          i32.gt_u
          local.set 0
          local.set 4
          local.get 0
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=352
      i32.load offset=16
      local.tee 9
      i32.const 32768
      i32.add
      local.set 10
      local.get 9
      i32.const 16384
      i32.add
      local.set 11
      local.get 2
      i32.load
      local.set 15
      local.get 8
      i32.const 6
      i32.mul
      local.set 16
      local.get 8
      i32.const 1
      i32.shl
      local.set 17
      local.get 8
      i32.const -4
      i32.and
      local.tee 14
      i32.const 6
      i32.mul
      local.set 18
      local.get 8
      i32.const 4
      i32.lt_u
      local.set 19
      loop  ;; label = @2
        local.get 15
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 12
        local.get 1
        i32.load
        local.set 13
        i32.const 0
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            local.get 19
            if  ;; label = @5
              local.get 13
              local.set 0
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 12
              local.get 13
              local.get 16
              i32.add
              i32.ge_u
              br_if 0 (;@5;)
              local.get 13
              local.get 12
              local.get 17
              i32.add
              i32.ge_u
              br_if 0 (;@5;)
              local.get 13
              local.set 0
              br 1 (;@4;)
            end
            local.get 13
            local.get 18
            i32.add
            local.set 0
            loop  ;; label = @5
              local.get 12
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.get 11
              local.get 13
              local.get 2
              i32.const 6
              i32.mul
              i32.add
              local.tee 20
              v128.load align=2
              local.tee 6
              local.get 20
              v128.load64_zero offset=16 align=2
              local.tee 7
              i8x16.shuffle 2 3 8 9 14 15 20 21 0 1 0 1 0 1 0 1
              v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
              v128.and
              i32x4.extend_low_i16x8_u
              local.tee 5
              i32x4.extract_lane 3
              i32.const 2
              i32.shl
              i32.add
              local.get 11
              local.get 5
              i32x4.extract_lane 2
              i32.const 2
              i32.shl
              i32.add
              local.get 11
              local.get 5
              i32x4.extract_lane 1
              i32.const 2
              i32.shl
              i32.add
              local.get 11
              local.get 5
              i32x4.extract_lane 0
              i32.const 2
              i32.shl
              i32.add
              v128.load32_zero
              v128.load32_lane 1
              v128.load32_lane 2
              v128.load32_lane 3
              local.get 9
              local.get 6
              local.get 7
              i8x16.shuffle 0 1 6 7 12 13 18 19 0 1 0 1 0 1 0 1
              v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
              v128.and
              i32x4.extend_low_i16x8_u
              local.tee 5
              i32x4.extract_lane 3
              i32.const 2
              i32.shl
              i32.add
              local.get 9
              local.get 5
              i32x4.extract_lane 2
              i32.const 2
              i32.shl
              i32.add
              local.get 9
              local.get 5
              i32x4.extract_lane 1
              i32.const 2
              i32.shl
              i32.add
              local.get 9
              local.get 5
              i32x4.extract_lane 0
              i32.const 2
              i32.shl
              i32.add
              v128.load32_zero
              v128.load32_lane 1
              v128.load32_lane 2
              v128.load32_lane 3
              i32x4.add
              local.get 10
              local.get 6
              local.get 7
              i8x16.shuffle 4 5 10 11 16 17 22 23 0 1 0 1 0 1 0 1
              v128.const i32x4 0x0fff0fff 0x0fff0fff 0x0fff0fff 0x0fff0fff
              v128.and
              i32x4.extend_low_i16x8_u
              local.tee 5
              i32x4.extract_lane 3
              i32.const 2
              i32.shl
              i32.add
              local.get 10
              local.get 5
              i32x4.extract_lane 2
              i32.const 2
              i32.shl
              i32.add
              local.get 10
              local.get 5
              i32x4.extract_lane 1
              i32.const 2
              i32.shl
              i32.add
              local.get 10
              local.get 5
              i32x4.extract_lane 0
              i32.const 2
              i32.shl
              i32.add
              v128.load32_zero
              v128.load32_lane 1
              v128.load32_lane 2
              v128.load32_lane 3
              i32x4.add
              i32.const 16
              i32x4.shr_u
              local.get 5
              i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
              v128.store64_lane align=2 0
              local.get 2
              i32.const 4
              i32.add
              local.tee 2
              local.get 14
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 14
            local.tee 2
            local.get 8
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 12
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.get 10
            local.get 0
            i32.load16_u offset=4
            i32.const 4095
            i32.and
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 11
            local.get 0
            i32.load16_u offset=2
            i32.const 4095
            i32.and
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 9
            local.get 0
            i32.load16_u
            i32.const 4095
            i32.and
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.add
            i32.add
            i32.const 16
            i32.shr_u
            i32.store16
            local.get 0
            i32.const 6
            i32.add
            local.set 0
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 4
        i32.const 1
        i32.gt_u
        local.get 4
        i32.const 1
        i32.sub
        local.set 4
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8049
  ;; Public source: pre_process_data | third_party/externals/libjpeg-turbo/src/jcprepct.c | match: exact
  ;; Initial table slot: 4956
  (func $fn_8049 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 7
      local.get 3
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=332
      i32.load offset=20
      local.set 13
      local.get 0
      i32.load offset=340
      local.tee 9
      i32.const 16
      i32.add
      local.set 12
      loop  ;; label = @2
        local.get 5
        i32.load
        local.get 6
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.get 12
        local.get 9
        i32.load offset=60
        local.tee 8
        local.get 0
        i32.load offset=236
        local.get 8
        i32.sub
        local.tee 8
        local.get 3
        local.get 7
        i32.sub
        local.tee 7
        local.get 7
        local.get 8
        i32.gt_u
        select
        local.tee 7
        local.get 0
        i32.load offset=352
        i32.load offset=4
        call_indirect (type 9)
        local.get 2
        local.get 2
        i32.load
        local.get 7
        i32.add
        i32.store
        local.get 9
        local.get 9
        i32.load offset=60
        local.get 7
        i32.add
        local.tee 8
        i32.store offset=60
        local.get 9
        local.get 9
        i32.load offset=56
        local.tee 11
        local.get 7
        i32.sub
        i32.store offset=56
        local.get 0
        i32.load offset=236
        local.set 10
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              local.get 11
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              local.get 10
              i32.ge_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 8
              local.get 9
              local.get 0
              i32.load offset=60
              local.tee 11
              i32.const 0
              i32.gt_s
              if (result i32)  ;; label = @6
                loop  ;; label = @7
                  local.get 9
                  i32.load offset=60
                  local.tee 7
                  local.get 0
                  i32.load offset=236
                  local.tee 14
                  i32.lt_s
                  if  ;; label = @8
                    local.get 12
                    local.get 8
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 10
                    local.get 0
                    i32.load offset=28
                    local.set 11
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 15
                    loop  ;; label = @9
                      local.get 10
                      local.get 15
                      local.get 10
                      local.get 7
                      i32.const 1
                      local.get 11
                      call $fn_1092
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 7
                      local.get 14
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 0
                    i32.load offset=60
                    local.set 11
                  end
                  local.get 8
                  i32.const 1
                  i32.add
                  local.tee 8
                  local.get 11
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.load offset=236
              else
                local.get 10
              end
              i32.store offset=60
              br 1 (;@4;)
            end
            local.get 8
            local.get 10
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 12
          i32.const 0
          local.get 4
          local.get 5
          i32.load
          local.get 0
          i32.load offset=356
          i32.load offset=4
          call_indirect (type 9)
          local.get 9
          i32.const 0
          i32.store offset=60
          local.get 5
          local.get 5
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        block  ;; label = @3
          local.get 9
          i32.load offset=56
          br_if 0 (;@3;)
          local.get 5
          i32.load
          local.get 6
          i32.ge_u
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=60
          local.tee 2
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            i32.const 0
            local.set 1
            i32.const 0
            i32.const 3
            local.get 13
            select
            local.set 3
            local.get 0
            i32.load offset=68
            local.set 8
            loop  ;; label = @5
              local.get 8
              i32.load offset=12
              local.tee 9
              local.get 5
              i32.load
              i32.mul
              local.tee 7
              local.get 6
              local.get 9
              i32.mul
              local.tee 9
              i32.lt_s
              if  ;; label = @6
                local.get 8
                i32.load offset=28
                local.get 3
                i32.shl
                local.set 10
                local.get 4
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 2
                local.get 7
                i32.const 1
                i32.sub
                local.set 12
                loop  ;; label = @7
                  local.get 2
                  local.get 12
                  local.get 2
                  local.get 7
                  i32.const 1
                  local.get 10
                  call $fn_1092
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.load offset=60
                local.set 2
              end
              local.get 8
              i32.const 84
              i32.add
              local.set 8
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 2
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 5
          local.get 6
          i32.store
          return
        end
        local.get 2
        i32.load
        local.tee 7
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8050
  ;; Public source: pre_process_context | third_party/externals/libjpeg-turbo/src/jcprepct.c | match: exact
  ;; Initial table slot: 4955
  (func $fn_8050 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 5
      i32.load
      local.get 6
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=236
      i32.const 3
      i32.mul
      local.set 15
      local.get 0
      i32.load offset=340
      local.tee 8
      i32.const 16
      i32.add
      local.set 12
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load
              local.tee 7
              local.get 3
              i32.lt_u
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                local.get 12
                local.get 8
                i32.load offset=60
                local.tee 9
                local.get 8
                i32.load offset=68
                local.get 9
                i32.sub
                local.tee 9
                local.get 3
                local.get 7
                i32.sub
                local.tee 7
                local.get 7
                local.get 9
                i32.gt_u
                select
                local.tee 11
                local.get 0
                i32.load offset=352
                i32.load offset=4
                call_indirect (type 9)
                block  ;; label = @7
                  local.get 8
                  i32.load offset=56
                  local.get 0
                  i32.load offset=32
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=60
                  local.tee 7
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 10
                  local.get 0
                  i32.load offset=236
                  local.tee 9
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 9
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 12
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 13
                      i32.const 1
                      local.set 7
                      loop  ;; label = @10
                        local.get 13
                        i32.load
                        local.tee 9
                        i32.const 0
                        local.get 9
                        i32.const 0
                        local.get 7
                        i32.sub
                        i32.const 1
                        local.get 0
                        i32.load offset=28
                        call $fn_1092
                        local.get 7
                        local.get 0
                        i32.load offset=236
                        local.tee 9
                        i32.lt_s
                        local.get 7
                        i32.const 1
                        i32.add
                        local.set 7
                        br_if 0 (;@10;)
                      end
                      local.get 0
                      i32.load offset=60
                      local.set 7
                    end
                    local.get 10
                    i32.const 1
                    i32.add
                    local.tee 10
                    local.get 7
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                local.get 2
                i32.load
                local.get 11
                i32.add
                i32.store
                local.get 8
                local.get 8
                i32.load offset=60
                local.get 11
                i32.add
                local.tee 10
                i32.store offset=60
                local.get 8
                local.get 8
                i32.load offset=56
                local.get 11
                i32.sub
                i32.store offset=56
                local.get 8
                i32.load offset=68
                local.set 9
                br 1 (;@5;)
              end
              local.get 8
              i32.load offset=56
              br_if 4 (;@1;)
              local.get 8
              i32.load offset=60
              local.tee 10
              local.get 8
              i32.load offset=68
              local.tee 9
              i32.ge_s
              br_if 0 (;@5;)
              i32.const 0
              local.set 11
              local.get 8
              local.get 0
              i32.load offset=60
              local.tee 10
              i32.const 0
              i32.gt_s
              if (result i32)  ;; label = @6
                loop  ;; label = @7
                  local.get 8
                  i32.load offset=60
                  local.tee 7
                  local.get 8
                  i32.load offset=68
                  local.tee 13
                  i32.lt_s
                  if  ;; label = @8
                    local.get 12
                    local.get 11
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 9
                    local.get 0
                    i32.load offset=28
                    local.set 10
                    local.get 7
                    i32.const 1
                    i32.sub
                    local.set 14
                    loop  ;; label = @9
                      local.get 9
                      local.get 14
                      local.get 9
                      local.get 7
                      i32.const 1
                      local.get 10
                      call $fn_1092
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 7
                      local.get 13
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 0
                    i32.load offset=60
                    local.set 10
                  end
                  local.get 11
                  i32.const 1
                  i32.add
                  local.tee 11
                  local.get 10
                  i32.lt_s
                  br_if 0 (;@7;)
                end
                local.get 8
                i32.load offset=68
              else
                local.get 9
              end
              i32.store offset=60
              local.get 5
              i32.load
              local.set 7
              br 1 (;@4;)
            end
            local.get 5
            i32.load
            local.tee 7
            local.get 9
            local.get 10
            i32.ne
            br_if 1 (;@3;)
            drop
          end
          local.get 0
          local.get 12
          local.get 8
          i32.load offset=64
          local.get 4
          local.get 7
          local.get 0
          i32.load offset=356
          i32.load offset=4
          call_indirect (type 9)
          local.get 5
          local.get 5
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 8
          local.get 0
          i32.load offset=236
          local.tee 9
          local.get 8
          i32.load offset=64
          i32.add
          local.tee 7
          i32.const 0
          local.get 7
          local.get 15
          i32.lt_s
          select
          i32.store offset=64
          local.get 8
          local.get 15
          local.get 8
          i32.load offset=60
          local.tee 7
          i32.le_s
          if (result i32)  ;; label = @4
            local.get 8
            i32.const 0
            i32.store offset=60
            i32.const 0
          else
            local.get 7
          end
          local.get 9
          i32.add
          i32.store offset=68
          local.get 5
          i32.load
        end
        local.get 6
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8051
  ;; Public source: int_downsample | third_party/externals/libjpeg-turbo/src/jcsample.c | match: exact
  ;; Initial table slot: 4953
  (func $fn_8051 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=236
    local.tee 4
    local.get 1
    i32.load offset=12
    local.tee 8
    i32.div_s
    local.tee 16
    local.get 0
    i32.load offset=232
    local.get 1
    i32.load offset=8
    i32.div_s
    local.tee 9
    i32.mul
    local.tee 17
    i32.const 2
    i32.div_s
    local.set 18
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 10
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 9
      local.get 10
      i32.mul
      local.get 0
      i32.load offset=28
      local.tee 5
      i32.sub
      local.tee 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 8
      i32.const 0
      local.set 0
      local.get 4
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.set 13
        local.get 2
        i32.const 8
        i32.add
        local.set 15
        local.get 2
        i32.const 4
        i32.add
        local.set 19
        local.get 4
        i32.const 2147483644
        i32.and
        local.set 20
        loop  ;; label = @3
          local.get 0
          i32.const 2
          i32.shl
          local.set 7
          local.get 6
          i32.eqz
          local.tee 11
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 7
            i32.add
            i32.load
            local.get 5
            i32.add
            local.tee 14
            local.get 14
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 6
            memory.fill
          end
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.get 19
            i32.add
            i32.load
            local.get 5
            i32.add
            local.tee 14
            local.get 14
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 6
            memory.fill
          end
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.get 15
            i32.add
            i32.load
            local.get 5
            i32.add
            local.tee 14
            local.get 14
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 6
            memory.fill
          end
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.get 13
            i32.add
            i32.load
            local.get 5
            i32.add
            local.tee 7
            local.get 7
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 6
            memory.fill
          end
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 12
          i32.const 4
          i32.add
          local.tee 12
          local.get 20
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 3
      i32.and
      local.tee 4
      if  ;; label = @2
        loop  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 2
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 5
            i32.add
            local.tee 7
            local.get 7
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 6
            memory.fill
          end
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.load offset=12
      local.set 8
    end
    block  ;; label = @1
      local.get 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 16
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 9
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 9
          i32.const 2147483644
          i32.and
          local.set 6
          i32.const 0
          local.set 7
          local.get 9
          i32.const 4
          i32.lt_u
          local.set 19
          i32.const 0
          local.set 11
          loop  ;; label = @4
            local.get 2
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            local.set 20
            local.get 3
            local.get 11
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 12
            i32.const 0
            local.set 8
            i32.const 0
            local.set 15
            loop  ;; label = @5
              i32.const 0
              local.set 4
              i32.const 0
              local.set 13
              loop  ;; label = @6
                local.get 20
                local.get 13
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 8
                i32.add
                local.set 5
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 19
                    if  ;; label = @9
                      local.get 5
                      local.set 0
                      i32.const 0
                      local.set 5
                      br 1 (;@8;)
                    end
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    local.get 4
                    i32x4.replace_lane 0
                    local.set 21
                    local.get 5
                    local.get 6
                    i32.add
                    local.set 0
                    i32.const 0
                    local.set 4
                    loop  ;; label = @9
                      local.get 21
                      local.get 4
                      local.get 5
                      i32.add
                      v128.load32_zero align=1
                      i16x8.extend_low_i8x16_u
                      i32x4.extend_low_i16x8_u
                      i32x4.add
                      local.set 21
                      local.get 4
                      i32.const 4
                      i32.add
                      local.tee 4
                      local.get 6
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 21
                    local.get 21
                    local.get 21
                    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                    i32x4.add
                    local.tee 21
                    local.get 21
                    local.get 21
                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                    i32x4.add
                    i32x4.extract_lane 0
                    local.set 4
                    local.get 6
                    local.set 5
                    local.get 6
                    local.get 9
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 4
                    local.get 0
                    i32.load8_u
                    i32.add
                    local.set 4
                    local.get 0
                    i32.const 1
                    i32.add
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 13
                i32.const 1
                i32.add
                local.tee 13
                local.get 16
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 12
              local.get 4
              local.get 18
              i32.add
              local.get 17
              i32.div_s
              i32.store8
              local.get 8
              local.get 9
              i32.add
              local.set 8
              local.get 12
              i32.const 1
              i32.add
              local.set 12
              local.get 15
              i32.const 1
              i32.add
              local.tee 15
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 7
            local.get 16
            i32.add
            local.set 7
            local.get 11
            i32.const 1
            i32.add
            local.tee 11
            local.get 1
            i32.load offset=12
            i32.lt_s
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 18
        local.get 17
        i32.div_s
        local.set 2
        i32.const 0
        local.set 0
        loop  ;; label = @3
          local.get 10
          if  ;; label = @4
            local.get 3
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 2
            local.get 10
            memory.fill
          end
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 1
          i32.load offset=12
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 18
      local.get 17
      i32.div_s
      local.set 2
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 10
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 2
          local.get 10
          memory.fill
        end
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 1
        i32.load offset=12
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8052
  ;; Public source: h2v2_downsample | third_party/externals/libjpeg-turbo/src/jcsample.c | match: exact
  ;; Initial table slot: 4952
  (func $fn_8052 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 9
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 10
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 9
      i32.const 1
      i32.shl
      local.get 0
      i32.load offset=28
      local.tee 5
      i32.sub
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 0
      local.get 10
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.set 13
        local.get 2
        i32.const 8
        i32.add
        local.set 14
        local.get 2
        i32.const 4
        i32.add
        local.set 15
        local.get 10
        i32.const 2147483644
        i32.and
        local.set 16
        loop  ;; label = @3
          local.get 0
          i32.const 2
          i32.shl
          local.set 6
          local.get 4
          i32.eqz
          local.tee 11
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 6
            i32.add
            i32.load
            local.get 5
            i32.add
            local.tee 12
            local.get 12
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 15
            i32.add
            i32.load
            local.get 5
            i32.add
            local.tee 12
            local.get 12
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 14
            i32.add
            i32.load
            local.get 5
            i32.add
            local.tee 12
            local.get 12
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 13
            i32.add
            i32.load
            local.get 5
            i32.add
            local.tee 6
            local.get 6
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 7
          i32.const 4
          i32.add
          local.tee 7
          local.get 16
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 10
      i32.const 3
      i32.and
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 5
          i32.add
          local.tee 6
          local.get 6
          i32.const 1
          i32.sub
          i32.load8_u
          local.get 4
          memory.fill
        end
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 9
      i32.const -2
      i32.and
      local.set 10
      local.get 9
      i32.const 1
      i32.and
      local.set 11
      i32.const 0
      local.set 8
      i32.const 0
      local.set 7
      loop  ;; label = @2
        local.get 2
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        local.tee 4
        i32.load offset=4
        local.set 0
        local.get 4
        i32.load
        local.set 4
        local.get 3
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 5
        i32.const 0
        local.set 6
        local.get 9
        i32.const 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 0
            i32.load8_u offset=1
            local.get 0
            i32.load8_u
            local.get 4
            i32.load8_u
            local.get 4
            i32.load8_u offset=1
            i32.add
            i32.add
            i32.add
            i32.const 1
            i32.add
            i32.const 2
            i32.shr_u
            i32.store8
            local.get 5
            local.get 0
            i32.load8_u offset=3
            local.get 0
            i32.load8_u offset=2
            local.get 4
            i32.load8_u offset=2
            local.get 4
            i32.load8_u offset=3
            i32.add
            i32.add
            i32.add
            i32.const 2
            i32.add
            i32.const 2
            i32.shr_u
            i32.store8 offset=1
            local.get 0
            i32.const 4
            i32.add
            local.set 0
            local.get 4
            i32.const 4
            i32.add
            local.set 4
            local.get 5
            i32.const 2
            i32.add
            local.set 5
            local.get 6
            i32.const 2
            i32.add
            local.tee 6
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 11
        if  ;; label = @3
          local.get 5
          local.get 0
          i32.load8_u offset=1
          local.get 0
          i32.load8_u
          local.get 4
          i32.load8_u
          local.get 4
          i32.load8_u offset=1
          i32.add
          i32.add
          i32.add
          i32.const 1
          i32.add
          i32.const 2
          i32.shr_u
          i32.store8
        end
        local.get 8
        i32.const 2
        i32.add
        local.set 8
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 1
        i32.load offset=12
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8053
  ;; Initial table slot: 4951
  (func $fn_8053 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 11
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 6
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      local.get 11
      i32.const 1
      i32.shl
      local.get 0
      i32.load offset=28
      local.tee 7
      i32.sub
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.sub
      local.set 8
      local.get 6
      i32.const 2
      i32.add
      local.tee 10
      i32.const 3
      i32.and
      local.set 12
      local.get 6
      i32.const 1
      i32.add
      i32.const 3
      i32.ge_u
      if  ;; label = @2
        local.get 8
        i32.const 12
        i32.add
        local.set 14
        local.get 8
        i32.const 8
        i32.add
        local.set 16
        local.get 10
        i32.const -4
        i32.and
        local.set 17
        loop  ;; label = @3
          local.get 4
          i32.const 2
          i32.shl
          local.set 6
          local.get 5
          i32.eqz
          local.tee 10
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 8
            i32.add
            i32.load
            local.get 7
            i32.add
            local.tee 15
            local.get 15
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 5
            memory.fill
          end
          local.get 10
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 6
            i32.add
            i32.load
            local.get 7
            i32.add
            local.tee 15
            local.get 15
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 5
            memory.fill
          end
          local.get 10
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 16
            i32.add
            i32.load
            local.get 7
            i32.add
            local.tee 15
            local.get 15
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 5
            memory.fill
          end
          local.get 10
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 14
            i32.add
            i32.load
            local.get 7
            i32.add
            local.tee 6
            local.get 6
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 5
            memory.fill
          end
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 13
          i32.const 4
          i32.add
          local.tee 13
          local.get 17
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 12
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 8
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 7
          i32.add
          local.tee 6
          local.get 6
          i32.const 1
          i32.sub
          i32.load8_u
          local.get 5
          memory.fill
        end
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        local.get 9
        i32.const 1
        i32.add
        local.tee 9
        local.get 12
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=12
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=192
      local.tee 0
      i32.const 4
      i32.shl
      local.set 10
      local.get 0
      i32.const -80
      i32.mul
      i32.const 16384
      i32.add
      local.set 12
      local.get 11
      i32.const 2
      i32.sub
      local.set 0
      i32.const 0
      local.set 11
      i32.const 0
      local.set 13
      loop  ;; label = @2
        local.get 3
        local.get 13
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 6
        local.get 2
        local.get 11
        i32.const 2
        i32.shl
        i32.add
        local.tee 4
        i32.load offset=4
        local.tee 9
        i32.load8_u
        local.get 4
        i32.load
        local.tee 5
        i32.load8_u
        i32.add
        local.tee 14
        local.get 5
        i32.load8_u offset=1
        i32.add
        local.get 9
        i32.load8_u offset=1
        i32.add
        local.get 12
        i32.mul
        local.get 2
        local.get 11
        i32.const 2
        i32.add
        local.tee 11
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 7
        i32.load8_u
        local.tee 16
        local.get 4
        i32.const 4
        i32.sub
        i32.load
        local.tee 8
        i32.load8_u
        local.tee 4
        i32.add
        local.get 8
        i32.load8_u offset=2
        i32.add
        local.get 7
        i32.load8_u offset=2
        i32.add
        local.get 9
        i32.load8_u offset=2
        local.get 5
        i32.load8_u offset=2
        local.get 7
        i32.load8_u offset=1
        local.get 8
        i32.load8_u offset=1
        local.get 4
        local.get 14
        i32.add
        i32.add
        local.get 16
        i32.add
        i32.add
        i32.add
        i32.add
        i32.const 1
        i32.shl
        i32.add
        local.get 10
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 6
        i32.const 1
        i32.add
        local.set 6
        local.get 9
        i32.const 2
        i32.add
        local.set 4
        local.get 5
        i32.const 2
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
        local.get 0
        local.tee 9
        if  ;; label = @3
          loop  ;; label = @4
            local.get 6
            local.get 4
            i32.load8_u offset=1
            local.get 4
            i32.load8_u
            local.get 5
            i32.load8_u offset=1
            local.get 5
            i32.load8_u
            i32.add
            i32.add
            i32.add
            local.get 12
            i32.mul
            local.get 7
            i32.load8_u offset=2
            local.get 7
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 8
            i32.load8_u offset=2
            local.get 8
            i32.const 1
            i32.sub
            i32.load8_u
            i32.add
            local.get 4
            i32.load8_u offset=2
            local.get 4
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 5
            i32.load8_u offset=2
            local.get 5
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 7
            i32.load8_u offset=1
            local.get 7
            i32.load8_u
            local.get 8
            i32.load8_u offset=1
            local.get 8
            i32.load8_u
            i32.add
            i32.add
            i32.add
            i32.add
            i32.add
            i32.add
            i32.add
            i32.const 1
            i32.shl
            i32.add
            i32.add
            i32.add
            local.get 10
            i32.mul
            i32.add
            i32.const 32768
            i32.add
            i32.const 16
            i32.shr_u
            i32.store8
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 7
            i32.const 2
            i32.add
            local.set 7
            local.get 8
            i32.const 2
            i32.add
            local.set 8
            local.get 4
            i32.const 2
            i32.add
            local.set 4
            local.get 5
            i32.const 2
            i32.add
            local.set 5
            local.get 9
            i32.const 1
            i32.sub
            local.tee 9
            br_if 0 (;@4;)
          end
        end
        local.get 6
        local.get 4
        i32.load8_u
        local.get 4
        i32.load8_u offset=1
        local.get 5
        i32.load8_u offset=1
        i32.add
        local.tee 9
        local.get 5
        i32.load8_u
        i32.add
        i32.add
        local.get 12
        i32.mul
        local.get 7
        i32.const 1
        i32.sub
        i32.load8_u
        local.get 8
        i32.const 1
        i32.sub
        i32.load8_u
        local.get 7
        i32.load8_u offset=1
        local.tee 6
        local.get 8
        i32.load8_u offset=1
        local.tee 14
        i32.add
        i32.add
        i32.add
        local.get 4
        i32.const 1
        i32.sub
        i32.load8_u
        local.get 5
        i32.const 1
        i32.sub
        i32.load8_u
        local.get 7
        i32.load8_u
        local.get 9
        local.get 8
        i32.load8_u
        i32.add
        local.get 14
        i32.add
        i32.add
        local.get 6
        i32.add
        i32.add
        i32.add
        i32.const 1
        i32.shl
        i32.add
        local.get 10
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 13
        i32.const 1
        i32.add
        local.tee 13
        local.get 1
        i32.load offset=12
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8054
  ;; Public source: h2v1_downsample | third_party/externals/libjpeg-turbo/src/jcsample.c | match: exact
  ;; Initial table slot: 4950
  (func $fn_8054 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 8
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.const 1
      i32.shl
      local.get 0
      i32.load offset=28
      local.tee 6
      i32.sub
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 0
      local.get 7
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 2
        i32.const 12
        i32.add
        local.set 13
        local.get 2
        i32.const 8
        i32.add
        local.set 14
        local.get 2
        i32.const 4
        i32.add
        local.set 15
        local.get 7
        i32.const 2147483644
        i32.and
        local.set 16
        loop  ;; label = @3
          local.get 0
          i32.const 2
          i32.shl
          local.set 5
          local.get 4
          i32.eqz
          local.tee 9
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 5
            i32.add
            i32.load
            local.get 6
            i32.add
            local.tee 10
            local.get 10
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 9
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 15
            i32.add
            i32.load
            local.get 6
            i32.add
            local.tee 10
            local.get 10
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 9
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 14
            i32.add
            i32.load
            local.get 6
            i32.add
            local.tee 10
            local.get 10
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 9
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 13
            i32.add
            i32.load
            local.get 6
            i32.add
            local.tee 5
            local.get 5
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 12
          i32.const 4
          i32.add
          local.tee 12
          local.get 16
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 3
      i32.and
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 6
          i32.add
          local.tee 7
          local.get 7
          i32.const 1
          i32.sub
          i32.load8_u
          local.get 4
          memory.fill
        end
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 5
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const -2
      i32.and
      local.set 7
      local.get 8
      i32.const 1
      i32.and
      local.set 9
      i32.const 0
      local.set 6
      loop  ;; label = @2
        local.get 2
        local.get 6
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        i32.load
        local.set 0
        local.get 3
        local.get 4
        i32.add
        i32.load
        local.set 4
        i32.const 0
        local.set 5
        local.get 8
        i32.const 1
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 0
            i32.load8_u
            local.get 0
            i32.load8_u offset=1
            i32.add
            i32.const 1
            i32.shr_u
            i32.store8
            local.get 4
            local.get 0
            i32.load8_u offset=2
            local.get 0
            i32.load8_u offset=3
            i32.add
            i32.const 1
            i32.add
            i32.const 1
            i32.shr_u
            i32.store8 offset=1
            local.get 0
            i32.const 4
            i32.add
            local.set 0
            local.get 4
            i32.const 2
            i32.add
            local.set 4
            local.get 5
            i32.const 2
            i32.add
            local.tee 5
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 9
        if  ;; label = @3
          local.get 4
          local.get 0
          i32.load8_u
          local.get 0
          i32.load8_u offset=1
          i32.add
          i32.const 1
          i32.shr_u
          i32.store8
        end
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 1
        i32.load offset=12
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8055
  ;; Public source: portable::overlay(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 280
  (func $fn_8055 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.tee 13
    f32x4.mul
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 11
    f32x4.sub
    local.tee 14
    f32x4.mul
    f32x4.add
    local.get 4
    local.get 8
    f32x4.mul
    local.tee 12
    local.get 12
    f32x4.add
    local.get 7
    local.get 11
    f32x4.mul
    local.tee 12
    local.get 7
    local.get 4
    f32x4.sub
    local.get 11
    local.get 8
    f32x4.sub
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.sub
    local.get 8
    local.get 8
    f32x4.add
    local.get 11
    f32x4.le
    v128.bitselect
    f32x4.add
    local.get 13
    local.get 9
    f32x4.mul
    local.get 5
    local.get 14
    f32x4.mul
    f32x4.add
    local.get 5
    local.get 9
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    local.get 12
    local.get 7
    local.get 5
    f32x4.sub
    local.get 11
    local.get 9
    f32x4.sub
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.sub
    local.get 9
    local.get 9
    f32x4.add
    local.get 11
    f32x4.le
    v128.bitselect
    f32x4.add
    local.get 13
    local.get 10
    f32x4.mul
    local.get 6
    local.get 14
    f32x4.mul
    f32x4.add
    local.get 6
    local.get 10
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    local.get 12
    local.get 7
    local.get 6
    f32x4.sub
    local.get 11
    local.get 10
    f32x4.sub
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.sub
    local.get 10
    local.get 10
    f32x4.add
    local.get 11
    f32x4.le
    v128.bitselect
    f32x4.add
    local.get 7
    local.get 13
    local.get 11
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8056
  ;; Public source: fullsize_downsample | third_party/externals/libjpeg-turbo/src/jcsample.c | match: exact
  ;; Initial table slot: 4949
  (func $fn_8056 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=332
    i32.load offset=20
    local.set 4
    local.get 2
    i32.const 0
    local.get 3
    i32.const 0
    local.get 0
    i32.load offset=236
    local.get 0
    i32.load offset=28
    call $fn_1092
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=28
      i32.const 0
      i32.const 3
      local.get 4
      select
      i32.shl
      local.get 0
      i32.load offset=28
      local.tee 2
      i32.sub
      local.tee 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 0
      local.get 5
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 3
        i32.const 12
        i32.add
        local.set 10
        local.get 3
        i32.const 8
        i32.add
        local.set 11
        local.get 3
        i32.const 4
        i32.add
        local.set 12
        local.get 5
        i32.const 2147483644
        i32.and
        local.set 13
        loop  ;; label = @3
          local.get 0
          i32.const 2
          i32.shl
          local.set 4
          local.get 1
          i32.eqz
          local.tee 7
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.add
            i32.load
            local.get 2
            i32.add
            local.tee 6
            local.get 6
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 1
            memory.fill
          end
          local.get 7
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 12
            i32.add
            i32.load
            local.get 2
            i32.add
            local.tee 6
            local.get 6
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 1
            memory.fill
          end
          local.get 7
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 11
            i32.add
            i32.load
            local.get 2
            i32.add
            local.tee 6
            local.get 6
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 1
            memory.fill
          end
          local.get 7
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 10
            i32.add
            i32.load
            local.get 2
            i32.add
            local.tee 4
            local.get 4
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 1
            memory.fill
          end
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 9
          i32.const 4
          i32.add
          local.tee 9
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 3
      i32.and
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 2
          i32.add
          local.tee 5
          local.get 5
          i32.const 1
          i32.sub
          i32.load8_u
          local.get 1
          memory.fill
        end
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8057
  ;; Initial table slot: 4948
  (func $fn_8057 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 1
    i32.load offset=28
    i32.const 0
    i32.const 3
    local.get 0
    i32.load offset=332
    i32.load offset=20
    select
    i32.shl
    local.set 18
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 6
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      local.get 18
      local.get 0
      i32.load offset=28
      local.tee 9
      i32.sub
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.sub
      local.set 7
      local.get 6
      i32.const 2
      i32.add
      local.tee 10
      i32.const 3
      i32.and
      local.set 14
      local.get 6
      i32.const 1
      i32.add
      i32.const 3
      i32.ge_u
      if  ;; label = @2
        local.get 7
        i32.const 12
        i32.add
        local.set 15
        local.get 7
        i32.const 8
        i32.add
        local.set 16
        local.get 10
        i32.const -4
        i32.and
        local.set 17
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 5
          i32.const 2
          i32.shl
          local.set 10
          local.get 4
          i32.eqz
          local.tee 11
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.get 10
            i32.add
            i32.load
            local.get 9
            i32.add
            local.tee 12
            local.get 12
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 10
            i32.add
            i32.load
            local.get 9
            i32.add
            local.tee 12
            local.get 12
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 10
            local.get 16
            i32.add
            i32.load
            local.get 9
            i32.add
            local.tee 12
            local.get 12
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 11
          i32.eqz
          if  ;; label = @4
            local.get 10
            local.get 15
            i32.add
            i32.load
            local.get 9
            i32.add
            local.tee 10
            local.get 10
            i32.const 1
            i32.sub
            i32.load8_u
            local.get 4
            memory.fill
          end
          local.get 5
          i32.const 4
          i32.add
          local.set 5
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 17
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 14
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 7
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 9
          i32.add
          local.tee 6
          local.get 6
          i32.const 1
          i32.sub
          i32.load8_u
          local.get 4
          memory.fill
        end
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 14
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=192
      local.tee 0
      i32.const 6
      i32.shl
      local.set 11
      i32.const 65536
      local.get 0
      i32.const 9
      i32.shl
      i32.sub
      local.set 14
      local.get 18
      i32.const 2
      i32.sub
      local.tee 9
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 3
          local.get 5
          i32.const 2
          i32.shl
          local.tee 0
          i32.add
          i32.load
          local.tee 6
          local.get 14
          local.get 0
          local.get 2
          i32.add
          local.tee 8
          i32.load
          local.tee 0
          i32.load8_u
          local.tee 4
          i32.mul
          local.get 4
          local.get 2
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 4
          i32.load8_u
          local.get 8
          i32.const 4
          i32.sub
          i32.load
          local.tee 8
          i32.load8_u
          i32.add
          local.tee 9
          i32.add
          local.tee 7
          local.get 9
          i32.add
          local.get 0
          i32.load8_u offset=1
          local.get 4
          i32.load8_u offset=1
          local.get 8
          i32.load8_u offset=1
          i32.add
          i32.add
          local.tee 8
          i32.add
          local.get 11
          i32.mul
          i32.add
          i32.const 32768
          i32.add
          i32.const 16
          i32.shr_u
          i32.store8
          local.get 6
          local.get 14
          local.get 0
          i32.load8_u offset=1
          local.tee 0
          i32.mul
          local.get 8
          i32.const 1
          i32.shl
          local.get 7
          i32.add
          local.get 0
          i32.sub
          local.get 11
          i32.mul
          i32.add
          i32.const 32768
          i32.add
          i32.const 16
          i32.shr_u
          i32.store8 offset=1
          local.get 5
          local.get 1
          i32.load offset=12
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 9
      i32.const 15
      i32.and
      local.set 10
      local.get 9
      i32.const -16
      i32.and
      local.set 15
      local.get 11
      i32x4.splat
      local.set 24
      local.get 14
      i32x4.splat
      local.set 25
      i32.const 0
      local.set 12
      loop  ;; label = @2
        local.get 3
        local.get 12
        i32.const 2
        i32.shl
        local.tee 0
        i32.add
        i32.load
        local.tee 19
        local.get 14
        local.get 0
        local.get 2
        i32.add
        local.tee 0
        i32.load
        local.tee 13
        i32.load8_u
        local.tee 6
        i32.mul
        local.get 2
        local.get 12
        i32.const 1
        i32.add
        local.tee 12
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 5
        i32.load8_u
        local.get 0
        i32.const 4
        i32.sub
        i32.load
        local.tee 7
        i32.load8_u
        i32.add
        local.tee 0
        local.get 6
        i32.add
        local.tee 8
        local.get 0
        i32.add
        local.get 13
        i32.load8_u offset=1
        local.get 5
        i32.load8_u offset=1
        local.get 7
        i32.load8_u offset=1
        i32.add
        i32.add
        local.tee 4
        i32.add
        local.get 11
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 19
        i32.const 1
        i32.add
        local.set 0
        local.get 13
        i32.const 1
        i32.add
        local.set 6
        local.get 5
        i32.const 1
        i32.add
        local.set 16
        local.get 7
        i32.const 1
        i32.add
        local.set 17
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.const 16
              i32.lt_u
              br_if 0 (;@5;)
              local.get 0
              local.get 13
              local.get 18
              i32.add
              i32.lt_u
              local.get 6
              local.get 18
              local.get 19
              i32.add
              i32.const 1
              i32.sub
              local.tee 13
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 0
              local.get 7
              local.get 18
              i32.add
              i32.lt_u
              local.get 7
              i32.const 2
              i32.add
              local.get 13
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 0
              local.get 5
              local.get 18
              i32.add
              i32.lt_u
              local.get 5
              i32.const 2
              i32.add
              local.get 13
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 16
              i32.const 1
              i32.add
              local.set 13
              local.get 17
              i32.const 1
              i32.add
              local.set 19
              local.get 6
              local.get 15
              i32.add
              local.set 5
              local.get 15
              local.get 17
              i32.add
              local.set 17
              local.get 15
              local.get 16
              i32.add
              local.set 16
              local.get 0
              local.get 15
              i32.add
              local.set 7
              local.get 4
              i32x4.splat
              local.set 21
              local.get 8
              i32x4.splat
              local.set 20
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 0
                local.get 4
                i32.add
                local.get 25
                local.get 4
                local.get 6
                i32.add
                local.tee 8
                v128.load align=1
                local.tee 22
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                local.tee 23
                i32x4.mul
                local.get 20
                local.get 21
                i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
                local.get 4
                local.get 13
                i32.add
                v128.load align=1
                local.tee 26
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                local.get 4
                local.get 19
                i32.add
                v128.load align=1
                local.tee 27
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.get 8
                v128.load offset=1 align=1
                local.tee 28
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.tee 20
                i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                local.get 21
                local.get 20
                i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
                i32x4.add
                local.get 23
                i32x4.sub
                local.get 20
                i32x4.add
                local.get 24
                i32x4.mul
                i32x4.add
                v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
                i32x4.add
                i32.const 16
                i32x4.shr_u
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                v128.and
                local.get 25
                local.get 22
                local.get 20
                i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                local.tee 23
                i32x4.mul
                local.get 20
                local.get 26
                local.get 20
                i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                local.get 27
                local.get 20
                i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.get 28
                local.get 20
                i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.tee 21
                i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
                local.get 20
                local.get 21
                i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
                i32x4.add
                local.get 23
                i32x4.sub
                local.get 21
                i32x4.add
                local.get 24
                i32x4.mul
                i32x4.add
                v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
                i32x4.add
                i32.const 16
                i32x4.shr_u
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                v128.and
                i16x8.narrow_i32x4_u
                local.get 25
                local.get 22
                local.get 20
                i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                local.tee 23
                i32x4.mul
                local.get 21
                local.get 26
                local.get 20
                i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                local.get 27
                local.get 20
                i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.get 28
                local.get 20
                i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.tee 20
                i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
                local.get 21
                local.get 20
                i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
                i32x4.add
                local.get 23
                i32x4.sub
                local.get 20
                i32x4.add
                local.get 24
                i32x4.mul
                i32x4.add
                v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
                i32x4.add
                i32.const 16
                i32x4.shr_u
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                v128.and
                local.get 25
                local.get 22
                local.get 20
                i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                local.tee 22
                i32x4.mul
                local.get 20
                local.get 26
                local.get 20
                i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                local.get 27
                local.get 20
                i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.get 28
                local.get 20
                i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                i32x4.add
                local.tee 21
                i8x16.shuffle 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
                local.get 20
                local.get 21
                i8x16.shuffle 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
                local.tee 20
                i32x4.add
                local.get 22
                i32x4.sub
                local.get 21
                i32x4.add
                local.get 24
                i32x4.mul
                i32x4.add
                v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
                i32x4.add
                i32.const 16
                i32x4.shr_u
                v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
                v128.and
                i16x8.narrow_i32x4_u
                i8x16.narrow_i16x8_u
                v128.store align=1
                local.get 4
                i32.const 16
                i32.add
                local.tee 4
                local.get 15
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 21
              i32x4.extract_lane 3
              local.set 4
              local.get 21
              i32x4.extract_lane 2
              local.set 6
              local.get 9
              local.get 15
              i32.eq
              br_if 2 (;@3;)
              local.get 6
              local.set 8
              local.get 10
              br 1 (;@4;)
            end
            local.get 0
            local.set 7
            local.get 6
            local.set 5
            local.get 9
          end
          local.set 0
          loop  ;; label = @4
            local.get 7
            local.get 14
            local.get 5
            i32.load8_u
            local.tee 13
            i32.mul
            local.get 8
            local.get 4
            local.tee 6
            i32.add
            local.get 13
            i32.sub
            local.get 5
            i32.load8_u offset=1
            local.get 16
            i32.load8_u offset=1
            local.get 17
            i32.load8_u offset=1
            i32.add
            i32.add
            local.tee 4
            i32.add
            local.get 11
            i32.mul
            i32.add
            i32.const 32768
            i32.add
            i32.const 16
            i32.shr_u
            i32.store8
            local.get 7
            i32.const 1
            i32.add
            local.set 7
            local.get 16
            i32.const 1
            i32.add
            local.set 16
            local.get 17
            i32.const 1
            i32.add
            local.set 17
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 6
            local.set 8
            local.get 0
            i32.const 1
            i32.sub
            local.tee 0
            br_if 0 (;@4;)
          end
        end
        local.get 7
        local.get 14
        local.get 5
        i32.load8_u
        local.tee 0
        i32.mul
        local.get 4
        i32.const 1
        i32.shl
        local.get 6
        i32.add
        local.get 0
        i32.sub
        local.get 11
        i32.mul
        i32.add
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        i32.store8
        local.get 12
        local.get 1
        i32.load offset=12
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8058
  ;; Public source: cmyk_ycck_convert | third_party/externals/libjpeg-turbo/src/jccolor.c | match: exact
  ;; Initial table slot: 4945
  (func $fn_8058 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=352
      i32.load offset=16
      local.set 9
      loop  ;; label = @2
        local.get 4
        i32.const 1
        i32.sub
        local.get 3
        i32.const 2
        i32.shl
        local.tee 0
        local.get 2
        i32.load offset=12
        i32.add
        i32.load
        local.set 12
        local.get 2
        i32.load offset=8
        local.get 0
        i32.add
        i32.load
        local.set 13
        local.get 2
        i32.load offset=4
        local.get 0
        i32.add
        i32.load
        local.set 14
        local.get 2
        i32.load
        local.get 0
        i32.add
        i32.load
        local.set 15
        local.get 1
        i32.load
        local.set 0
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 0
          i32.load8_u offset=2
          local.set 6
          local.get 0
          i32.load8_u offset=1
          local.set 7
          local.get 0
          i32.load8_u
          local.set 8
          local.get 5
          local.get 12
          i32.add
          local.get 0
          i32.load8_u offset=3
          i32.store8
          local.get 5
          local.get 15
          i32.add
          local.get 9
          local.get 6
          i32.const 255
          i32.xor
          i32.const 2
          i32.shl
          i32.add
          local.tee 6
          i32.load offset=2048
          local.get 9
          local.get 7
          i32.const 255
          i32.xor
          i32.const 2
          i32.shl
          i32.add
          local.tee 7
          i32.load offset=1024
          local.get 9
          local.get 8
          i32.const 255
          i32.xor
          i32.const 2
          i32.shl
          i32.add
          local.tee 8
          i32.load
          i32.add
          i32.add
          i32.const 16
          i32.shr_u
          i32.store8
          local.get 5
          local.get 14
          i32.add
          local.get 6
          i32.load offset=5120
          local.get 7
          i32.load offset=4096
          local.get 8
          i32.load offset=3072
          i32.add
          i32.add
          i32.const 16
          i32.shr_u
          i32.store8
          local.get 5
          local.get 13
          i32.add
          local.get 6
          i32.load offset=7168
          local.get 7
          i32.load offset=6144
          local.get 8
          i32.load offset=5120
          i32.add
          i32.add
          i32.const 16
          i32.shr_u
          i32.store8
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 4
        i32.const 1
        i32.gt_u
        local.set 0
        local.set 4
        local.get 0
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8059
  ;; Public source: rgb_ycc_convert | third_party/externals/libjpeg-turbo/src/jccolor.c | match: exact
  ;; Initial table slot: 4944
  (func $fn_8059 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=40
                    i32.const 6
                    i32.sub
                    br_table 0 (;@8;) 6 (;@2;) 5 (;@3;) 4 (;@4;) 3 (;@5;) 2 (;@6;) 6 (;@2;) 4 (;@4;) 3 (;@5;) 2 (;@6;) 1 (;@7;)
                  end
                  local.get 4
                  i32.const 0
                  i32.le_s
                  br_if 6 (;@1;)
                  local.get 0
                  i32.load offset=28
                  local.set 7
                  local.get 0
                  i32.load offset=352
                  i32.load offset=16
                  local.set 6
                  loop  ;; label = @8
                    local.get 7
                    if  ;; label = @9
                      local.get 3
                      i32.const 2
                      i32.shl
                      local.tee 0
                      local.get 2
                      i32.load offset=8
                      i32.add
                      i32.load
                      local.set 11
                      local.get 2
                      i32.load offset=4
                      local.get 0
                      i32.add
                      i32.load
                      local.set 12
                      local.get 2
                      i32.load
                      local.get 0
                      i32.add
                      i32.load
                      local.set 13
                      local.get 1
                      i32.load
                      local.set 0
                      i32.const 0
                      local.set 5
                      loop  ;; label = @10
                        local.get 5
                        local.get 13
                        i32.add
                        local.get 6
                        local.get 0
                        i32.load8_u offset=2
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 8
                        i32.load offset=2048
                        local.get 6
                        local.get 0
                        i32.load8_u offset=1
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 9
                        i32.load offset=1024
                        local.get 6
                        local.get 0
                        i32.load8_u
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 10
                        i32.load
                        i32.add
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.store8
                        local.get 5
                        local.get 12
                        i32.add
                        local.get 8
                        i32.load offset=5120
                        local.get 9
                        i32.load offset=4096
                        local.get 10
                        i32.load offset=3072
                        i32.add
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.store8
                        local.get 5
                        local.get 11
                        i32.add
                        local.get 8
                        i32.load offset=7168
                        local.get 9
                        i32.load offset=6144
                        local.get 10
                        i32.load offset=5120
                        i32.add
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.store8
                        local.get 0
                        i32.const 3
                        i32.add
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 1
                    i32.const 4
                    i32.add
                    local.set 1
                    local.get 4
                    local.tee 0
                    i32.const 1
                    i32.sub
                    local.set 4
                    local.get 0
                    i32.const 2
                    i32.ge_u
                    br_if 0 (;@8;)
                  end
                  br 6 (;@1;)
                end
                local.get 4
                i32.const 0
                i32.le_s
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=28
                local.set 7
                local.get 0
                i32.load offset=352
                i32.load offset=16
                local.set 6
                loop  ;; label = @7
                  local.get 7
                  if  ;; label = @8
                    local.get 3
                    i32.const 2
                    i32.shl
                    local.tee 0
                    local.get 2
                    i32.load offset=8
                    i32.add
                    i32.load
                    local.set 11
                    local.get 2
                    i32.load offset=4
                    local.get 0
                    i32.add
                    i32.load
                    local.set 12
                    local.get 2
                    i32.load
                    local.get 0
                    i32.add
                    i32.load
                    local.set 13
                    local.get 1
                    i32.load
                    local.set 0
                    i32.const 0
                    local.set 5
                    loop  ;; label = @9
                      local.get 5
                      local.get 13
                      i32.add
                      local.get 6
                      local.get 0
                      i32.load8_u offset=2
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 8
                      i32.load offset=2048
                      local.get 6
                      local.get 0
                      i32.load8_u offset=1
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 9
                      i32.load offset=1024
                      local.get 6
                      local.get 0
                      i32.load8_u
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 10
                      i32.load
                      i32.add
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.store8
                      local.get 5
                      local.get 12
                      i32.add
                      local.get 8
                      i32.load offset=5120
                      local.get 9
                      i32.load offset=4096
                      local.get 10
                      i32.load offset=3072
                      i32.add
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.store8
                      local.get 5
                      local.get 11
                      i32.add
                      local.get 8
                      i32.load offset=7168
                      local.get 9
                      i32.load offset=6144
                      local.get 10
                      i32.load offset=5120
                      i32.add
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.store8
                      local.get 0
                      i32.const 3
                      i32.add
                      local.set 0
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 7
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 4
                  local.tee 0
                  i32.const 1
                  i32.sub
                  local.set 4
                  local.get 0
                  i32.const 2
                  i32.ge_u
                  br_if 0 (;@7;)
                end
                br 5 (;@1;)
              end
              local.get 4
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=28
              local.tee 11
              i32.eqz
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=352
              i32.load offset=16
              local.set 7
              loop  ;; label = @6
                local.get 4
                i32.const 1
                i32.sub
                local.get 3
                i32.const 2
                i32.shl
                local.tee 0
                local.get 2
                i32.load offset=8
                i32.add
                i32.load
                local.set 12
                local.get 2
                i32.load offset=4
                local.get 0
                i32.add
                i32.load
                local.set 13
                local.get 2
                i32.load
                local.get 0
                i32.add
                i32.load
                local.set 14
                local.get 1
                i32.load
                local.set 0
                i32.const 0
                local.set 5
                loop  ;; label = @7
                  local.get 5
                  local.get 14
                  i32.add
                  local.get 7
                  local.get 0
                  i32.load8_u offset=3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.load offset=2048
                  local.get 7
                  local.get 0
                  i32.load8_u offset=2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 9
                  i32.load offset=1024
                  local.get 7
                  local.get 0
                  i32.load8_u offset=1
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 10
                  i32.load
                  i32.add
                  i32.add
                  i32.const 16
                  i32.shr_u
                  i32.store8
                  local.get 5
                  local.get 13
                  i32.add
                  local.get 8
                  i32.load offset=5120
                  local.get 9
                  i32.load offset=4096
                  local.get 10
                  i32.load offset=3072
                  i32.add
                  i32.add
                  i32.const 16
                  i32.shr_u
                  i32.store8
                  local.get 5
                  local.get 12
                  i32.add
                  local.get 8
                  i32.load offset=7168
                  local.get 9
                  i32.load offset=6144
                  local.get 10
                  i32.load offset=5120
                  i32.add
                  i32.add
                  i32.const 16
                  i32.shr_u
                  i32.store8
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 0
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 1
                i32.const 4
                i32.add
                local.set 1
                local.get 4
                i32.const 1
                i32.gt_u
                local.set 0
                local.set 4
                local.get 0
                br_if 0 (;@6;)
              end
              br 4 (;@1;)
            end
            local.get 4
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=28
            local.set 7
            local.get 0
            i32.load offset=352
            i32.load offset=16
            local.set 6
            loop  ;; label = @5
              local.get 7
              if  ;; label = @6
                local.get 3
                i32.const 2
                i32.shl
                local.tee 0
                local.get 2
                i32.load offset=8
                i32.add
                i32.load
                local.set 11
                local.get 2
                i32.load offset=4
                local.get 0
                i32.add
                i32.load
                local.set 12
                local.get 2
                i32.load
                local.get 0
                i32.add
                i32.load
                local.set 13
                local.get 1
                i32.load
                local.set 0
                i32.const 0
                local.set 5
                loop  ;; label = @7
                  local.get 5
                  local.get 13
                  i32.add
                  local.get 6
                  local.get 0
                  i32.load8_u offset=1
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.load offset=2048
                  local.get 6
                  local.get 0
                  i32.load8_u offset=2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 9
                  i32.load offset=1024
                  local.get 6
                  local.get 0
                  i32.load8_u offset=3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 10
                  i32.load
                  i32.add
                  i32.add
                  i32.const 16
                  i32.shr_u
                  i32.store8
                  local.get 5
                  local.get 12
                  i32.add
                  local.get 8
                  i32.load offset=5120
                  local.get 9
                  i32.load offset=4096
                  local.get 10
                  i32.load offset=3072
                  i32.add
                  i32.add
                  i32.const 16
                  i32.shr_u
                  i32.store8
                  local.get 5
                  local.get 11
                  i32.add
                  local.get 8
                  i32.load offset=7168
                  local.get 9
                  i32.load offset=6144
                  local.get 10
                  i32.load offset=5120
                  i32.add
                  i32.add
                  i32.const 16
                  i32.shr_u
                  i32.store8
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 0
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 7
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 4
              local.tee 0
              i32.const 1
              i32.sub
              local.set 4
              local.get 0
              i32.const 2
              i32.ge_u
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=28
          local.set 7
          local.get 0
          i32.load offset=352
          i32.load offset=16
          local.set 6
          loop  ;; label = @4
            local.get 7
            if  ;; label = @5
              local.get 3
              i32.const 2
              i32.shl
              local.tee 0
              local.get 2
              i32.load offset=8
              i32.add
              i32.load
              local.set 11
              local.get 2
              i32.load offset=4
              local.get 0
              i32.add
              i32.load
              local.set 12
              local.get 2
              i32.load
              local.get 0
              i32.add
              i32.load
              local.set 13
              local.get 1
              i32.load
              local.set 0
              i32.const 0
              local.set 5
              loop  ;; label = @6
                local.get 5
                local.get 13
                i32.add
                local.get 6
                local.get 0
                i32.load8_u
                i32.const 2
                i32.shl
                i32.add
                local.tee 8
                i32.load offset=2048
                local.get 6
                local.get 0
                i32.load8_u offset=1
                i32.const 2
                i32.shl
                i32.add
                local.tee 9
                i32.load offset=1024
                local.get 6
                local.get 0
                i32.load8_u offset=2
                i32.const 2
                i32.shl
                i32.add
                local.tee 10
                i32.load
                i32.add
                i32.add
                i32.const 16
                i32.shr_u
                i32.store8
                local.get 5
                local.get 12
                i32.add
                local.get 8
                i32.load offset=5120
                local.get 9
                i32.load offset=4096
                local.get 10
                i32.load offset=3072
                i32.add
                i32.add
                i32.const 16
                i32.shr_u
                i32.store8
                local.get 5
                local.get 11
                i32.add
                local.get 8
                i32.load offset=7168
                local.get 9
                i32.load offset=6144
                local.get 10
                i32.load offset=5120
                i32.add
                i32.add
                i32.const 16
                i32.shr_u
                i32.store8
                local.get 0
                i32.const 4
                i32.add
                local.set 0
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 4
            local.tee 0
            i32.const 1
            i32.sub
            local.set 4
            local.get 0
            i32.const 2
            i32.ge_u
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=28
        local.set 7
        local.get 0
        i32.load offset=352
        i32.load offset=16
        local.set 6
        loop  ;; label = @3
          local.get 7
          if  ;; label = @4
            local.get 3
            i32.const 2
            i32.shl
            local.tee 0
            local.get 2
            i32.load offset=8
            i32.add
            i32.load
            local.set 11
            local.get 2
            i32.load offset=4
            local.get 0
            i32.add
            i32.load
            local.set 12
            local.get 2
            i32.load
            local.get 0
            i32.add
            i32.load
            local.set 13
            local.get 1
            i32.load
            local.set 0
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 5
              local.get 13
              i32.add
              local.get 6
              local.get 0
              i32.load8_u
              i32.const 2
              i32.shl
              i32.add
              local.tee 8
              i32.load offset=2048
              local.get 6
              local.get 0
              i32.load8_u offset=1
              i32.const 2
              i32.shl
              i32.add
              local.tee 9
              i32.load offset=1024
              local.get 6
              local.get 0
              i32.load8_u offset=2
              i32.const 2
              i32.shl
              i32.add
              local.tee 10
              i32.load
              i32.add
              i32.add
              i32.const 16
              i32.shr_u
              i32.store8
              local.get 5
              local.get 12
              i32.add
              local.get 8
              i32.load offset=5120
              local.get 9
              i32.load offset=4096
              local.get 10
              i32.load offset=3072
              i32.add
              i32.add
              i32.const 16
              i32.shr_u
              i32.store8
              local.get 5
              local.get 11
              i32.add
              local.get 8
              i32.load offset=7168
              local.get 9
              i32.load offset=6144
              local.get 10
              i32.load offset=5120
              i32.add
              i32.add
              i32.const 16
              i32.shr_u
              i32.store8
              local.get 0
              i32.const 3
              i32.add
              local.set 0
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 4
          local.tee 0
          i32.const 1
          i32.sub
          local.set 4
          local.get 0
          i32.const 2
          i32.ge_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.set 7
      local.get 0
      i32.load offset=352
      i32.load offset=16
      local.set 6
      loop  ;; label = @2
        local.get 7
        if  ;; label = @3
          local.get 3
          i32.const 2
          i32.shl
          local.tee 0
          local.get 2
          i32.load offset=8
          i32.add
          i32.load
          local.set 11
          local.get 2
          i32.load offset=4
          local.get 0
          i32.add
          i32.load
          local.set 12
          local.get 2
          i32.load
          local.get 0
          i32.add
          i32.load
          local.set 13
          local.get 1
          i32.load
          local.set 0
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 5
            local.get 13
            i32.add
            local.get 6
            local.get 0
            i32.load8_u offset=2
            i32.const 2
            i32.shl
            i32.add
            local.tee 8
            i32.load offset=2048
            local.get 6
            local.get 0
            i32.load8_u offset=1
            i32.const 2
            i32.shl
            i32.add
            local.tee 9
            i32.load offset=1024
            local.get 6
            local.get 0
            i32.load8_u
            i32.const 2
            i32.shl
            i32.add
            local.tee 10
            i32.load
            i32.add
            i32.add
            i32.const 16
            i32.shr_u
            i32.store8
            local.get 5
            local.get 12
            i32.add
            local.get 8
            i32.load offset=5120
            local.get 9
            i32.load offset=4096
            local.get 10
            i32.load offset=3072
            i32.add
            i32.add
            i32.const 16
            i32.shr_u
            i32.store8
            local.get 5
            local.get 11
            i32.add
            local.get 8
            i32.load offset=7168
            local.get 9
            i32.load offset=6144
            local.get 10
            i32.load offset=5120
            i32.add
            i32.add
            i32.const 16
            i32.shr_u
            i32.store8
            local.get 0
            i32.const 4
            i32.add
            local.set 0
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 4
        local.tee 0
        i32.const 1
        i32.sub
        local.set 4
        local.get 0
        i32.const 2
        i32.ge_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8060
  ;; Public source: rgb_rgb_convert | third_party/externals/libjpeg-turbo/src/jccolor.c (shared by several files) | match: exact
  ;; Initial table slot: 4943
  (func $fn_8060 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=40
                    i32.const 6
                    i32.sub
                    br_table 0 (;@8;) 6 (;@2;) 5 (;@3;) 4 (;@4;) 3 (;@5;) 2 (;@6;) 6 (;@2;) 4 (;@4;) 3 (;@5;) 2 (;@6;) 1 (;@7;)
                  end
                  local.get 4
                  i32.const 0
                  i32.le_s
                  br_if 6 (;@1;)
                  local.get 0
                  i32.load offset=28
                  local.tee 6
                  i32.const 1
                  i32.and
                  local.set 14
                  local.get 6
                  i32.const 3
                  i32.mul
                  local.set 15
                  local.get 6
                  i32.const -16
                  i32.and
                  local.tee 12
                  i32.const 3
                  i32.mul
                  local.set 16
                  local.get 6
                  i32.const 16
                  i32.lt_u
                  local.set 17
                  loop  ;; label = @8
                    local.get 4
                    local.set 11
                    block  ;; label = @9
                      local.get 6
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.const 2
                      i32.shl
                      local.tee 0
                      local.get 2
                      i32.load offset=8
                      i32.add
                      i32.load
                      local.set 7
                      local.get 2
                      i32.load offset=4
                      local.get 0
                      i32.add
                      i32.load
                      local.set 8
                      local.get 2
                      i32.load
                      local.get 0
                      i32.add
                      i32.load
                      local.set 9
                      local.get 1
                      i32.load
                      local.set 4
                      i32.const 0
                      local.set 5
                      block  ;; label = @10
                        local.get 17
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 9
                        local.get 6
                        local.get 8
                        i32.add
                        local.tee 0
                        i32.lt_u
                        local.get 8
                        local.get 6
                        local.get 9
                        i32.add
                        local.tee 10
                        i32.lt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 7
                        local.get 10
                        i32.lt_u
                        local.get 9
                        local.get 6
                        local.get 7
                        i32.add
                        local.tee 13
                        i32.lt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 4
                        local.get 10
                        i32.lt_u
                        local.get 9
                        local.get 4
                        local.get 15
                        i32.add
                        local.tee 10
                        i32.lt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 8
                        local.get 13
                        i32.lt_u
                        local.get 0
                        local.get 7
                        i32.gt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 8
                        local.get 10
                        i32.lt_u
                        local.get 0
                        local.get 4
                        i32.gt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 7
                        local.get 10
                        i32.lt_u
                        local.get 4
                        local.get 13
                        i32.lt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 4
                        local.get 16
                        i32.add
                        local.set 0
                        loop  ;; label = @11
                          local.get 5
                          local.get 9
                          i32.add
                          local.get 4
                          local.get 5
                          i32.const 3
                          i32.mul
                          i32.add
                          local.tee 10
                          v128.load align=1
                          local.tee 18
                          local.get 10
                          v128.load offset=16 align=1
                          local.tee 19
                          i8x16.shuffle 0 3 6 9 12 15 18 21 24 27 30 0 0 0 0 0
                          local.get 10
                          v128.load offset=32 align=1
                          local.tee 20
                          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 17 20 23 26 29
                          v128.store align=1
                          local.get 5
                          local.get 8
                          i32.add
                          local.get 18
                          local.get 19
                          i8x16.shuffle 1 4 7 10 13 16 19 22 25 28 31 0 0 0 0 0
                          local.get 20
                          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 18 21 24 27 30
                          v128.store align=1
                          local.get 5
                          local.get 7
                          i32.add
                          local.get 18
                          local.get 19
                          i8x16.shuffle 2 5 8 11 14 17 20 23 26 29 0 0 0 0 0 0
                          local.get 20
                          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 16 19 22 25 28 31
                          v128.store align=1
                          local.get 5
                          i32.const 16
                          i32.add
                          local.tee 5
                          local.get 12
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 12
                        local.tee 5
                        local.get 6
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 5
                      i32.const 1
                      i32.or
                      local.set 4
                      local.get 14
                      if  ;; label = @10
                        local.get 5
                        local.get 9
                        i32.add
                        local.get 0
                        i32.load8_u
                        i32.store8
                        local.get 5
                        local.get 8
                        i32.add
                        local.get 0
                        i32.load8_u offset=1
                        i32.store8
                        local.get 5
                        local.get 7
                        i32.add
                        local.get 0
                        i32.load8_u offset=2
                        i32.store8
                        local.get 4
                        local.set 5
                        local.get 0
                        i32.const 3
                        i32.add
                        local.set 0
                      end
                      local.get 4
                      local.get 6
                      i32.eq
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 5
                        local.get 9
                        i32.add
                        local.get 0
                        i32.load8_u
                        i32.store8
                        local.get 5
                        local.get 8
                        i32.add
                        local.get 0
                        i32.load8_u offset=1
                        i32.store8
                        local.get 5
                        local.get 7
                        i32.add
                        local.get 0
                        i32.load8_u offset=2
                        i32.store8
                        local.get 9
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.add
                        local.get 0
                        i32.load8_u offset=3
                        i32.store8
                        local.get 4
                        local.get 8
                        i32.add
                        local.get 0
                        i32.load8_u offset=4
                        i32.store8
                        local.get 4
                        local.get 7
                        i32.add
                        local.get 0
                        i32.load8_u offset=5
                        i32.store8
                        local.get 0
                        i32.const 6
                        i32.add
                        local.set 0
                        local.get 5
                        i32.const 2
                        i32.add
                        local.tee 5
                        local.get 6
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 1
                    i32.const 4
                    i32.add
                    local.set 1
                    local.get 11
                    i32.const 1
                    i32.sub
                    local.set 4
                    local.get 11
                    i32.const 2
                    i32.ge_u
                    br_if 0 (;@8;)
                  end
                  br 6 (;@1;)
                end
                local.get 4
                i32.const 0
                i32.le_s
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=28
                local.tee 6
                i32.const 1
                i32.and
                local.set 14
                local.get 6
                i32.const 3
                i32.mul
                local.set 15
                local.get 6
                i32.const -16
                i32.and
                local.tee 12
                i32.const 3
                i32.mul
                local.set 16
                local.get 6
                i32.const 16
                i32.lt_u
                local.set 17
                loop  ;; label = @7
                  local.get 4
                  local.set 11
                  block  ;; label = @8
                    local.get 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 2
                    i32.shl
                    local.tee 0
                    local.get 2
                    i32.load offset=8
                    i32.add
                    i32.load
                    local.set 7
                    local.get 2
                    i32.load offset=4
                    local.get 0
                    i32.add
                    i32.load
                    local.set 8
                    local.get 2
                    i32.load
                    local.get 0
                    i32.add
                    i32.load
                    local.set 9
                    local.get 1
                    i32.load
                    local.set 4
                    i32.const 0
                    local.set 5
                    block  ;; label = @9
                      local.get 17
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 9
                      local.get 6
                      local.get 8
                      i32.add
                      local.tee 0
                      i32.lt_u
                      local.get 8
                      local.get 6
                      local.get 9
                      i32.add
                      local.tee 10
                      i32.lt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 10
                      i32.lt_u
                      local.get 9
                      local.get 6
                      local.get 7
                      i32.add
                      local.tee 13
                      i32.lt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 10
                      i32.lt_u
                      local.get 9
                      local.get 4
                      local.get 15
                      i32.add
                      local.tee 10
                      i32.lt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 8
                      local.get 13
                      i32.lt_u
                      local.get 0
                      local.get 7
                      i32.gt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 8
                      local.get 10
                      i32.lt_u
                      local.get 0
                      local.get 4
                      i32.gt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 10
                      i32.lt_u
                      local.get 4
                      local.get 13
                      i32.lt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 16
                      i32.add
                      local.set 0
                      loop  ;; label = @10
                        local.get 5
                        local.get 9
                        i32.add
                        local.get 4
                        local.get 5
                        i32.const 3
                        i32.mul
                        i32.add
                        local.tee 10
                        v128.load align=1
                        local.tee 18
                        local.get 10
                        v128.load offset=16 align=1
                        local.tee 19
                        i8x16.shuffle 0 3 6 9 12 15 18 21 24 27 30 0 0 0 0 0
                        local.get 10
                        v128.load offset=32 align=1
                        local.tee 20
                        i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 17 20 23 26 29
                        v128.store align=1
                        local.get 5
                        local.get 8
                        i32.add
                        local.get 18
                        local.get 19
                        i8x16.shuffle 1 4 7 10 13 16 19 22 25 28 31 0 0 0 0 0
                        local.get 20
                        i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 18 21 24 27 30
                        v128.store align=1
                        local.get 5
                        local.get 7
                        i32.add
                        local.get 18
                        local.get 19
                        i8x16.shuffle 2 5 8 11 14 17 20 23 26 29 0 0 0 0 0 0
                        local.get 20
                        i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 16 19 22 25 28 31
                        v128.store align=1
                        local.get 5
                        i32.const 16
                        i32.add
                        local.tee 5
                        local.get 12
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 12
                      local.tee 5
                      local.get 6
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 5
                    i32.const 1
                    i32.or
                    local.set 4
                    local.get 14
                    if  ;; label = @9
                      local.get 5
                      local.get 9
                      i32.add
                      local.get 0
                      i32.load8_u
                      i32.store8
                      local.get 5
                      local.get 8
                      i32.add
                      local.get 0
                      i32.load8_u offset=1
                      i32.store8
                      local.get 5
                      local.get 7
                      i32.add
                      local.get 0
                      i32.load8_u offset=2
                      i32.store8
                      local.get 4
                      local.set 5
                      local.get 0
                      i32.const 3
                      i32.add
                      local.set 0
                    end
                    local.get 4
                    local.get 6
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 5
                      local.get 9
                      i32.add
                      local.get 0
                      i32.load8_u
                      i32.store8
                      local.get 5
                      local.get 8
                      i32.add
                      local.get 0
                      i32.load8_u offset=1
                      i32.store8
                      local.get 5
                      local.get 7
                      i32.add
                      local.get 0
                      i32.load8_u offset=2
                      i32.store8
                      local.get 9
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 4
                      i32.add
                      local.get 0
                      i32.load8_u offset=3
                      i32.store8
                      local.get 4
                      local.get 8
                      i32.add
                      local.get 0
                      i32.load8_u offset=4
                      i32.store8
                      local.get 4
                      local.get 7
                      i32.add
                      local.get 0
                      i32.load8_u offset=5
                      i32.store8
                      local.get 0
                      i32.const 6
                      i32.add
                      local.set 0
                      local.get 5
                      i32.const 2
                      i32.add
                      local.tee 5
                      local.get 6
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 11
                  i32.const 1
                  i32.sub
                  local.set 4
                  local.get 11
                  i32.const 2
                  i32.ge_u
                  br_if 0 (;@7;)
                end
                br 5 (;@1;)
              end
              local.get 4
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=28
              local.tee 6
              i32.eqz
              br_if 4 (;@1;)
              local.get 6
              i32.const 2
              i32.shl
              local.set 15
              local.get 6
              local.get 6
              i32.const 15
              i32.and
              local.tee 0
              i32.const 16
              local.get 0
              select
              i32.sub
              local.tee 12
              i32.const 2
              i32.shl
              local.set 16
              local.get 6
              i32.const 17
              i32.lt_u
              local.set 17
              loop  ;; label = @6
                local.get 3
                i32.const 2
                i32.shl
                local.tee 0
                local.get 2
                i32.load offset=8
                i32.add
                i32.load
                local.set 7
                local.get 2
                i32.load offset=4
                local.get 0
                i32.add
                i32.load
                local.set 8
                local.get 2
                i32.load
                local.get 0
                i32.add
                i32.load
                local.set 9
                local.get 1
                i32.load
                local.set 0
                i32.const 0
                local.set 5
                block  ;; label = @7
                  local.get 17
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 6
                  local.get 8
                  i32.add
                  local.tee 10
                  i32.lt_u
                  local.get 8
                  local.get 6
                  local.get 9
                  i32.add
                  local.tee 11
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 11
                  i32.lt_u
                  local.get 9
                  local.get 6
                  local.get 7
                  i32.add
                  local.tee 13
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 0
                  local.get 15
                  i32.add
                  local.tee 14
                  i32.lt_u
                  local.get 11
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 11
                  i32.gt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 13
                  i32.lt_u
                  local.get 7
                  local.get 10
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 14
                  i32.lt_u
                  local.get 10
                  local.get 11
                  i32.gt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 14
                  i32.lt_u
                  local.get 11
                  local.get 13
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 16
                  i32.add
                  local.set 0
                  loop  ;; label = @8
                    local.get 5
                    local.get 9
                    i32.add
                    local.get 11
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 10
                    v128.load align=1
                    local.tee 18
                    local.get 10
                    v128.load offset=16 align=1
                    local.tee 19
                    i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
                    local.get 10
                    v128.load offset=32 align=1
                    local.tee 20
                    local.get 10
                    v128.load offset=48 align=1
                    local.tee 21
                    i8x16.shuffle 0 0 0 0 0 0 0 0 0 4 8 12 16 20 24 28
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store align=1
                    local.get 5
                    local.get 8
                    i32.add
                    local.get 18
                    local.get 19
                    i8x16.shuffle 1 5 9 13 17 21 25 29 0 0 0 0 0 0 0 0
                    local.get 20
                    local.get 21
                    i8x16.shuffle 0 0 0 0 0 0 0 0 1 5 9 13 17 21 25 29
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store align=1
                    local.get 5
                    local.get 7
                    i32.add
                    local.get 18
                    local.get 19
                    i8x16.shuffle 2 6 10 14 18 22 26 30 0 0 0 0 0 0 0 0
                    local.get 20
                    local.get 21
                    i8x16.shuffle 0 0 0 0 0 0 0 0 2 6 10 14 18 22 26 30
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store align=1
                    local.get 5
                    i32.const 16
                    i32.add
                    local.tee 5
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 12
                  local.set 5
                end
                local.get 5
                i32.const 1
                i32.add
                local.set 11
                local.get 6
                local.get 5
                i32.sub
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 5
                  local.get 9
                  i32.add
                  local.get 0
                  i32.load8_u offset=1
                  i32.store8
                  local.get 5
                  local.get 8
                  i32.add
                  local.get 0
                  i32.load8_u offset=2
                  i32.store8
                  local.get 5
                  local.get 7
                  i32.add
                  local.get 0
                  i32.load8_u offset=3
                  i32.store8
                  local.get 11
                  local.set 5
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 0
                end
                local.get 6
                local.get 11
                i32.ne
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 5
                    local.get 9
                    i32.add
                    local.get 0
                    i32.load8_u offset=1
                    i32.store8
                    local.get 5
                    local.get 8
                    i32.add
                    local.get 0
                    i32.load8_u offset=2
                    i32.store8
                    local.get 5
                    local.get 7
                    i32.add
                    local.get 0
                    i32.load8_u offset=3
                    i32.store8
                    local.get 9
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 11
                    i32.add
                    local.get 0
                    i32.load8_u offset=5
                    i32.store8
                    local.get 8
                    local.get 11
                    i32.add
                    local.get 0
                    i32.load8_u offset=6
                    i32.store8
                    local.get 7
                    local.get 11
                    i32.add
                    local.get 0
                    i32.load8_u offset=7
                    i32.store8
                    local.get 0
                    i32.const 8
                    i32.add
                    local.set 0
                    local.get 5
                    i32.const 2
                    i32.add
                    local.tee 5
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 1
                i32.const 4
                i32.add
                local.set 1
                local.get 4
                i32.const 1
                i32.gt_u
                local.get 4
                i32.const 1
                i32.sub
                local.set 4
                br_if 0 (;@6;)
              end
              br 4 (;@1;)
            end
            local.get 4
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=28
            local.tee 6
            i32.const 2
            i32.shl
            local.set 15
            local.get 6
            local.get 6
            i32.const 15
            i32.and
            local.tee 0
            i32.const 16
            local.get 0
            select
            i32.sub
            local.tee 12
            i32.const 2
            i32.shl
            local.set 16
            local.get 6
            i32.const 17
            i32.lt_u
            local.set 17
            loop  ;; label = @5
              local.get 4
              local.set 11
              block  ;; label = @6
                local.get 6
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const 2
                i32.shl
                local.tee 0
                local.get 2
                i32.load offset=8
                i32.add
                i32.load
                local.set 7
                local.get 2
                i32.load offset=4
                local.get 0
                i32.add
                i32.load
                local.set 8
                local.get 2
                i32.load
                local.get 0
                i32.add
                i32.load
                local.set 9
                local.get 1
                i32.load
                local.set 0
                i32.const 0
                local.set 5
                block  ;; label = @7
                  local.get 17
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 6
                  local.get 8
                  i32.add
                  local.tee 10
                  i32.lt_u
                  local.get 8
                  local.get 6
                  local.get 9
                  i32.add
                  local.tee 4
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 6
                  local.get 7
                  i32.add
                  local.tee 13
                  i32.lt_u
                  local.get 4
                  local.get 7
                  i32.gt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 0
                  local.get 15
                  i32.add
                  local.tee 14
                  i32.lt_u
                  local.get 4
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 4
                  i32.gt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 13
                  i32.lt_u
                  local.get 7
                  local.get 10
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 14
                  i32.lt_u
                  local.get 4
                  local.get 10
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 14
                  i32.lt_u
                  local.get 4
                  local.get 13
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 16
                  i32.add
                  local.set 0
                  loop  ;; label = @8
                    local.get 5
                    local.get 9
                    i32.add
                    local.get 4
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 10
                    v128.load align=1
                    local.tee 18
                    local.get 10
                    v128.load offset=16 align=1
                    local.tee 19
                    i8x16.shuffle 2 6 10 14 18 22 26 30 0 0 0 0 0 0 0 0
                    local.get 10
                    v128.load offset=32 align=1
                    local.tee 20
                    local.get 10
                    v128.load offset=48 align=1
                    local.tee 21
                    i8x16.shuffle 0 0 0 0 0 0 0 0 2 6 10 14 18 22 26 30
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store align=1
                    local.get 5
                    local.get 8
                    i32.add
                    local.get 18
                    local.get 19
                    i8x16.shuffle 1 5 9 13 17 21 25 29 0 0 0 0 0 0 0 0
                    local.get 20
                    local.get 21
                    i8x16.shuffle 0 0 0 0 0 0 0 0 1 5 9 13 17 21 25 29
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store align=1
                    local.get 5
                    local.get 7
                    i32.add
                    local.get 18
                    local.get 19
                    i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
                    local.get 20
                    local.get 21
                    i8x16.shuffle 0 0 0 0 0 0 0 0 0 4 8 12 16 20 24 28
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store align=1
                    local.get 5
                    i32.const 16
                    i32.add
                    local.tee 5
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 12
                  local.set 5
                end
                local.get 5
                i32.const 1
                i32.add
                local.set 4
                local.get 6
                local.get 5
                i32.sub
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 5
                  local.get 9
                  i32.add
                  local.get 0
                  i32.load8_u offset=3
                  i32.store8
                  local.get 5
                  local.get 8
                  i32.add
                  local.get 0
                  i32.load8_u offset=2
                  i32.store8
                  local.get 5
                  local.get 7
                  i32.add
                  local.get 0
                  i32.load8_u offset=1
                  i32.store8
                  local.get 4
                  local.set 5
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 0
                end
                local.get 4
                local.get 6
                i32.eq
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 5
                  local.get 9
                  i32.add
                  local.get 0
                  i32.load8_u offset=3
                  i32.store8
                  local.get 5
                  local.get 8
                  i32.add
                  local.get 0
                  i32.load8_u offset=2
                  i32.store8
                  local.get 5
                  local.get 7
                  i32.add
                  local.get 0
                  i32.load8_u offset=1
                  i32.store8
                  local.get 9
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 4
                  i32.add
                  local.get 0
                  i32.load8_u offset=7
                  i32.store8
                  local.get 4
                  local.get 8
                  i32.add
                  local.get 0
                  i32.load8_u offset=6
                  i32.store8
                  local.get 4
                  local.get 7
                  i32.add
                  local.get 0
                  i32.load8_u offset=5
                  i32.store8
                  local.get 0
                  i32.const 8
                  i32.add
                  local.set 0
                  local.get 5
                  i32.const 2
                  i32.add
                  local.tee 5
                  local.get 6
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 11
              i32.const 1
              i32.sub
              local.set 4
              local.get 11
              i32.const 2
              i32.ge_u
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=28
          local.tee 6
          i32.const 2
          i32.shl
          local.set 14
          local.get 6
          local.get 6
          i32.const 15
          i32.and
          local.tee 0
          i32.const 16
          local.get 0
          select
          i32.sub
          local.tee 12
          i32.const 2
          i32.shl
          local.set 15
          local.get 6
          i32.const 17
          i32.lt_u
          local.set 16
          loop  ;; label = @4
            local.get 4
            local.set 11
            block  ;; label = @5
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 2
              i32.shl
              local.tee 0
              local.get 2
              i32.load offset=8
              i32.add
              i32.load
              local.set 7
              local.get 2
              i32.load offset=4
              local.get 0
              i32.add
              i32.load
              local.set 8
              local.get 2
              i32.load
              local.get 0
              i32.add
              i32.load
              local.set 9
              local.get 1
              i32.load
              local.set 0
              i32.const 0
              local.set 5
              block  ;; label = @6
                local.get 16
                br_if 0 (;@6;)
                local.get 9
                local.get 6
                local.get 8
                i32.add
                local.tee 4
                i32.lt_u
                local.get 8
                local.get 6
                local.get 9
                i32.add
                local.tee 10
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 7
                local.get 10
                i32.lt_u
                local.get 9
                local.get 6
                local.get 7
                i32.add
                local.tee 13
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 0
                local.get 10
                i32.lt_u
                local.get 9
                local.get 0
                local.get 14
                i32.add
                i32.const 1
                i32.sub
                local.tee 10
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 8
                local.get 13
                i32.lt_u
                local.get 4
                local.get 7
                i32.gt_u
                i32.and
                br_if 0 (;@6;)
                local.get 8
                local.get 10
                i32.lt_u
                local.get 0
                local.get 4
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 7
                local.get 10
                i32.lt_u
                local.get 0
                local.get 13
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 0
                local.get 15
                i32.add
                loop  ;; label = @7
                  local.get 5
                  local.get 9
                  i32.add
                  local.get 0
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 10
                  v128.load align=1
                  local.tee 18
                  local.get 10
                  v128.load offset=16 align=1
                  local.tee 19
                  i8x16.shuffle 2 6 10 14 18 22 26 30 0 0 0 0 0 0 0 0
                  local.get 10
                  v128.load offset=32 align=1
                  local.tee 20
                  local.get 10
                  v128.load offset=48 align=1
                  local.tee 21
                  i8x16.shuffle 0 0 0 0 0 0 0 0 2 6 10 14 18 22 26 30
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=1
                  local.get 5
                  local.get 8
                  i32.add
                  local.get 18
                  local.get 19
                  i8x16.shuffle 1 5 9 13 17 21 25 29 0 0 0 0 0 0 0 0
                  local.get 20
                  local.get 21
                  i8x16.shuffle 0 0 0 0 0 0 0 0 1 5 9 13 17 21 25 29
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=1
                  local.get 5
                  local.get 7
                  i32.add
                  local.get 18
                  local.get 19
                  i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
                  local.get 20
                  local.get 21
                  i8x16.shuffle 0 0 0 0 0 0 0 0 0 4 8 12 16 20 24 28
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=1
                  local.get 5
                  i32.const 16
                  i32.add
                  local.tee 5
                  local.get 12
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 12
                local.set 5
                local.set 0
              end
              local.get 5
              i32.const 1
              i32.add
              local.set 4
              local.get 6
              local.get 5
              i32.sub
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 5
                local.get 9
                i32.add
                local.get 0
                i32.load8_u offset=2
                i32.store8
                local.get 5
                local.get 8
                i32.add
                local.get 0
                i32.load8_u offset=1
                i32.store8
                local.get 5
                local.get 7
                i32.add
                local.get 0
                i32.load8_u
                i32.store8
                local.get 4
                local.set 5
                local.get 0
                i32.const 4
                i32.add
                local.set 0
              end
              local.get 4
              local.get 6
              i32.eq
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 5
                local.get 9
                i32.add
                local.get 0
                i32.load8_u offset=2
                i32.store8
                local.get 5
                local.get 8
                i32.add
                local.get 0
                i32.load8_u offset=1
                i32.store8
                local.get 5
                local.get 7
                i32.add
                local.get 0
                i32.load8_u
                i32.store8
                local.get 9
                local.get 5
                i32.const 1
                i32.add
                local.tee 4
                i32.add
                local.get 0
                i32.load8_u offset=6
                i32.store8
                local.get 4
                local.get 8
                i32.add
                local.get 0
                i32.load8_u offset=5
                i32.store8
                local.get 4
                local.get 7
                i32.add
                local.get 0
                i32.load8_u offset=4
                i32.store8
                local.get 0
                i32.const 8
                i32.add
                local.set 0
                local.get 5
                i32.const 2
                i32.add
                local.tee 5
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 11
            i32.const 1
            i32.sub
            local.set 4
            local.get 11
            i32.const 2
            i32.ge_u
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=28
        local.tee 6
        i32.const 1
        i32.and
        local.set 14
        local.get 6
        i32.const 3
        i32.mul
        local.set 15
        local.get 6
        i32.const -16
        i32.and
        local.tee 12
        i32.const 3
        i32.mul
        local.set 16
        local.get 6
        i32.const 16
        i32.lt_u
        local.set 17
        loop  ;; label = @3
          local.get 4
          local.set 11
          block  ;; label = @4
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 2
            i32.shl
            local.tee 0
            local.get 2
            i32.load offset=8
            i32.add
            i32.load
            local.set 7
            local.get 2
            i32.load offset=4
            local.get 0
            i32.add
            i32.load
            local.set 8
            local.get 2
            i32.load
            local.get 0
            i32.add
            i32.load
            local.set 9
            local.get 1
            i32.load
            local.set 4
            i32.const 0
            local.set 5
            block  ;; label = @5
              local.get 17
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 9
              local.get 6
              local.get 8
              i32.add
              local.tee 0
              i32.lt_u
              local.get 8
              local.get 6
              local.get 9
              i32.add
              local.tee 10
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 7
              local.get 10
              i32.lt_u
              local.get 9
              local.get 6
              local.get 7
              i32.add
              local.tee 13
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              local.get 10
              i32.lt_u
              local.get 9
              local.get 4
              local.get 15
              i32.add
              local.tee 10
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 8
              local.get 13
              i32.lt_u
              local.get 0
              local.get 7
              i32.gt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 8
              local.get 10
              i32.lt_u
              local.get 0
              local.get 4
              i32.gt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 7
              local.get 10
              i32.lt_u
              local.get 4
              local.get 13
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              local.get 16
              i32.add
              local.set 0
              loop  ;; label = @6
                local.get 5
                local.get 9
                i32.add
                local.get 4
                local.get 5
                i32.const 3
                i32.mul
                i32.add
                local.tee 10
                v128.load align=1
                local.tee 18
                local.get 10
                v128.load offset=16 align=1
                local.tee 19
                i8x16.shuffle 2 5 8 11 14 17 20 23 26 29 0 0 0 0 0 0
                local.get 10
                v128.load offset=32 align=1
                local.tee 20
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 16 19 22 25 28 31
                v128.store align=1
                local.get 5
                local.get 8
                i32.add
                local.get 18
                local.get 19
                i8x16.shuffle 1 4 7 10 13 16 19 22 25 28 31 0 0 0 0 0
                local.get 20
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 18 21 24 27 30
                v128.store align=1
                local.get 5
                local.get 7
                i32.add
                local.get 18
                local.get 19
                i8x16.shuffle 0 3 6 9 12 15 18 21 24 27 30 0 0 0 0 0
                local.get 20
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 17 20 23 26 29
                v128.store align=1
                local.get 5
                i32.const 16
                i32.add
                local.tee 5
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 12
              local.tee 5
              local.get 6
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 5
            i32.const 1
            i32.or
            local.set 4
            local.get 14
            if  ;; label = @5
              local.get 5
              local.get 9
              i32.add
              local.get 0
              i32.load8_u offset=2
              i32.store8
              local.get 5
              local.get 8
              i32.add
              local.get 0
              i32.load8_u offset=1
              i32.store8
              local.get 5
              local.get 7
              i32.add
              local.get 0
              i32.load8_u
              i32.store8
              local.get 4
              local.set 5
              local.get 0
              i32.const 3
              i32.add
              local.set 0
            end
            local.get 4
            local.get 6
            i32.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 5
              local.get 9
              i32.add
              local.get 0
              i32.load8_u offset=2
              i32.store8
              local.get 5
              local.get 8
              i32.add
              local.get 0
              i32.load8_u offset=1
              i32.store8
              local.get 5
              local.get 7
              i32.add
              local.get 0
              i32.load8_u
              i32.store8
              local.get 9
              local.get 5
              i32.const 1
              i32.add
              local.tee 4
              i32.add
              local.get 0
              i32.load8_u offset=5
              i32.store8
              local.get 4
              local.get 8
              i32.add
              local.get 0
              i32.load8_u offset=4
              i32.store8
              local.get 4
              local.get 7
              i32.add
              local.get 0
              i32.load8_u offset=3
              i32.store8
              local.get 0
              i32.const 6
              i32.add
              local.set 0
              local.get 5
              i32.const 2
              i32.add
              local.tee 5
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 11
          i32.const 1
          i32.sub
          local.set 4
          local.get 11
          i32.const 2
          i32.ge_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 6
      i32.const 2
      i32.shl
      local.set 14
      local.get 6
      local.get 6
      i32.const 15
      i32.and
      local.tee 0
      i32.const 16
      local.get 0
      select
      i32.sub
      local.tee 12
      i32.const 2
      i32.shl
      local.set 15
      local.get 6
      i32.const 17
      i32.lt_u
      local.set 16
      loop  ;; label = @2
        local.get 4
        local.set 11
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const 2
          i32.shl
          local.tee 0
          local.get 2
          i32.load offset=8
          i32.add
          i32.load
          local.set 7
          local.get 2
          i32.load offset=4
          local.get 0
          i32.add
          i32.load
          local.set 8
          local.get 2
          i32.load
          local.get 0
          i32.add
          i32.load
          local.set 9
          local.get 1
          i32.load
          local.set 0
          i32.const 0
          local.set 5
          block  ;; label = @4
            local.get 16
            br_if 0 (;@4;)
            local.get 9
            local.get 6
            local.get 8
            i32.add
            local.tee 4
            i32.lt_u
            local.get 8
            local.get 6
            local.get 9
            i32.add
            local.tee 10
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 7
            local.get 10
            i32.lt_u
            local.get 9
            local.get 6
            local.get 7
            i32.add
            local.tee 13
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 10
            i32.lt_u
            local.get 9
            local.get 0
            local.get 14
            i32.add
            i32.const 1
            i32.sub
            local.tee 10
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 8
            local.get 13
            i32.lt_u
            local.get 4
            local.get 7
            i32.gt_u
            i32.and
            br_if 0 (;@4;)
            local.get 8
            local.get 10
            i32.lt_u
            local.get 0
            local.get 4
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 7
            local.get 10
            i32.lt_u
            local.get 0
            local.get 13
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 15
            i32.add
            loop  ;; label = @5
              local.get 5
              local.get 9
              i32.add
              local.get 0
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              local.tee 10
              v128.load align=1
              local.tee 18
              local.get 10
              v128.load offset=16 align=1
              local.tee 19
              i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
              local.get 10
              v128.load offset=32 align=1
              local.tee 20
              local.get 10
              v128.load offset=48 align=1
              local.tee 21
              i8x16.shuffle 0 0 0 0 0 0 0 0 0 4 8 12 16 20 24 28
              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
              v128.store align=1
              local.get 5
              local.get 8
              i32.add
              local.get 18
              local.get 19
              i8x16.shuffle 1 5 9 13 17 21 25 29 0 0 0 0 0 0 0 0
              local.get 20
              local.get 21
              i8x16.shuffle 0 0 0 0 0 0 0 0 1 5 9 13 17 21 25 29
              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
              v128.store align=1
              local.get 5
              local.get 7
              i32.add
              local.get 18
              local.get 19
              i8x16.shuffle 2 6 10 14 18 22 26 30 0 0 0 0 0 0 0 0
              local.get 20
              local.get 21
              i8x16.shuffle 0 0 0 0 0 0 0 0 2 6 10 14 18 22 26 30
              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
              v128.store align=1
              local.get 5
              i32.const 16
              i32.add
              local.tee 5
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 12
            local.set 5
            local.set 0
          end
          local.get 5
          i32.const 1
          i32.add
          local.set 4
          local.get 6
          local.get 5
          i32.sub
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 5
            local.get 9
            i32.add
            local.get 0
            i32.load8_u
            i32.store8
            local.get 5
            local.get 8
            i32.add
            local.get 0
            i32.load8_u offset=1
            i32.store8
            local.get 5
            local.get 7
            i32.add
            local.get 0
            i32.load8_u offset=2
            i32.store8
            local.get 4
            local.set 5
            local.get 0
            i32.const 4
            i32.add
            local.set 0
          end
          local.get 4
          local.get 6
          i32.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 5
            local.get 9
            i32.add
            local.get 0
            i32.load8_u
            i32.store8
            local.get 5
            local.get 8
            i32.add
            local.get 0
            i32.load8_u offset=1
            i32.store8
            local.get 5
            local.get 7
            i32.add
            local.get 0
            i32.load8_u offset=2
            i32.store8
            local.get 9
            local.get 5
            i32.const 1
            i32.add
            local.tee 4
            i32.add
            local.get 0
            i32.load8_u offset=4
            i32.store8
            local.get 4
            local.get 8
            i32.add
            local.get 0
            i32.load8_u offset=5
            i32.store8
            local.get 4
            local.get 7
            i32.add
            local.get 0
            i32.load8_u offset=6
            i32.store8
            local.get 0
            i32.const 8
            i32.add
            local.set 0
            local.get 5
            i32.const 2
            i32.add
            local.tee 5
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 11
        i32.const 1
        i32.sub
        local.set 4
        local.get 11
        i32.const 2
        i32.ge_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8061
  ;; Public source: null_convert | third_party/externals/libjpeg-turbo/src/jccolor.c (shared by several files) | match: exact
  ;; Initial table slot: 4942
  (func $fn_8061 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    local.get 0
    i32.load offset=28
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=60
            local.tee 7
            i32.const 3
            i32.sub
            br_table 1 (;@3;) 0 (;@4;) 2 (;@2;)
          end
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 6
          i32.eqz
          br_if 2 (;@1;)
          local.get 6
          i32.const 1
          i32.and
          local.set 16
          local.get 6
          i32.const 2
          i32.shl
          local.set 17
          local.get 6
          i32.const -16
          i32.and
          local.tee 13
          i32.const 2
          i32.shl
          local.set 18
          local.get 6
          i32.const 32
          i32.lt_u
          local.set 19
          loop  ;; label = @4
            local.get 4
            local.set 12
            local.get 3
            i32.const 2
            i32.shl
            local.tee 0
            local.get 2
            i32.load offset=12
            i32.add
            i32.load
            local.set 7
            local.get 2
            i32.load offset=8
            local.get 0
            i32.add
            i32.load
            local.set 8
            local.get 2
            i32.load offset=4
            local.get 0
            i32.add
            i32.load
            local.set 9
            local.get 2
            i32.load
            local.get 0
            i32.add
            i32.load
            local.set 10
            local.get 1
            i32.load
            local.set 4
            i32.const 0
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                local.get 19
                if  ;; label = @7
                  local.get 4
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 10
                local.get 6
                local.get 9
                i32.add
                local.tee 0
                i32.lt_u
                local.get 9
                local.get 6
                local.get 10
                i32.add
                local.tee 11
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 8
                local.get 11
                i32.lt_u
                local.get 10
                local.get 6
                local.get 8
                i32.add
                local.tee 14
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 7
                local.get 11
                i32.lt_u
                local.get 10
                local.get 6
                local.get 7
                i32.add
                local.tee 15
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 4
                local.get 11
                i32.lt_u
                local.get 10
                local.get 4
                local.get 17
                i32.add
                local.tee 11
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 9
                local.get 14
                i32.lt_u
                local.get 0
                local.get 8
                i32.gt_u
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 9
                local.get 15
                i32.lt_u
                local.get 0
                local.get 7
                i32.gt_u
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 9
                local.get 11
                i32.lt_u
                local.get 0
                local.get 4
                i32.gt_u
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 8
                local.get 15
                i32.lt_u
                local.get 7
                local.get 14
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 8
                local.get 11
                i32.lt_u
                local.get 4
                local.get 14
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 7
                local.get 11
                i32.lt_u
                local.get 4
                local.get 15
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 4
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 4
                local.get 18
                i32.add
                local.set 0
                loop  ;; label = @7
                  local.get 5
                  local.get 10
                  i32.add
                  local.get 4
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 11
                  v128.load align=1
                  local.tee 20
                  local.get 11
                  v128.load offset=16 align=1
                  local.tee 21
                  i8x16.shuffle 0 4 8 12 16 20 24 28 0 0 0 0 0 0 0 0
                  local.get 11
                  v128.load offset=32 align=1
                  local.tee 22
                  local.get 11
                  v128.load offset=48 align=1
                  local.tee 23
                  i8x16.shuffle 0 0 0 0 0 0 0 0 0 4 8 12 16 20 24 28
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=1
                  local.get 5
                  local.get 9
                  i32.add
                  local.get 20
                  local.get 21
                  i8x16.shuffle 1 5 9 13 17 21 25 29 0 0 0 0 0 0 0 0
                  local.get 22
                  local.get 23
                  i8x16.shuffle 0 0 0 0 0 0 0 0 1 5 9 13 17 21 25 29
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=1
                  local.get 5
                  local.get 8
                  i32.add
                  local.get 20
                  local.get 21
                  i8x16.shuffle 2 6 10 14 18 22 26 30 0 0 0 0 0 0 0 0
                  local.get 22
                  local.get 23
                  i8x16.shuffle 0 0 0 0 0 0 0 0 2 6 10 14 18 22 26 30
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=1
                  local.get 5
                  local.get 7
                  i32.add
                  local.get 20
                  local.get 21
                  i8x16.shuffle 3 7 11 15 19 23 27 31 0 0 0 0 0 0 0 0
                  local.get 22
                  local.get 23
                  i8x16.shuffle 0 0 0 0 0 0 0 0 3 7 11 15 19 23 27 31
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=1
                  local.get 5
                  i32.const 16
                  i32.add
                  local.tee 5
                  local.get 13
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 13
                local.tee 5
                local.get 6
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 5
              i32.const 1
              i32.or
              local.set 4
              local.get 16
              if  ;; label = @6
                local.get 5
                local.get 10
                i32.add
                local.get 0
                i32.load8_u
                i32.store8
                local.get 5
                local.get 9
                i32.add
                local.get 0
                i32.load8_u offset=1
                i32.store8
                local.get 5
                local.get 8
                i32.add
                local.get 0
                i32.load8_u offset=2
                i32.store8
                local.get 5
                local.get 7
                i32.add
                local.get 0
                i32.load8_u offset=3
                i32.store8
                local.get 4
                local.set 5
                local.get 0
                i32.const 4
                i32.add
                local.set 0
              end
              local.get 4
              local.get 6
              i32.eq
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 5
                local.get 10
                i32.add
                local.get 0
                i32.load8_u
                i32.store8
                local.get 5
                local.get 9
                i32.add
                local.get 0
                i32.load8_u offset=1
                i32.store8
                local.get 5
                local.get 8
                i32.add
                local.get 0
                i32.load8_u offset=2
                i32.store8
                local.get 5
                local.get 7
                i32.add
                local.get 0
                i32.load8_u offset=3
                i32.store8
                local.get 10
                local.get 5
                i32.const 1
                i32.add
                local.tee 4
                i32.add
                local.get 0
                i32.load8_u offset=4
                i32.store8
                local.get 4
                local.get 9
                i32.add
                local.get 0
                i32.load8_u offset=5
                i32.store8
                local.get 4
                local.get 8
                i32.add
                local.get 0
                i32.load8_u offset=6
                i32.store8
                local.get 4
                local.get 7
                i32.add
                local.get 0
                i32.load8_u offset=7
                i32.store8
                local.get 0
                i32.const 8
                i32.add
                local.set 0
                local.get 5
                i32.const 2
                i32.add
                local.tee 5
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 12
            i32.const 1
            i32.sub
            local.set 4
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 12
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 6
        i32.eqz
        br_if 1 (;@1;)
        local.get 6
        i32.const 1
        i32.and
        local.set 14
        local.get 6
        i32.const 3
        i32.mul
        local.set 15
        local.get 6
        i32.const -16
        i32.and
        local.tee 13
        i32.const 3
        i32.mul
        local.set 16
        local.get 6
        i32.const 16
        i32.lt_u
        local.set 17
        loop  ;; label = @3
          local.get 4
          local.set 12
          local.get 3
          i32.const 2
          i32.shl
          local.tee 0
          local.get 2
          i32.load offset=8
          i32.add
          i32.load
          local.set 7
          local.get 2
          i32.load offset=4
          local.get 0
          i32.add
          i32.load
          local.set 8
          local.get 2
          i32.load
          local.get 0
          i32.add
          i32.load
          local.set 9
          local.get 1
          i32.load
          local.set 4
          i32.const 0
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              local.get 17
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 9
              local.get 6
              local.get 8
              i32.add
              local.tee 0
              i32.lt_u
              local.get 8
              local.get 6
              local.get 9
              i32.add
              local.tee 10
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 7
              local.get 10
              i32.lt_u
              local.get 9
              local.get 6
              local.get 7
              i32.add
              local.tee 11
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              local.get 10
              i32.lt_u
              local.get 9
              local.get 4
              local.get 15
              i32.add
              local.tee 10
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 8
              local.get 11
              i32.lt_u
              local.get 0
              local.get 7
              i32.gt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 8
              local.get 10
              i32.lt_u
              local.get 0
              local.get 4
              i32.gt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 7
              local.get 10
              i32.lt_u
              local.get 4
              local.get 11
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              local.get 16
              i32.add
              local.set 0
              loop  ;; label = @6
                local.get 5
                local.get 9
                i32.add
                local.get 4
                local.get 5
                i32.const 3
                i32.mul
                i32.add
                local.tee 10
                v128.load align=1
                local.tee 20
                local.get 10
                v128.load offset=16 align=1
                local.tee 21
                i8x16.shuffle 0 3 6 9 12 15 18 21 24 27 30 0 0 0 0 0
                local.get 10
                v128.load offset=32 align=1
                local.tee 22
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 17 20 23 26 29
                v128.store align=1
                local.get 5
                local.get 8
                i32.add
                local.get 20
                local.get 21
                i8x16.shuffle 1 4 7 10 13 16 19 22 25 28 31 0 0 0 0 0
                local.get 22
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 18 21 24 27 30
                v128.store align=1
                local.get 5
                local.get 7
                i32.add
                local.get 20
                local.get 21
                i8x16.shuffle 2 5 8 11 14 17 20 23 26 29 0 0 0 0 0 0
                local.get 22
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 16 19 22 25 28 31
                v128.store align=1
                local.get 5
                i32.const 16
                i32.add
                local.tee 5
                local.get 13
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 13
              local.tee 5
              local.get 6
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 5
            i32.const 1
            i32.or
            local.set 4
            local.get 14
            if  ;; label = @5
              local.get 5
              local.get 9
              i32.add
              local.get 0
              i32.load8_u
              i32.store8
              local.get 5
              local.get 8
              i32.add
              local.get 0
              i32.load8_u offset=1
              i32.store8
              local.get 5
              local.get 7
              i32.add
              local.get 0
              i32.load8_u offset=2
              i32.store8
              local.get 4
              local.set 5
              local.get 0
              i32.const 3
              i32.add
              local.set 0
            end
            local.get 4
            local.get 6
            i32.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 5
              local.get 9
              i32.add
              local.get 0
              i32.load8_u
              i32.store8
              local.get 5
              local.get 8
              i32.add
              local.get 0
              i32.load8_u offset=1
              i32.store8
              local.get 5
              local.get 7
              i32.add
              local.get 0
              i32.load8_u offset=2
              i32.store8
              local.get 9
              local.get 5
              i32.const 1
              i32.add
              local.tee 4
              i32.add
              local.get 0
              i32.load8_u offset=3
              i32.store8
              local.get 4
              local.get 8
              i32.add
              local.get 0
              i32.load8_u offset=4
              i32.store8
              local.get 4
              local.get 7
              i32.add
              local.get 0
              i32.load8_u offset=5
              i32.store8
              local.get 0
              i32.const 6
              i32.add
              local.set 0
              local.get 5
              i32.const 2
              i32.add
              local.tee 5
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 12
          i32.const 1
          i32.sub
          local.set 4
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 12
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const -4
      i32.and
      local.set 10
      local.get 6
      i32.const 3
      i32.and
      local.set 9
      local.get 6
      i32.const 1
      i32.sub
      i32.const 3
      i32.lt_u
      local.set 11
      loop  ;; label = @2
        local.get 4
        i32.const 1
        i32.sub
        i32.const 0
        local.set 12
        loop  ;; label = @3
          local.get 2
          local.get 12
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 6
          local.get 1
          i32.load
          local.set 5
          block  ;; label = @4
            local.get 11
            if  ;; label = @5
              i32.const 0
              local.set 0
              br 1 (;@4;)
            end
            local.get 6
            i32.const 3
            i32.add
            local.set 14
            local.get 6
            i32.const 2
            i32.add
            local.set 15
            local.get 6
            i32.const 1
            i32.add
            local.set 16
            i32.const 0
            local.set 0
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 0
              local.get 6
              i32.add
              local.get 5
              local.get 12
              i32.add
              i32.load8_u
              i32.store8
              local.get 0
              local.get 16
              i32.add
              local.get 5
              local.get 7
              i32.add
              local.tee 5
              local.get 12
              i32.add
              i32.load8_u
              i32.store8
              local.get 0
              local.get 15
              i32.add
              local.get 5
              local.get 7
              i32.add
              local.tee 5
              local.get 12
              i32.add
              i32.load8_u
              i32.store8
              local.get 0
              local.get 14
              i32.add
              local.get 5
              local.get 7
              i32.add
              local.tee 5
              local.get 12
              i32.add
              i32.load8_u
              i32.store8
              local.get 0
              i32.const 4
              i32.add
              local.set 0
              local.get 5
              local.get 7
              i32.add
              local.set 5
              local.get 8
              i32.const 4
              i32.add
              local.tee 8
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
          end
          i32.const 0
          local.set 8
          local.get 9
          if  ;; label = @4
            loop  ;; label = @5
              local.get 0
              local.get 6
              i32.add
              local.get 5
              local.get 12
              i32.add
              i32.load8_u
              i32.store8
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 5
              local.get 7
              i32.add
              local.set 5
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 12
          i32.const 1
          i32.add
          local.tee 12
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 4
        i32.const 1
        i32.gt_s
        local.set 0
        local.set 4
        local.get 0
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8062
  ;; Initial table slot: 4941
  (func $fn_8062 (type 0) (param i32)
    (local v128 i32 i32)
    local.get 0
    i32.load offset=352
    local.get 0
    i32.const 1
    i32.const 8192
    local.get 0
    i32.load offset=4
    i32.load
    call_indirect (type 5)
    local.tee 3
    i32.store offset=16
    v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
    local.set 1
    loop  ;; label = @1
      local.get 3
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      local.get 1
      v128.const i32x4 0xffffeb2f 0xffffeb2f 0xffffeb2f 0xffffeb2f
      i32x4.mul
      v128.store offset=7168 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0xffff94d1 0xffff94d1 0xffff94d1 0xffff94d1
      i32x4.mul
      v128.store offset=6144 align=4
      local.get 0
      local.get 1
      i32.const 15
      i32x4.shl
      v128.const i32x4 0x00807fff 0x00807fff 0x00807fff 0x00807fff
      i32x4.add
      v128.store offset=5120 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0xffffab33 0xffffab33 0xffffab33 0xffffab33
      i32x4.mul
      v128.store offset=4096 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0xffffd4cd 0xffffd4cd 0xffffd4cd 0xffffd4cd
      i32x4.mul
      v128.store offset=3072 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0x00001d2f 0x00001d2f 0x00001d2f 0x00001d2f
      i32x4.mul
      v128.const i32x4 0x00008000 0x00008000 0x00008000 0x00008000
      i32x4.add
      v128.store offset=2048 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0x00009646 0x00009646 0x00009646 0x00009646
      i32x4.mul
      v128.store offset=1024 align=4
      local.get 0
      local.get 1
      v128.const i32x4 0x00004c8b 0x00004c8b 0x00004c8b 0x00004c8b
      i32x4.mul
      v128.store align=4
      local.get 1
      v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
      i32x4.add
      local.set 1
      local.get 2
      i32.const 4
      i32.add
      local.tee 2
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 8063
  ;; Public source: rgb_gray_convert | third_party/externals/libjpeg-turbo/src/jccolor.c (shared by several files) | match: exact
  ;; Initial table slot: 4940
  (func $fn_8063 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=40
                    i32.const 6
                    i32.sub
                    br_table 0 (;@8;) 6 (;@2;) 5 (;@3;) 4 (;@4;) 3 (;@5;) 2 (;@6;) 6 (;@2;) 4 (;@4;) 3 (;@5;) 2 (;@6;) 1 (;@7;)
                  end
                  local.get 4
                  i32.const 0
                  i32.le_s
                  br_if 6 (;@1;)
                  local.get 0
                  i32.load offset=28
                  local.set 7
                  local.get 0
                  i32.load offset=352
                  i32.load offset=16
                  local.tee 6
                  i32.const 2048
                  i32.add
                  local.set 8
                  local.get 6
                  i32.const 1024
                  i32.add
                  local.set 9
                  loop  ;; label = @8
                    local.get 7
                    if  ;; label = @9
                      local.get 2
                      i32.load
                      local.get 3
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.set 10
                      local.get 1
                      i32.load
                      local.set 0
                      i32.const 0
                      local.set 5
                      loop  ;; label = @10
                        local.get 5
                        local.get 10
                        i32.add
                        local.get 8
                        local.get 0
                        i32.load8_u offset=2
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 9
                        local.get 0
                        i32.load8_u offset=1
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.get 6
                        local.get 0
                        i32.load8_u
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.add
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.store8
                        local.get 0
                        i32.const 3
                        i32.add
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.add
                        local.tee 5
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 1
                    i32.const 4
                    i32.add
                    local.set 1
                    local.get 4
                    local.tee 0
                    i32.const 1
                    i32.sub
                    local.set 4
                    local.get 0
                    i32.const 2
                    i32.ge_u
                    br_if 0 (;@8;)
                  end
                  br 6 (;@1;)
                end
                local.get 4
                i32.const 0
                i32.le_s
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=28
                local.set 7
                local.get 0
                i32.load offset=352
                i32.load offset=16
                local.tee 6
                i32.const 2048
                i32.add
                local.set 8
                local.get 6
                i32.const 1024
                i32.add
                local.set 9
                loop  ;; label = @7
                  local.get 7
                  if  ;; label = @8
                    local.get 2
                    i32.load
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 10
                    local.get 1
                    i32.load
                    local.set 0
                    i32.const 0
                    local.set 5
                    loop  ;; label = @9
                      local.get 5
                      local.get 10
                      i32.add
                      local.get 8
                      local.get 0
                      i32.load8_u offset=2
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.get 9
                      local.get 0
                      i32.load8_u offset=1
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.get 6
                      local.get 0
                      i32.load8_u
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.add
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.store8
                      local.get 0
                      i32.const 3
                      i32.add
                      local.set 0
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 7
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 4
                  local.tee 0
                  i32.const 1
                  i32.sub
                  local.set 4
                  local.get 0
                  i32.const 2
                  i32.ge_u
                  br_if 0 (;@7;)
                end
                br 5 (;@1;)
              end
              local.get 4
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=28
              local.tee 8
              i32.eqz
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=352
              i32.load offset=16
              local.tee 6
              i32.const 2048
              i32.add
              local.set 9
              local.get 6
              i32.const 1024
              i32.add
              local.set 10
              loop  ;; label = @6
                local.get 4
                i32.const 1
                i32.sub
                local.get 2
                i32.load
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 11
                local.get 1
                i32.load
                local.set 0
                i32.const 0
                local.set 5
                loop  ;; label = @7
                  local.get 5
                  local.get 11
                  i32.add
                  local.get 9
                  local.get 0
                  i32.load8_u offset=3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 10
                  local.get 0
                  i32.load8_u offset=2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 6
                  local.get 0
                  i32.load8_u offset=1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.add
                  i32.add
                  i32.const 16
                  i32.shr_u
                  i32.store8
                  local.get 0
                  i32.const 4
                  i32.add
                  local.set 0
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 1
                i32.const 4
                i32.add
                local.set 1
                local.get 4
                i32.const 1
                i32.gt_u
                local.set 0
                local.set 4
                local.get 0
                br_if 0 (;@6;)
              end
              br 4 (;@1;)
            end
            local.get 4
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=28
            local.tee 8
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=352
            i32.load offset=16
            local.tee 6
            i32.const 2048
            i32.add
            local.set 9
            local.get 6
            i32.const 1024
            i32.add
            local.set 10
            loop  ;; label = @5
              local.get 4
              i32.const 1
              i32.sub
              local.get 2
              i32.load
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.set 11
              local.get 1
              i32.load
              local.set 0
              i32.const 0
              local.set 5
              loop  ;; label = @6
                local.get 5
                local.get 11
                i32.add
                local.get 9
                local.get 0
                i32.load8_u offset=1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 10
                local.get 0
                i32.load8_u offset=2
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.get 6
                local.get 0
                i32.load8_u offset=3
                i32.const 2
                i32.shl
                i32.add
                i32.load
                i32.add
                i32.add
                i32.const 16
                i32.shr_u
                i32.store8
                local.get 0
                i32.const 4
                i32.add
                local.set 0
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 4
              i32.const 1
              i32.gt_u
              local.set 0
              local.set 4
              local.get 0
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=28
          local.tee 8
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=352
          i32.load offset=16
          local.tee 6
          i32.const 2048
          i32.add
          local.set 9
          local.get 6
          i32.const 1024
          i32.add
          local.set 10
          loop  ;; label = @4
            local.get 4
            i32.const 1
            i32.sub
            local.get 2
            i32.load
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 11
            local.get 1
            i32.load
            local.set 0
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 5
              local.get 11
              i32.add
              local.get 9
              local.get 0
              i32.load8_u
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 10
              local.get 0
              i32.load8_u offset=1
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 6
              local.get 0
              i32.load8_u offset=2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.add
              i32.add
              i32.const 16
              i32.shr_u
              i32.store8
              local.get 0
              i32.const 4
              i32.add
              local.set 0
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 8
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 4
            i32.const 1
            i32.gt_u
            local.set 0
            local.set 4
            local.get 0
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=28
        local.tee 8
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=352
        i32.load offset=16
        local.tee 6
        i32.const 2048
        i32.add
        local.set 9
        local.get 6
        i32.const 1024
        i32.add
        local.set 10
        loop  ;; label = @3
          local.get 4
          i32.const 1
          i32.sub
          local.get 2
          i32.load
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 11
          local.get 1
          i32.load
          local.set 0
          i32.const 0
          local.set 5
          loop  ;; label = @4
            local.get 5
            local.get 11
            i32.add
            local.get 9
            local.get 0
            i32.load8_u
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 10
            local.get 0
            i32.load8_u offset=1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 6
            local.get 0
            i32.load8_u offset=2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.add
            i32.add
            i32.const 16
            i32.shr_u
            i32.store8
            local.get 0
            i32.const 3
            i32.add
            local.set 0
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 4
          i32.const 1
          i32.gt_u
          local.set 0
          local.set 4
          local.get 0
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=352
      i32.load offset=16
      local.tee 6
      i32.const 2048
      i32.add
      local.set 9
      local.get 6
      i32.const 1024
      i32.add
      local.set 10
      loop  ;; label = @2
        local.get 4
        i32.const 1
        i32.sub
        local.get 2
        i32.load
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 11
        local.get 1
        i32.load
        local.set 0
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 5
          local.get 11
          i32.add
          local.get 9
          local.get 0
          i32.load8_u offset=2
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 10
          local.get 0
          i32.load8_u offset=1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 6
          local.get 0
          i32.load8_u
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.add
          i32.add
          i32.const 16
          i32.shr_u
          i32.store8
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 4
        i32.const 1
        i32.gt_u
        local.set 0
        local.set 4
        local.get 0
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8064
  ;; Public source: grayscale_convert | third_party/externals/libjpeg-turbo/src/jccolor.c (shared by several files) | match: exact
  ;; Initial table slot: 4939
  (func $fn_8064 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.set 6
      local.get 5
      i32.const -4
      i32.and
      local.set 11
      local.get 5
      i32.const 3
      i32.and
      local.set 8
      local.get 5
      i32.const 1
      i32.sub
      i32.const 3
      i32.lt_u
      local.set 12
      loop  ;; label = @2
        local.get 2
        i32.load
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 7
        local.get 1
        i32.load
        local.set 5
        i32.const 0
        local.set 9
        block  ;; label = @3
          local.get 12
          if  ;; label = @4
            i32.const 0
            local.set 0
            br 1 (;@3;)
          end
          local.get 7
          i32.const 3
          i32.add
          local.set 13
          local.get 7
          i32.const 2
          i32.add
          local.set 14
          local.get 7
          i32.const 1
          i32.add
          local.set 15
          i32.const 0
          local.set 0
          i32.const 0
          local.set 10
          loop  ;; label = @4
            local.get 0
            local.get 7
            i32.add
            local.get 5
            i32.load8_u
            i32.store8
            local.get 0
            local.get 15
            i32.add
            local.get 5
            local.get 6
            i32.add
            local.tee 5
            i32.load8_u
            i32.store8
            local.get 0
            local.get 14
            i32.add
            local.get 5
            local.get 6
            i32.add
            local.tee 5
            i32.load8_u
            i32.store8
            local.get 0
            local.get 13
            i32.add
            local.get 5
            local.get 6
            i32.add
            local.tee 5
            i32.load8_u
            i32.store8
            local.get 0
            i32.const 4
            i32.add
            local.set 0
            local.get 5
            local.get 6
            i32.add
            local.set 5
            local.get 10
            i32.const 4
            i32.add
            local.tee 10
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 8
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            local.get 7
            i32.add
            local.get 5
            i32.load8_u
            i32.store8
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            local.get 5
            local.get 6
            i32.add
            local.set 5
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 4
        i32.const 1
        i32.gt_u
        local.get 4
        i32.const 1
        i32.sub
        local.set 4
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8065
  ;; Public source: portable::lighten(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 279
  (func $fn_8065 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 8
    f32x4.add
    local.get 7
    local.get 8
    f32x4.mul
    local.get 4
    local.get 11
    f32x4.mul
    f32x4.pmin
    f32x4.sub
    local.get 5
    local.get 9
    f32x4.add
    local.get 7
    local.get 9
    f32x4.mul
    local.get 5
    local.get 11
    f32x4.mul
    f32x4.pmin
    f32x4.sub
    local.get 6
    local.get 10
    f32x4.add
    local.get 7
    local.get 10
    f32x4.mul
    local.get 6
    local.get 11
    f32x4.mul
    f32x4.pmin
    f32x4.sub
    local.get 7
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.get 11
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8066
  ;; Public source: prepare_for_pass | third_party/externals/libjpeg-turbo/src/jcmaster.c | match: exact
  ;; Initial table slot: 4937
  (func $fn_8066 (type 0) (param i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=332
              local.tee 1
              i32.load offset=24
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 3 (;@2;)
            end
            local.get 0
            call $fn_3075
            local.get 0
            call $fn_3074
            local.get 0
            i32.load offset=176
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=352
              i32.load
              call_indirect (type 0)
              local.get 0
              local.get 0
              i32.load offset=356
              i32.load
              call_indirect (type 0)
              local.get 0
              i32.const 0
              local.get 0
              i32.load offset=340
              i32.load
              call_indirect (type 2)
            end
            local.get 0
            local.get 0
            i32.load offset=360
            i32.load
            call_indirect (type 0)
            local.get 0
            local.get 0
            i32.load offset=184
            local.get 0
            i32.load offset=364
            i32.load
            call_indirect (type 2)
            local.get 0
            i32.const 3
            i32.const 0
            local.get 1
            i32.load offset=32
            i32.const 1
            i32.gt_s
            select
            local.get 0
            i32.load offset=344
            i32.load
            call_indirect (type 2)
            local.get 0
            i32.const 0
            local.get 0
            i32.load offset=336
            i32.load
            call_indirect (type 2)
            local.get 0
            i32.load offset=184
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store offset=12
              br 4 (;@1;)
            end
            local.get 1
            i32.const 1
            i32.store offset=12
            br 3 (;@1;)
          end
          local.get 0
          call $fn_3075
          local.get 0
          call $fn_3074
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=316
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=324
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=180
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=332
              i32.load offset=20
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            i32.const 1
            local.get 0
            i32.load offset=364
            i32.load
            call_indirect (type 2)
            local.get 0
            i32.const 2
            local.get 0
            i32.load offset=344
            i32.load
            call_indirect (type 2)
            local.get 1
            i32.const 0
            i32.store offset=12
            br 3 (;@1;)
          end
          local.get 1
          i32.const 2
          i32.store offset=24
          local.get 1
          local.get 1
          i32.load offset=28
          i32.const 1
          i32.add
          i32.store offset=28
        end
        local.get 0
        i32.load offset=184
        i32.eqz
        if  ;; label = @3
          local.get 0
          call $fn_3075
          local.get 0
          call $fn_3074
        end
        local.get 0
        i32.const 0
        local.get 0
        i32.load offset=364
        i32.load
        call_indirect (type 2)
        local.get 0
        i32.const 2
        local.get 0
        i32.load offset=344
        i32.load
        call_indirect (type 2)
        local.get 1
        i32.load offset=36
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=348
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 0
        local.get 0
        i32.load offset=348
        i32.load offset=8
        call_indirect (type 0)
        local.get 1
        i32.const 0
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 0
      i32.load
      local.tee 2
      i32.const 48
      i32.store offset=20
      local.get 0
      local.get 2
      i32.load
      call_indirect (type 0)
    end
    local.get 1
    local.get 1
    i32.load offset=28
    local.tee 2
    local.get 1
    i32.load offset=32
    local.tee 1
    i32.const 1
    i32.sub
    i32.eq
    i32.store offset=16
    local.get 0
    i32.load offset=8
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 0
      local.get 2
      i32.store offset=12
    end)
  ;; Function 8067
  ;; Public source: pass_startup | third_party/externals/libjpeg-turbo/src/jcmaster.c | match: exact
  ;; Initial table slot: 4936
  (func $fn_8067 (type 0) (param i32)
    local.get 0
    i32.load offset=332
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 0
    i32.load offset=348
    i32.load offset=4
    call_indirect (type 0)
    local.get 0
    local.get 0
    i32.load offset=348
    i32.load offset=8
    call_indirect (type 0))
  ;; Function 8068
  ;; Public source: finish_pass_master | third_party/externals/libjpeg-turbo/src/jcmaster.c | match: exact
  ;; Initial table slot: 4935
  (func $fn_8068 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=332
    local.set 1
    local.get 0
    local.get 0
    i32.load offset=364
    i32.load offset=12
    call_indirect (type 0)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=24
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 3 (;@1;)
          end
          local.get 1
          i32.const 2
          i32.store offset=24
          local.get 0
          i32.load offset=184
          br_if 2 (;@1;)
          local.get 1
          local.get 1
          i32.load offset=36
          i32.const 1
          i32.add
          i32.store offset=36
          br 2 (;@1;)
        end
        local.get 1
        i32.const 2
        i32.store offset=24
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=184
      if  ;; label = @2
        local.get 1
        i32.const 1
        i32.store offset=24
      end
      local.get 1
      local.get 1
      i32.load offset=36
      i32.const 1
      i32.add
      i32.store offset=36
    end
    local.get 1
    local.get 1
    i32.load offset=28
    i32.const 1
    i32.add
    i32.store offset=28)
  ;; Function 8069
  ;; Public source: jpeg_finish_compress | third_party/externals/libjpeg-turbo/src/jcapimin.c | match: exact
  ;; Initial table slot: 5121
  (func $fn_8069 (type 0) (param i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=20
            local.tee 1
            i32.const 101
            i32.sub
            br_table 0 (;@4;) 0 (;@4;) 3 (;@1;) 1 (;@3;)
          end
          local.get 0
          i32.load offset=224
          local.get 0
          i32.load offset=32
          i32.lt_u
          if  ;; label = @4
            local.get 0
            i32.load
            local.tee 1
            i32.const 67
            i32.store offset=20
            local.get 0
            local.get 1
            i32.load
            call_indirect (type 0)
          end
          local.get 0
          i32.load offset=332
          i32.const 8
          i32.add
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.tee 2
        local.get 1
        i32.store offset=24
        local.get 2
        i32.const 20
        i32.store offset=20
        local.get 0
        i32.load
      end
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=332
    local.tee 1
    i32.load offset=16
    i32.eqz
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
        i32.const 0
        local.set 1
        local.get 0
        i32.load offset=240
        local.tee 3
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.load offset=8
            local.tee 2
            if  ;; label = @5
              local.get 2
              local.get 3
              i32.store offset=8
              local.get 2
              local.get 1
              i32.store offset=4
              local.get 0
              local.get 2
              i32.load
              call_indirect (type 0)
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=56
                local.tee 3
                i32.const 8
                i32.le_s
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  local.get 0
                  i32.load offset=344
                  i32.load offset=4
                  call_indirect (type 3)
                  i32.eqz
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 0
                i32.load offset=344
                local.set 2
                local.get 3
                i32.const 12
                i32.le_u
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  local.get 2
                  i32.load offset=8
                  call_indirect (type 3)
                  i32.eqz
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                local.get 0
                i32.const 0
                local.get 2
                i32.load offset=12
                call_indirect (type 3)
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load
              local.tee 2
              i32.const 24
              i32.store offset=20
              local.get 0
              local.get 2
              i32.load
              call_indirect (type 0)
            end
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=240
            local.tee 3
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 0
        i32.load offset=332
        i32.load offset=8
        call_indirect (type 0)
        local.get 0
        i32.load offset=332
        local.tee 1
        i32.load offset=16
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 0
    i32.load offset=348
    i32.load offset=12
    call_indirect (type 0)
    local.get 0
    local.get 0
    i32.load offset=24
    i32.load offset=16
    call_indirect (type 0)
    local.get 0
    call $fn_4563)
  ;; Function 8070
  ;; Public source: jpeg_CreateCompress | third_party/externals/libjpeg-turbo/src/jcapimin.c | match: exact
  ;; Initial table slot: 5111
  (func $fn_8070 (type 4) (param i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    i32.const 62
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load
      i64.const 266287972364
      i64.store offset=20 align=4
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
    local.get 2
    i32.const 376
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load
      i64.const 1614907703317
      i64.store offset=20 align=4
      local.get 0
      i32.load
      local.get 2
      i32.store offset=28
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load
    local.set 1
    local.get 0
    i32.load offset=12
    local.set 2
    local.get 0
    i32.const 0
    i32.const 376
    memory.fill
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 0
    local.get 1
    i32.store
    local.get 0
    call $fn_4561
    local.get 0
    i32.const 0
    i32.store offset=368
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=68 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=84 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=100 align=4
    local.get 0
    i32.const 0
    i32.store offset=116
    local.get 0
    i32.const 8
    i32.store offset=56
    local.get 0
    i64.const 4607182418800017408
    i64.store offset=48
    local.get 0
    i64.const 100
    i64.store offset=20 align=4
    local.get 0
    local.get 0
    i32.const 0
    i32.const 44
    local.get 0
    i32.load offset=4
    i32.load
    call_indirect (type 5)
    local.tee 0
    i32.store offset=332
    local.get 0
    i32.const 0
    i32.store offset=40
    local.get 0
    i64.const 0
    i64.store offset=32 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4)
  ;; Function 8071
  ;; Public source: portable::hardlight(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 278
  (func $fn_8071 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.tee 13
    f32x4.mul
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 11
    f32x4.sub
    local.tee 14
    f32x4.mul
    f32x4.add
    local.get 4
    local.get 8
    f32x4.mul
    local.tee 12
    local.get 12
    f32x4.add
    local.get 7
    local.get 11
    f32x4.mul
    local.tee 12
    local.get 7
    local.get 4
    f32x4.sub
    local.get 11
    local.get 8
    f32x4.sub
    f32x4.mul
    local.tee 15
    local.get 15
    f32x4.add
    f32x4.sub
    local.get 4
    local.get 4
    f32x4.add
    local.get 7
    f32x4.le
    v128.bitselect
    f32x4.add
    local.get 13
    local.get 9
    f32x4.mul
    local.get 5
    local.get 14
    f32x4.mul
    f32x4.add
    local.get 5
    local.get 9
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    local.get 12
    local.get 7
    local.get 5
    f32x4.sub
    local.get 11
    local.get 9
    f32x4.sub
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.sub
    local.get 5
    local.get 5
    f32x4.add
    local.get 7
    f32x4.le
    v128.bitselect
    f32x4.add
    local.get 13
    local.get 10
    f32x4.mul
    local.get 6
    local.get 14
    f32x4.mul
    f32x4.add
    local.get 6
    local.get 10
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    local.get 12
    local.get 7
    local.get 6
    f32x4.sub
    local.get 11
    local.get 10
    f32x4.sub
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.sub
    local.get 6
    local.get 6
    f32x4.add
    local.get 7
    f32x4.le
    v128.bitselect
    f32x4.add
    local.get 7
    local.get 13
    local.get 11
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8072
  ;; Public source: write_file_header | third_party/externals/libjpeg-turbo/src/jcmarker.c | match: exact
  ;; Initial table slot: 4934
  (func $fn_8072 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=348
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    i32.const 255
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 3
    i32.store offset=4
    block  ;; label = @1
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    i32.const 216
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 3
    i32.store offset=4
    block  ;; label = @1
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    i32.const 0
    i32.store offset=28
    block  ;; label = @1
      local.get 0
      i32.load offset=208
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 255
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 224
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 16
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 74
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 70
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 73
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 70
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load8_u offset=212
      local.set 2
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 2
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load8_u offset=213
      local.set 2
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 2
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load8_u offset=214
      local.set 2
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 2
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load16_u offset=216
      local.set 2
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 2
      i32.const 8
      i32.shr_u
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 3
      i32.store offset=4
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 2
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load16_u offset=218
      local.set 2
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 2
      i32.const 8
      i32.shr_u
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 3
      i32.store offset=4
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 2
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=220
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 255
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 238
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 14
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 65
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 100
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 111
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 98
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 101
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 100
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=64
      local.set 3
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 3
              i32.sub
              br_table 0 (;@5;) 2 (;@3;) 1 (;@4;) 2 (;@3;)
            end
            local.get 2
            i32.const 1
            i32.store8
            local.get 1
            local.get 1
            i32.load offset=4
            i32.const 1
            i32.sub
            local.tee 2
            i32.store offset=4
            local.get 2
            br_if 3 (;@1;)
            local.get 0
            local.get 1
            i32.load offset=12
            call_indirect (type 1)
            i32.eqz
            br_if 2 (;@2;)
            br 3 (;@1;)
          end
          local.get 2
          i32.const 2
          i32.store8
          local.get 1
          local.get 1
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 2
          i32.store offset=4
          local.get 2
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.load offset=12
          call_indirect (type 1)
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 2
        i32.const 0
        i32.store8
        local.get 1
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 2
        i32.store offset=4
        local.get 2
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end)
  ;; Function 8073
  ;; Public source: write_frame_header | third_party/externals/libjpeg-turbo/src/jcmarker.c | match: exact
  ;; Initial table slot: 4933
  (func $fn_8073 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=332
      i32.load offset=20
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=60
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=68
      local.set 1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=16
        call $fn_1938
        local.get 3
        i32.add
        local.set 3
        local.get 1
        i32.const 84
        i32.add
        local.set 1
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 0
        i32.load offset=60
        i32.lt_s
        br_if 0 (;@2;)
      end
      local.get 3
      i32.const 0
      i32.ne
      local.set 3
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=180
        i32.eqz
        if  ;; label = @3
          i32.const 194
          local.set 4
          local.get 0
          i32.load offset=228
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=332
          i32.load offset=20
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=56
          i32.const 8
          i32.ne
          br_if 1 (;@2;)
          i32.const 1
          local.set 2
          block  ;; label = @4
            local.get 0
            i32.load offset=60
            local.tee 5
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=68
            local.set 1
            local.get 5
            i32.const 1
            i32.ne
            if  ;; label = @5
              local.get 5
              i32.const 2147483646
              i32.and
              local.set 7
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.load offset=20
                  i32.const 1
                  i32.le_s
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=24
                    i32.const 2
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  i32.const 0
                  local.set 2
                end
                block  ;; label = @7
                  local.get 1
                  i32.load offset=104
                  i32.const 1
                  i32.le_s
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=108
                    i32.const 2
                    i32.lt_s
                    br_if 1 (;@7;)
                  end
                  i32.const 0
                  local.set 2
                end
                local.get 1
                i32.const 168
                i32.add
                local.set 1
                local.get 6
                i32.const 2
                i32.add
                local.tee 6
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 5
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=20
            i32.const 1
            i32.le_s
            if  ;; label = @5
              local.get 1
              i32.load offset=24
              i32.const 2
              i32.lt_s
              br_if 1 (;@4;)
            end
            i32.const 0
            local.set 2
          end
          local.get 2
          local.get 3
          i32.and
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load
          local.tee 1
          i32.const 75
          i32.store offset=20
          local.get 0
          i32.const 0
          local.get 1
          i32.load offset=4
          call_indirect (type 2)
          i32.const 0
          local.set 2
          local.get 0
          i32.load offset=180
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        i32.const 202
        i32.const 201
        local.get 0
        i32.load offset=228
        select
        call $fn_4558
        return
      end
      local.get 0
      i32.load offset=228
      br_if 0 (;@1;)
      i32.const 195
      local.set 4
      local.get 0
      i32.load offset=332
      i32.load offset=20
      br_if 0 (;@1;)
      i32.const 192
      i32.const 193
      local.get 2
      select
      local.set 4
    end
    local.get 0
    local.get 4
    call $fn_4558)
  ;; Function 8074
  ;; Public source: write_scan_header | third_party/externals/libjpeg-turbo/src/jcmarker.c | match: exact
  ;; Initial table slot: 4932
  (func $fn_8074 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=348
    local.set 10
    block  ;; label = @1
      local.get 0
      i32.load offset=180
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=244
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.const 248
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 3
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 2
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=316
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=324
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load offset=332
              i32.load offset=20
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 0
            local.get 2
            i32.load offset=20
            i32.const 0
            call $fn_1091
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=320
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=332
            i32.load offset=20
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.load offset=24
            i32.const 1
            call $fn_1091
          end
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.load offset=244
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store
      block  ;; label = @2
        local.get 0
        i32.load offset=244
        local.tee 2
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.const 248
        i32.add
        local.set 7
        local.get 0
        i32.load offset=320
        local.set 1
        local.get 0
        i32.load offset=316
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=324
          i32.eqz
          if  ;; label = @4
            local.get 1
            if  ;; label = @5
              i32.const 0
              local.set 1
              local.get 2
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.const 2147483646
                i32.and
                local.set 3
                loop  ;; label = @7
                  local.get 4
                  i32.const 16
                  i32.add
                  local.tee 9
                  local.get 7
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 6
                  i32.load
                  local.tee 8
                  i32.load offset=20
                  i32.add
                  i32.const 1
                  i32.store8
                  local.get 4
                  local.get 8
                  i32.load offset=24
                  i32.add
                  i32.const 1
                  i32.store8
                  local.get 9
                  local.get 6
                  i32.load offset=4
                  local.tee 6
                  i32.load offset=20
                  i32.add
                  i32.const 1
                  i32.store8
                  local.get 4
                  local.get 6
                  i32.load offset=24
                  i32.add
                  i32.const 1
                  i32.store8
                  local.get 1
                  i32.const 2
                  i32.add
                  local.set 1
                  local.get 5
                  i32.const 2
                  i32.add
                  local.tee 5
                  local.get 3
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 2
              i32.const 1
              i32.and
              i32.eqz
              br_if 3 (;@2;)
              local.get 7
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.tee 1
              i32.load offset=20
              local.get 4
              i32.const 16
              i32.add
              i32.add
              i32.const 1
              i32.store8
              local.get 4
              local.get 1
              i32.load offset=24
              i32.add
              i32.const 1
              i32.store8
              br 3 (;@2;)
            end
            i32.const 0
            local.set 1
            local.get 2
            i32.const 4
            i32.ge_u
            if  ;; label = @5
              local.get 2
              i32.const 2147483644
              i32.and
              local.set 1
              loop  ;; label = @6
                local.get 7
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.tee 5
                i32.load offset=12
                i32.load offset=20
                local.set 6
                local.get 5
                i32.load offset=8
                i32.load offset=20
                local.set 8
                local.get 5
                i32.load offset=4
                i32.load offset=20
                local.set 9
                local.get 5
                i32.load
                i32.load offset=20
                local.get 4
                i32.const 16
                i32.add
                local.tee 5
                i32.add
                i32.const 1
                i32.store8
                local.get 5
                local.get 9
                i32.add
                i32.const 1
                i32.store8
                local.get 5
                local.get 8
                i32.add
                i32.const 1
                i32.store8
                local.get 5
                local.get 6
                i32.add
                i32.const 1
                i32.store8
                local.get 3
                i32.const 4
                i32.add
                local.tee 3
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 1
              local.get 2
              i32.eq
              br_if 3 (;@2;)
            end
            loop  ;; label = @5
              local.get 7
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.load offset=20
              local.get 4
              i32.const 16
              i32.add
              i32.add
              i32.const 1
              i32.store8
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
          i32.const 0
          local.set 1
          local.get 2
          i32.const 4
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 2147483644
            i32.and
            local.set 1
            loop  ;; label = @5
              local.get 7
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.tee 5
              i32.load offset=12
              i32.load offset=24
              local.set 6
              local.get 5
              i32.load offset=8
              i32.load offset=24
              local.set 8
              local.get 5
              i32.load offset=4
              i32.load offset=24
              local.set 9
              local.get 4
              local.get 5
              i32.load
              i32.load offset=24
              i32.add
              i32.const 1
              i32.store8
              local.get 4
              local.get 9
              i32.add
              i32.const 1
              i32.store8
              local.get 4
              local.get 8
              i32.add
              i32.const 1
              i32.store8
              local.get 4
              local.get 6
              i32.add
              i32.const 1
              i32.store8
              local.get 3
              i32.const 4
              i32.add
              local.tee 3
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 1
            local.get 2
            i32.eq
            br_if 2 (;@2;)
          end
          loop  ;; label = @4
            local.get 4
            local.get 7
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.load offset=24
            i32.add
            i32.const 1
            i32.store8
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 1
        local.get 2
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 2147483644
          i32.and
          local.set 1
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            local.tee 5
            i32.load offset=12
            i32.load offset=24
            local.set 6
            local.get 5
            i32.load offset=8
            i32.load offset=24
            local.set 8
            local.get 5
            i32.load offset=4
            i32.load offset=24
            local.set 9
            local.get 4
            local.get 5
            i32.load
            i32.load offset=24
            i32.add
            i32.const 1
            i32.store8
            local.get 4
            local.get 9
            i32.add
            i32.const 1
            i32.store8
            local.get 4
            local.get 8
            i32.add
            i32.const 1
            i32.store8
            local.get 4
            local.get 6
            i32.add
            i32.const 1
            i32.store8
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 1
          local.get 2
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 4
          local.get 7
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.load offset=24
          i32.add
          i32.const 1
          i32.store8
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.load8_s offset=15
      local.get 4
      i32.load8_s offset=31
      local.get 4
      i32.load8_s offset=14
      local.get 4
      i32.load8_s offset=30
      local.get 4
      i32.load8_s offset=13
      local.get 4
      i32.load8_s offset=29
      local.get 4
      i32.load8_s offset=12
      local.get 4
      i32.load8_s offset=28
      local.get 4
      i32.load8_s offset=11
      local.get 4
      i32.load8_s offset=27
      local.get 4
      i32.load8_s offset=10
      local.get 4
      i32.load8_s offset=26
      local.get 4
      i32.load8_s offset=9
      local.get 4
      i32.load8_s offset=25
      local.get 4
      i32.load8_s offset=8
      local.get 4
      i32.load8_s offset=24
      local.get 4
      i32.load8_s offset=7
      local.get 4
      i32.load8_s offset=23
      local.get 4
      i32.load8_s offset=6
      local.get 4
      i32.load8_s offset=22
      local.get 4
      i32.load8_s offset=5
      local.get 4
      i32.load8_s offset=21
      local.get 4
      i32.load8_s offset=4
      local.get 4
      i32.load8_s offset=20
      local.get 4
      i32.load8_s offset=3
      local.get 4
      i32.load8_s offset=19
      local.get 4
      i32.load8_s offset=2
      local.get 4
      i32.load8_s offset=18
      local.get 4
      i32.load8_s offset=1
      local.get 4
      i32.load8_s offset=17
      local.get 4
      i32.load8_s
      local.get 4
      i32.load8_s offset=16
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      i32.add
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      i32.const 255
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 3
      i32.store offset=4
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      i32.const 204
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 3
      i32.store offset=4
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 2
      i32.const 1
      i32.shl
      i32.const 2
      i32.add
      local.tee 2
      i32.const 8
      i32.shr_u
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 3
      i32.store offset=4
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 2
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.const 152
      i32.add
      local.set 3
      local.get 0
      i32.const 136
      i32.add
      local.set 7
      local.get 0
      i32.const 120
      i32.add
      local.set 5
      i32.const 0
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.const 16
          i32.add
          local.get 1
          i32.add
          i32.load8_u
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=24
          local.tee 2
          local.get 2
          i32.load
          local.tee 6
          i32.const 1
          i32.add
          i32.store
          local.get 6
          local.get 1
          i32.store8
          local.get 2
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 6
          i32.store offset=4
          block  ;; label = @4
            local.get 6
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.load offset=12
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.tee 2
            i32.const 24
            i32.store offset=20
            local.get 0
            local.get 2
            i32.load
            call_indirect (type 0)
          end
          local.get 1
          local.get 5
          i32.add
          i32.load8_u
          local.set 6
          local.get 1
          local.get 7
          i32.add
          i32.load8_u
          local.set 8
          local.get 0
          i32.load offset=24
          local.tee 2
          local.get 2
          i32.load
          local.tee 9
          i32.const 1
          i32.add
          i32.store
          local.get 9
          local.get 6
          local.get 8
          i32.const 4
          i32.shl
          i32.add
          i32.store8
          local.get 2
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 6
          i32.store offset=4
          local.get 6
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 2
          i32.const 24
          i32.store offset=20
          local.get 0
          local.get 2
          i32.load
          call_indirect (type 0)
        end
        block  ;; label = @3
          local.get 1
          local.get 4
          i32.add
          i32.load8_u
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=24
          local.tee 2
          local.get 2
          i32.load
          local.tee 6
          i32.const 1
          i32.add
          i32.store
          local.get 6
          local.get 1
          i32.const 16
          i32.or
          i32.store8
          local.get 2
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 6
          i32.store offset=4
          block  ;; label = @4
            local.get 6
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.load offset=12
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.tee 2
            i32.const 24
            i32.store offset=20
            local.get 0
            local.get 2
            i32.load
            call_indirect (type 0)
          end
          local.get 1
          local.get 3
          i32.add
          i32.load8_u
          local.set 6
          local.get 0
          i32.load offset=24
          local.tee 2
          local.get 2
          i32.load
          local.tee 8
          i32.const 1
          i32.add
          i32.store
          local.get 8
          local.get 6
          i32.store8
          local.get 2
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 6
          i32.store offset=4
          local.get 6
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 2
          i32.const 24
          i32.store offset=20
          local.get 0
          local.get 2
          i32.load
          call_indirect (type 0)
        end
        local.get 1
        i32.const 1
        i32.add
        local.tee 1
        i32.const 16
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=200
    local.get 10
    i32.load offset=28
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 255
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 221
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 0
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 2
      i32.const 1
      i32.add
      i32.store
      local.get 2
      i32.const 4
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=200
      local.set 2
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 2
      i32.const 8
      i32.shr_u
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 3
      i32.store offset=4
      block  ;; label = @2
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 3
      i32.const 1
      i32.add
      i32.store
      local.get 3
      local.get 2
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 10
      local.get 0
      i32.load offset=200
      i32.store offset=28
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 2
    i32.const 1
    i32.add
    i32.store
    local.get 2
    i32.const 255
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 2
    i32.const 1
    i32.add
    i32.store
    local.get 2
    i32.const 218
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=244
    local.set 2
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.const 1
    i32.shl
    i32.const 6
    i32.add
    local.tee 2
    i32.const 8
    i32.shr_u
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 3
    i32.store offset=4
    block  ;; label = @1
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=244
    local.set 2
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=244
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.const 248
      i32.add
      local.set 10
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 10
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 7
        i32.load
        local.set 3
        local.get 0
        i32.load offset=24
        local.tee 1
        local.get 1
        i32.load
        local.tee 5
        i32.const 1
        i32.add
        i32.store
        local.get 5
        local.get 3
        i32.store8
        local.get 1
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 3
        i32.store offset=4
        block  ;; label = @3
          local.get 3
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 1
          i32.const 24
          i32.store offset=20
          local.get 0
          local.get 1
          i32.load
          call_indirect (type 0)
        end
        i32.const 0
        local.set 5
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 0
          i32.load offset=316
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 0
          i32.load offset=324
          br_if 0 (;@3;)
          drop
          local.get 7
          i32.load offset=20
          i32.const 4
          i32.shl
        end
        local.set 3
        local.get 0
        i32.load offset=320
        if  ;; label = @3
          local.get 7
          i32.load offset=24
          local.set 5
        end
        local.get 0
        i32.load offset=24
        local.tee 1
        local.get 1
        i32.load
        local.tee 7
        i32.const 1
        i32.add
        i32.store
        local.get 7
        local.get 3
        local.get 5
        i32.add
        i32.store8
        local.get 1
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 3
        i32.store offset=4
        block  ;; label = @3
          local.get 3
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 1
          i32.const 24
          i32.store offset=20
          local.get 0
          local.get 1
          i32.load
          call_indirect (type 0)
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=244
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=316
    local.set 2
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=320
    local.set 2
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=328
    local.set 2
    local.get 0
    i32.load offset=324
    local.set 3
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 7
    i32.const 1
    i32.add
    i32.store
    local.get 7
    local.get 2
    local.get 3
    i32.const 4
    i32.shl
    i32.add
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 8075
  ;; Public source: write_file_trailer | third_party/externals/libjpeg-turbo/src/jcmarker.c | match: exact
  ;; Initial table slot: 4931
  (func $fn_8075 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 2
    i32.const 1
    i32.add
    i32.store
    local.get 2
    i32.const 255
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 2
    i32.const 1
    i32.add
    i32.store
    local.get 2
    i32.const 217
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end)
  ;; Function 8076
  ;; Public source: write_tables_only | third_party/externals/libjpeg-turbo/src/jcmarker.c | match: exact
  ;; Initial table slot: 4930
  (func $fn_8076 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 2
    i32.const 1
    i32.add
    i32.store
    local.get 2
    i32.const 255
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 2
    i32.const 1
    i32.add
    i32.store
    local.get 2
    i32.const 216
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=72
    if  ;; label = @1
      local.get 0
      i32.const 0
      call $fn_1938
      drop
    end
    local.get 0
    i32.load offset=76
    if  ;; label = @1
      local.get 0
      i32.const 1
      call $fn_1938
      drop
    end
    local.get 0
    i32.load offset=80
    if  ;; label = @1
      local.get 0
      i32.const 2
      call $fn_1938
      drop
    end
    local.get 0
    i32.load offset=84
    if  ;; label = @1
      local.get 0
      i32.const 3
      call $fn_1938
      drop
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=180
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=88
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.const 0
        call $fn_1091
      end
      local.get 0
      i32.load offset=104
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.const 1
        call $fn_1091
      end
      local.get 0
      i32.load offset=92
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.const 0
        call $fn_1091
      end
      local.get 0
      i32.load offset=108
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.const 1
        call $fn_1091
      end
      local.get 0
      i32.load offset=96
      if  ;; label = @2
        local.get 0
        i32.const 2
        i32.const 0
        call $fn_1091
      end
      local.get 0
      i32.load offset=112
      if  ;; label = @2
        local.get 0
        i32.const 2
        i32.const 1
        call $fn_1091
      end
      local.get 0
      i32.load offset=100
      if  ;; label = @2
        local.get 0
        i32.const 3
        i32.const 0
        call $fn_1091
      end
      local.get 0
      i32.load offset=116
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 3
      i32.const 1
      call $fn_1091
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 2
    i32.const 1
    i32.add
    i32.store
    local.get 2
    i32.const 255
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 2
    i32.const 1
    i32.add
    i32.store
    local.get 2
    i32.const 217
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end)
  ;; Function 8077
  ;; Public source: write_marker_header | third_party/externals/libjpeg-turbo/src/jcmarker.c | match: exact
  ;; Initial table slot: 4929
  (func $fn_8077 (type 4) (param i32 i32 i32)
    (local i32 i32)
    local.get 2
    i32.const 65534
    i32.ge_u
    if  ;; label = @1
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
    local.get 0
    i32.load offset=24
    local.tee 3
    local.get 3
    i32.load
    local.tee 4
    i32.const 1
    i32.add
    i32.store
    local.get 4
    i32.const 255
    i32.store8
    local.get 3
    local.get 3
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 4
    i32.store offset=4
    block  ;; label = @1
      local.get 4
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 3
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 3
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 3
    local.get 3
    i32.load
    local.tee 4
    i32.const 1
    i32.add
    i32.store
    local.get 4
    local.get 1
    i32.store8
    local.get 3
    local.get 3
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 1
    i32.store offset=4
    block  ;; label = @1
      local.get 1
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.const 2
    i32.add
    local.tee 2
    i32.const 8
    i32.shr_u
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 3
    i32.store offset=4
    block  ;; label = @1
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end)
  ;; Function 8078
  ;; Public source: write_marker_byte | third_party/externals/libjpeg-turbo/src/jcmarker.c | match: exact
  ;; Initial table slot: 4928
  (func $fn_8078 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 2
    local.get 2
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 1
    i32.store8
    local.get 2
    local.get 2
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 1
    i32.store offset=4
    block  ;; label = @1
      local.get 1
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end)
  ;; Function 8079
  ;; Public source: portable::exclusion(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 277
  (func $fn_8079 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 8
    f32x4.add
    local.get 4
    local.get 8
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.sub
    local.get 5
    local.get 9
    f32x4.add
    local.get 5
    local.get 9
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.sub
    local.get 6
    local.get 10
    f32x4.add
    local.get 6
    local.get 10
    f32x4.mul
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.sub
    local.get 7
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.get 11
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8080
  ;; Public source: alloc_barray | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: exact
  ;; Initial table slot: 4924
  (func $fn_8080 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 999999988
    local.get 2
    i32.const 7
    i32.shl
    local.tee 10
    i32.div_u
    local.set 4
    local.get 0
    i32.load offset=4
    local.get 10
    i32.const 999999989
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 5
      i32.const 70
      i32.store offset=20
      local.get 0
      local.get 5
      i32.load
      call_indirect (type 0)
    end
    local.get 4
    local.get 3
    local.get 3
    local.get 4
    i32.gt_s
    select
    local.tee 4
    i32.store offset=80
    local.get 0
    local.get 1
    local.get 3
    i32.const 2
    i32.shl
    call $fn_1454
    local.set 7
    local.get 3
    if  ;; label = @1
      local.get 7
      i32.const 12
      i32.add
      local.set 11
      local.get 7
      i32.const 8
      i32.add
      local.set 12
      local.get 7
      i32.const 4
      i32.add
      local.set 13
      i32.const 0
      local.set 5
      local.get 2
      i32.const 7
      i32.shl
      local.set 9
      loop  ;; label = @2
        local.get 0
        local.get 1
        local.get 10
        local.get 4
        local.get 3
        local.get 5
        i32.sub
        local.tee 2
        local.get 2
        local.get 4
        i32.gt_u
        select
        local.tee 4
        i32.mul
        call $fn_1939
        local.set 2
        block  ;; label = @3
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 8
          local.get 4
          local.set 6
          local.get 4
          i32.const 3
          i32.and
          local.tee 14
          if  ;; label = @4
            loop  ;; label = @5
              local.get 7
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              local.get 2
              i32.store
              local.get 6
              i32.const 1
              i32.sub
              local.set 6
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 2
              local.get 9
              i32.add
              local.set 2
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 14
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 7
            local.get 5
            i32.const 2
            i32.shl
            local.tee 8
            i32.add
            local.get 2
            i32.store
            local.get 8
            local.get 13
            i32.add
            local.get 2
            local.get 9
            i32.add
            local.tee 2
            i32.store
            local.get 8
            local.get 12
            i32.add
            local.get 2
            local.get 9
            i32.add
            local.tee 2
            i32.store
            local.get 8
            local.get 11
            i32.add
            local.get 2
            local.get 9
            i32.add
            local.tee 2
            i32.store
            local.get 2
            local.get 9
            i32.add
            local.set 2
            local.get 5
            i32.const 4
            i32.add
            local.set 5
            local.get 6
            i32.const 4
            i32.sub
            local.tee 6
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 5
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 7)
  ;; Function 8081
  ;; Public source: request_virt_sarray | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: exact
  ;; Initial table slot: 4923
  (func $fn_8081 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const 1
    local.set 6
    local.get 0
    i32.load offset=4
    local.set 7
    local.get 0
    local.get 1
    i32.const 1
    i32.ne
    if (result i32)  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      local.get 1
      i32.store offset=24
      local.get 6
      i32.const 14
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
      local.get 1
    else
      i32.const 1
    end
    i32.const 128
    call $fn_1454
    local.tee 0
    i32.const 0
    i32.store offset=40
    local.get 0
    local.get 2
    i32.store offset=32
    local.get 0
    local.get 5
    i32.store offset=12
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 4
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    local.get 7
    i32.load offset=68
    i32.store offset=44
    local.get 7
    local.get 0
    i32.store offset=68
    local.get 0)
  ;; Function 8082
  ;; Public source: request_virt_barray | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: exact
  ;; Initial table slot: 4922
  (func $fn_8082 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    i32.const 1
    local.set 6
    local.get 0
    i32.load offset=4
    local.set 7
    local.get 0
    local.get 1
    i32.const 1
    i32.ne
    if (result i32)  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      local.get 1
      i32.store offset=24
      local.get 6
      i32.const 14
      i32.store offset=20
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
      local.get 1
    else
      i32.const 1
    end
    i32.const 128
    call $fn_1454
    local.tee 0
    i32.const 0
    i32.store offset=40
    local.get 0
    local.get 2
    i32.store offset=32
    local.get 0
    local.get 5
    i32.store offset=12
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 4
    i32.store offset=4
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    local.get 7
    i32.load offset=72
    i32.store offset=44
    local.get 7
    local.get 0
    i32.store offset=72
    local.get 0)
  ;; Function 8083
  ;; Public source: realize_virt_arrays | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: exact
  ;; Initial table slot: 4921
  (func $fn_8083 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 212
    i32.const 56
    local.get 0
    i32.load offset=16
    select
    i32.add
    i32.load
    local.set 5
    local.get 0
    i32.load offset=4
    local.tee 9
    i32.load offset=68
    local.tee 1
    if  ;; label = @1
      local.get 5
      i32.const 8
      i32.gt_s
      local.set 4
      loop  ;; label = @2
        local.get 1
        i32.load
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 6
          local.get 1
          i32.load offset=12
          i32.mul
          local.get 4
          i32.shl
          local.set 7
          local.get 6
          local.get 1
          i32.load offset=4
          i32.mul
          local.get 4
          i32.shl
          local.tee 6
          local.get 3
          i32.const -1
          i32.xor
          i32.gt_u
          if  ;; label = @4
            local.get 0
            i32.load
            i64.const 42949673014
            i64.store offset=20 align=4
            local.get 0
            local.get 0
            i32.load
            i32.load
            call_indirect (type 0)
          end
          local.get 3
          local.get 6
          i32.add
          local.set 3
          local.get 2
          local.get 7
          i32.add
          local.set 2
        end
        local.get 1
        i32.load offset=44
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 9
    i32.load offset=72
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 4
          local.get 1
          i32.load offset=12
          i32.mul
          i32.const 7
          i32.shl
          local.set 6
          local.get 1
          i32.load offset=4
          local.get 4
          i32.mul
          i32.const 7
          i32.shl
          local.tee 4
          local.get 3
          i32.const -1
          i32.xor
          i32.gt_u
          if  ;; label = @4
            local.get 0
            i32.load
            i64.const 47244640310
            i64.store offset=20 align=4
            local.get 0
            local.get 0
            i32.load
            i32.load
            call_indirect (type 0)
          end
          local.get 3
          local.get 4
          i32.add
          local.set 3
          local.get 2
          local.get 6
          i32.add
          local.set 2
        end
        local.get 1
        i32.load offset=44
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1000000000
      local.set 10
      local.get 3
      local.get 0
      i32.load offset=4
      i32.load offset=44
      local.tee 1
      local.get 9
      i32.load offset=76
      i32.sub
      local.tee 4
      i32.const 0
      local.get 1
      local.get 4
      i32.ge_u
      select
      local.get 3
      local.get 1
      select
      local.tee 1
      i32.gt_u
      if  ;; label = @2
        i32.const 1
        local.get 1
        local.get 2
        i32.div_u
        local.get 1
        local.get 2
        i32.lt_u
        select
        local.set 10
      end
      local.get 9
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.load
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 10
              local.get 1
              i32.load offset=4
              local.tee 3
              i32.const 1
              i32.sub
              local.get 1
              i32.load offset=12
              local.tee 2
              i32.div_u
              i32.const 1
              i32.add
              i32.ge_u
              if  ;; label = @6
                local.get 1
                local.get 3
                i32.store offset=16
                br 1 (;@5;)
              end
              local.get 1
              local.get 2
              local.get 10
              i32.mul
              i32.store offset=16
              local.get 1
              i32.load offset=8
              drop
              local.get 0
              i32.load
              local.tee 2
              i32.const 49
              i32.store offset=20
              local.get 0
              local.get 2
              i32.load
              call_indirect (type 0)
              local.get 1
              i32.const 1
              i32.store offset=40
              local.get 1
              i32.load offset=16
              local.set 3
            end
            local.get 1
            local.get 0
            i32.const 1
            local.get 1
            i32.load offset=8
            local.get 3
            call $fn_4560
            i32.store
            local.get 9
            i32.load offset=80
            local.set 2
            local.get 1
            i32.const 0
            i32.store offset=36
            local.get 1
            i64.const 0
            i64.store offset=24 align=4
            local.get 1
            local.get 2
            i32.store offset=20
          end
          local.get 1
          i32.load offset=44
          local.tee 1
          br_if 0 (;@3;)
        end
      end
      local.get 9
      i32.load offset=72
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 4
        i32.load
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 10
            local.get 4
            i32.load offset=4
            local.tee 6
            i32.const 1
            i32.sub
            local.get 4
            i32.load offset=12
            local.tee 2
            i32.div_u
            i32.const 1
            i32.add
            i32.ge_u
            if  ;; label = @5
              local.get 4
              local.get 6
              i32.store offset=16
              br 1 (;@4;)
            end
            local.get 4
            local.get 2
            local.get 10
            i32.mul
            i32.store offset=16
            local.get 4
            i32.load offset=8
            drop
            local.get 0
            i32.load
            local.tee 2
            i32.const 49
            i32.store offset=20
            local.get 0
            local.get 2
            i32.load
            call_indirect (type 0)
            local.get 4
            i32.const 1
            i32.store offset=40
            local.get 4
            i32.load offset=16
            local.set 6
          end
          i32.const 999999988
          local.get 4
          i32.load offset=8
          i32.const 7
          i32.shl
          local.tee 7
          i32.div_u
          local.set 2
          local.get 0
          i32.load offset=4
          local.get 7
          i32.const 999999989
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.load
            local.tee 1
            i32.const 70
            i32.store offset=20
            local.get 0
            local.get 1
            i32.load
            call_indirect (type 0)
          end
          local.get 2
          local.get 6
          local.get 2
          local.get 6
          i32.lt_s
          select
          local.tee 2
          i32.store offset=80
          local.get 0
          i32.const 1
          local.get 6
          i32.const 2
          i32.shl
          call $fn_1454
          local.set 11
          local.get 6
          if  ;; label = @4
            local.get 11
            i32.const 12
            i32.add
            local.set 13
            local.get 11
            i32.const 8
            i32.add
            local.set 14
            local.get 11
            i32.const 4
            i32.add
            local.set 15
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 0
              i32.load offset=4
              local.set 3
              local.get 2
              local.get 6
              local.get 1
              i32.sub
              local.tee 5
              local.get 2
              local.get 5
              i32.lt_u
              select
              local.tee 2
              local.get 7
              i32.mul
              local.tee 8
              i32.const 1000000001
              i32.ge_u
              if  ;; label = @6
                local.get 0
                i32.load
                i64.const 34359738422
                i64.store offset=20 align=4
                local.get 0
                local.get 0
                i32.load
                i32.load
                call_indirect (type 0)
              end
              local.get 8
              i32.const 19
              i32.or
              local.tee 12
              i32.const 1000000001
              i32.ge_u
              if  ;; label = @6
                local.get 0
                i32.load
                i64.const 12884901942
                i64.store offset=20 align=4
                local.get 0
                local.get 0
                i32.load
                i32.load
                call_indirect (type 0)
              end
              local.get 12
              call $malloc
              local.tee 5
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load
                i64.const 17179869238
                i64.store offset=20 align=4
                local.get 0
                local.get 0
                i32.load
                i32.load
                call_indirect (type 0)
              end
              local.get 3
              local.get 3
              i32.load offset=76
              local.get 12
              i32.add
              i32.store offset=76
              local.get 3
              i32.load offset=64
              local.set 12
              local.get 5
              i32.const 0
              i32.store offset=8
              local.get 5
              local.get 8
              i32.store offset=4
              local.get 5
              local.get 12
              i32.store
              local.get 3
              local.get 5
              i32.store offset=64
              block  ;; label = @6
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                i32.const 0
                local.set 8
                local.get 5
                i32.const 12
                i32.add
                local.tee 5
                i32.const 8
                local.get 5
                i32.const 7
                i32.and
                local.tee 5
                i32.sub
                i32.const 0
                local.get 5
                select
                i32.add
                local.set 3
                local.get 2
                local.set 5
                local.get 2
                i32.const 3
                i32.and
                local.tee 12
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 11
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 3
                    i32.store
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.set 5
                    local.get 1
                    i32.const 1
                    i32.add
                    local.set 1
                    local.get 3
                    local.get 7
                    i32.add
                    local.set 3
                    local.get 8
                    i32.const 1
                    i32.add
                    local.tee 8
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                i32.const 4
                i32.lt_u
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 11
                  local.get 1
                  i32.const 2
                  i32.shl
                  local.tee 8
                  i32.add
                  local.get 3
                  i32.store
                  local.get 8
                  local.get 15
                  i32.add
                  local.get 3
                  local.get 7
                  i32.add
                  local.tee 3
                  i32.store
                  local.get 8
                  local.get 14
                  i32.add
                  local.get 3
                  local.get 7
                  i32.add
                  local.tee 3
                  i32.store
                  local.get 8
                  local.get 13
                  i32.add
                  local.get 3
                  local.get 7
                  i32.add
                  local.tee 3
                  i32.store
                  local.get 3
                  local.get 7
                  i32.add
                  local.set 3
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 5
                  i32.const 4
                  i32.sub
                  local.tee 5
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              local.get 6
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 4
          local.get 11
          i32.store
          local.get 9
          i32.load offset=80
          local.set 2
          local.get 4
          i32.const 0
          i32.store offset=36
          local.get 4
          i64.const 0
          i64.store offset=24 align=4
          local.get 4
          local.get 2
          i32.store offset=20
        end
        local.get 4
        i32.load offset=44
        local.tee 4
        br_if 0 (;@2;)
      end
    end)
  ;; Function 8084
  ;; Public source: access_virt_sarray | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: exact
  ;; Initial table slot: 4920
  (func $fn_8084 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 212
    i32.const 56
    local.get 0
    i32.load offset=16
    select
    i32.add
    i32.load
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 3
        i32.add
        local.tee 5
        local.get 1
        i32.load offset=4
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.load offset=12
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      local.tee 3
      i32.const 22
      i32.store offset=20
      local.get 0
      local.get 3
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      local.tee 3
      local.get 2
      i32.le_u
      if  ;; label = @2
        local.get 5
        local.get 1
        i32.load offset=16
        local.get 3
        i32.add
        i32.le_u
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=40
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 3
        i32.const 69
        i32.store offset=20
        local.get 0
        local.get 3
        i32.load
        call_indirect (type 0)
      end
      local.get 1
      i32.load offset=36
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 1
        call $fn_4559
        local.get 1
        i32.const 0
        i32.store offset=36
      end
      local.get 1
      local.get 1
      i32.load offset=24
      local.get 2
      i32.ge_u
      if (result i32)  ;; label = @2
        local.get 5
        local.get 1
        i32.load offset=16
        i32.sub
        local.tee 3
        i32.const 0
        local.get 3
        i32.const 0
        i32.gt_s
        select
      else
        local.get 2
      end
      i32.store offset=24
      local.get 0
      local.get 1
      i32.const 0
      call $fn_4559
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=28
          local.tee 3
          local.get 5
          i32.ge_u
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.gt_u
                  if  ;; label = @8
                    local.get 4
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 0
                    i32.load
                    local.tee 3
                    i32.const 22
                    i32.store offset=20
                    local.get 0
                    local.get 3
                    i32.load
                    call_indirect (type 0)
                    local.get 2
                    local.set 3
                    br 3 (;@5;)
                  end
                  local.get 4
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
                local.get 2
                local.set 3
              end
              local.get 1
              i32.load offset=32
              br_if 1 (;@4;)
              local.get 0
              i32.load
              local.tee 3
              i32.const 22
              i32.store offset=20
              local.get 0
              local.get 3
              i32.load
              call_indirect (type 0)
              br 4 (;@1;)
            end
            local.get 1
            local.get 5
            i32.store offset=28
            local.get 1
            i32.load offset=32
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 3
          local.get 1
          i32.load offset=24
          local.tee 3
          i32.sub
          local.tee 0
          local.get 5
          local.get 3
          i32.sub
          local.tee 5
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          local.get 6
          i32.const 8
          i32.gt_s
          i32.shl
          local.set 3
          loop  ;; label = @4
            local.get 1
            i32.load
            local.get 0
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 6
            local.get 3
            if  ;; label = @5
              local.get 6
              i32.const 0
              local.get 3
              memory.fill
            end
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 1
      i32.store offset=36
    end
    local.get 1
    i32.load
    local.get 2
    local.get 1
    i32.load offset=24
    i32.sub
    i32.const 2
    i32.shl
    i32.add)
  ;; Function 8085
  ;; Public source: access_virt_barray | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: exact
  ;; Initial table slot: 4919
  (func $fn_8085 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 3
        i32.add
        local.tee 8
        local.get 1
        i32.load offset=4
        i32.gt_u
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.load offset=12
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      local.tee 3
      i32.const 22
      i32.store offset=20
      local.get 0
      local.get 3
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=24
      local.tee 3
      local.get 2
      i32.le_u
      if  ;; label = @2
        local.get 8
        local.get 1
        i32.load offset=16
        local.get 3
        i32.add
        i32.le_u
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=40
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load
        local.tee 3
        i32.const 69
        i32.store offset=20
        local.get 0
        local.get 3
        i32.load
        call_indirect (type 0)
      end
      local.get 1
      i32.load offset=36
      if  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=16
          local.tee 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          i32.const 48
          i32.add
          local.set 9
          local.get 1
          i32.load offset=8
          i32.const 7
          i32.shl
          local.tee 10
          local.get 1
          i32.load offset=24
          i32.mul
          local.set 7
          local.get 1
          i32.load offset=20
          local.set 5
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 5
            local.get 6
            local.get 3
            i32.sub
            local.tee 6
            local.get 5
            local.get 6
            i32.lt_s
            select
            local.tee 5
            local.get 1
            i32.load offset=28
            local.get 1
            i32.load offset=24
            local.get 3
            i32.add
            local.tee 6
            i32.sub
            local.tee 11
            local.get 5
            local.get 11
            i32.lt_s
            select
            local.tee 5
            local.get 1
            i32.load offset=4
            local.get 6
            i32.sub
            local.tee 6
            local.get 5
            local.get 6
            i32.lt_s
            select
            local.tee 5
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 0
            local.get 9
            local.get 1
            i32.load
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 7
            local.get 5
            local.get 10
            i32.mul
            local.tee 5
            local.get 1
            i32.load offset=52
            call_indirect (type 9)
            local.get 5
            local.get 7
            i32.add
            local.set 7
            local.get 1
            i32.load offset=20
            local.tee 5
            local.get 3
            i32.add
            local.tee 3
            local.get 1
            i32.load offset=16
            local.tee 6
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 0
        i32.store offset=36
      end
      i32.const 0
      local.set 3
      local.get 1
      local.get 2
      local.get 8
      local.get 1
      i32.load offset=16
      local.tee 6
      i32.sub
      local.tee 7
      i32.const 0
      local.get 7
      i32.const 0
      i32.gt_s
      select
      local.get 2
      local.get 1
      i32.load offset=24
      i32.gt_u
      select
      local.tee 7
      i32.store offset=24
      local.get 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 48
      i32.add
      local.set 9
      local.get 1
      i32.load offset=8
      i32.const 7
      i32.shl
      local.tee 10
      local.get 7
      i32.mul
      local.set 7
      local.get 1
      i32.load offset=20
      local.set 5
      loop  ;; label = @2
        local.get 5
        local.get 6
        local.get 3
        i32.sub
        local.tee 6
        local.get 5
        local.get 6
        i32.lt_s
        select
        local.tee 5
        local.get 1
        i32.load offset=28
        local.get 1
        i32.load offset=24
        local.get 3
        i32.add
        local.tee 6
        i32.sub
        local.tee 11
        local.get 5
        local.get 11
        i32.lt_s
        select
        local.tee 5
        local.get 1
        i32.load offset=4
        local.get 6
        i32.sub
        local.tee 6
        local.get 5
        local.get 6
        i32.lt_s
        select
        local.tee 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        local.get 9
        local.get 1
        i32.load
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 7
        local.get 5
        local.get 10
        i32.mul
        local.tee 5
        local.get 1
        i32.load offset=48
        call_indirect (type 9)
        local.get 5
        local.get 7
        i32.add
        local.set 7
        local.get 1
        i32.load offset=20
        local.tee 5
        local.get 3
        i32.add
        local.tee 3
        local.get 1
        i32.load offset=16
        local.tee 6
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=28
          local.tee 3
          local.get 8
          i32.ge_u
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.gt_u
                  if  ;; label = @8
                    local.get 4
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 0
                    i32.load
                    local.tee 3
                    i32.const 22
                    i32.store offset=20
                    local.get 0
                    local.get 3
                    i32.load
                    call_indirect (type 0)
                    local.get 2
                    local.set 3
                    br 3 (;@5;)
                  end
                  local.get 4
                  br_if 2 (;@5;)
                  br 1 (;@6;)
                end
                local.get 2
                local.set 3
              end
              local.get 1
              i32.load offset=32
              br_if 1 (;@4;)
              local.get 0
              i32.load
              local.tee 3
              i32.const 22
              i32.store offset=20
              local.get 0
              local.get 3
              i32.load
              call_indirect (type 0)
              br 4 (;@1;)
            end
            local.get 1
            local.get 8
            i32.store offset=28
            local.get 1
            i32.load offset=32
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 3
          local.get 1
          i32.load offset=24
          local.tee 0
          i32.sub
          local.tee 3
          local.get 8
          local.get 0
          i32.sub
          local.tee 7
          i32.ge_u
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          i32.const 7
          i32.shl
          local.set 0
          loop  ;; label = @4
            local.get 1
            i32.load
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 5
            local.get 0
            if  ;; label = @5
              local.get 5
              i32.const 0
              local.get 0
              memory.fill
            end
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.const 1
      i32.store offset=36
    end
    local.get 1
    i32.load
    local.get 2
    local.get 1
    i32.load offset=24
    i32.sub
    i32.const 2
    i32.shl
    i32.add)
  ;; Function 8086
  ;; Public source: self_destruct | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: exact
  ;; Initial table slot: 4917
  (func $fn_8086 (type 0) (param i32)
    local.get 0
    i32.const 1
    call $fn_3076
    local.get 0
    i32.const 0
    call $fn_3076
    local.get 0
    i32.load offset=4
    call $free
    local.get 0
    i32.const 0
    i32.store offset=4)
  ;; Function 8087
  ;; Public source: portable::difference(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 276
  (func $fn_8087 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 8
    f32x4.add
    local.get 7
    local.get 8
    f32x4.mul
    local.get 4
    local.get 11
    f32x4.mul
    f32x4.pmin
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.sub
    local.get 5
    local.get 9
    f32x4.add
    local.get 7
    local.get 9
    f32x4.mul
    local.get 5
    local.get 11
    f32x4.mul
    f32x4.pmin
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.sub
    local.get 6
    local.get 10
    f32x4.add
    local.get 7
    local.get 10
    f32x4.mul
    local.get 6
    local.get 11
    f32x4.mul
    f32x4.pmin
    local.tee 4
    local.get 4
    f32x4.add
    f32x4.sub
    local.get 7
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.get 11
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8088
  ;; Public source: SkEncoder::~SkEncoder() | src/encode/SkJpegEncoderImpl.cpp (shared by several files) | match: exact
  ;; Initial table slot: 4915
  (func $fn_8088 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 1827236
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 8089
  ;; Initial table slot: 4914
  (func $fn_8089 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    i32.load offset=212
    i32.load
    local.set 2
    i32.const 1871220
    i32.const 0
    i32.store
    i32.const 1793
    local.get 2
    i32.const 1735
    i32.const 156
    call $host_b
    local.set 2
    i32.const 1871220
    i32.load
    local.set 1
    i32.const 1871220
    i32.const 0
    i32.store
    i32.const -1
    local.set 4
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
        local.get 5
        i32.const 12
        i32.add
        i32.eq
        if (result i32)  ;; label = @3
          local.get 1
          i32.load offset=4
        else
          i32.const 0
        end
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        global.set 1
      end
      global.get 1
      local.set 1
      local.get 4
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.store offset=4
        local.get 2
        local.get 5
        i32.const 12
        i32.add
        i32.store
        i32.const 0
        local.set 1
      end
      loop  ;; label = @2
        local.get 1
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=212
          local.tee 1
          i32.load offset=4
          local.set 3
          local.get 1
          i32.load
          local.set 1
          i32.const 1871220
          i32.const 0
          i32.store
          i32.const 4910
          local.get 1
          local.get 3
          call $host_d
          i32.const 1871220
          i32.load
          local.set 1
          i32.const 1871220
          i32.const 0
          i32.store
          i32.const -1
          local.set 4
          block  ;; label = @4
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1871224
            i32.load
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load
            local.get 5
            i32.const 12
            i32.add
            i32.eq
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=4
            else
              i32.const 0
            end
            local.tee 4
            i32.eqz
            br_if 3 (;@1;)
            local.get 3
            global.set 1
          end
          global.get 1
          local.set 1
          local.get 4
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
        end
      end
      local.get 5
      i32.const 16
      i32.add
      global.set 0
      local.get 2
      i32.eqz
      return
    end
    local.get 1
    local.get 3
    call $via_image_encode_to_bytes_484
    unreachable)
  ;; Function 8090
  ;; Initial table slot: 4913
  (func $fn_8090 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=212
    i32.load
    local.set 6
    i32.const 1871220
    i32.const 0
    i32.store
    i32.const 1793
    local.get 6
    i32.const 1735
    i32.const 156
    call $host_b
    local.set 6
    i32.const 1871220
    i32.load
    local.set 2
    i32.const 1871220
    i32.const 0
    i32.store
    i32.const -1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1871224
        i32.load
        local.tee 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.get 4
        i32.const 12
        i32.add
        i32.eq
        if (result i32)  ;; label = @3
          local.get 2
          i32.load offset=4
        else
          i32.const 0
        end
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 5
        global.set 1
      end
      global.get 1
      local.set 2
      local.get 3
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 6
        i32.const 1
        i32.store offset=4
        local.get 6
        local.get 4
        i32.const 12
        i32.add
        i32.store
        i32.const 0
        local.set 2
      end
      loop  ;; label = @2
        local.get 2
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.get 1
          i32.load
          i32.store offset=8
          local.get 0
          i32.load offset=212
          local.tee 2
          i32.load offset=4
          local.set 7
          local.get 2
          i32.load
          local.set 2
          i32.const 1871220
          i32.const 0
          i32.store
          i32.const 4907
          local.get 2
          local.get 7
          call $host_f
          i32.const 1871220
          i32.load
          local.set 2
          i32.const 1871220
          i32.const 0
          i32.store
          i32.const -1
          local.set 3
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1871224
            i32.load
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load
            local.get 4
            i32.const 12
            i32.add
            i32.eq
            if (result i32)  ;; label = @5
              local.get 2
              i32.load offset=4
            else
              i32.const 0
            end
            local.tee 3
            i32.eqz
            br_if 3 (;@1;)
            local.get 5
            global.set 1
          end
          global.get 1
          local.set 2
          local.get 3
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          i32.const 16
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=212
            i32.load
            local.set 2
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 4908
            local.get 2
            call $host_c
            i32.const 1871220
            i32.load
            local.set 2
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 3
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1871224
              i32.load
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load
              local.get 4
              i32.const 12
              i32.add
              i32.eq
              if (result i32)  ;; label = @6
                local.get 2
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 3
              i32.eqz
              br_if 4 (;@1;)
              local.get 5
              global.set 1
            end
            global.get 1
            local.set 2
            local.get 3
            i32.const 1
            i32.eq
            br_if 2 (;@2;)
          end
          local.get 0
          i32.load offset=212
          i32.load
          local.set 2
          i32.const 1871220
          i32.const 0
          i32.store
          i32.const 4909
          local.get 2
          local.get 4
          i32.const 8
          i32.add
          i32.const 1
          call $host_g
          i32.const 1871220
          i32.load
          local.set 2
          i32.const 1871220
          i32.const 0
          i32.store
          i32.const -1
          local.set 3
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1871224
            i32.load
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.load
            local.get 4
            i32.const 12
            i32.add
            i32.eq
            if (result i32)  ;; label = @5
              local.get 2
              i32.load offset=4
            else
              i32.const 0
            end
            local.tee 3
            i32.eqz
            br_if 3 (;@1;)
            local.get 5
            global.set 1
          end
          global.get 1
          local.set 2
          local.get 3
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
        end
      end
      local.get 4
      i32.const 16
      i32.add
      global.set 0
      local.get 6
      i32.eqz
      return
    end
    local.get 2
    local.get 5
    call $via_image_encode_to_bytes_484
    unreachable)
  ;; Function 8091
  ;; Initial table slot: 4912
  (func $fn_8091 (type 0) (param i32)
    local.get 0
    call $via_image_encode_to_bytes_3078
    call $free)
  ;; Function 8092
  ;; Public source: portable::darken(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 275
  (func $fn_8092 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 8
    f32x4.add
    local.get 7
    local.get 8
    f32x4.mul
    local.get 4
    local.get 11
    f32x4.mul
    f32x4.pmax
    f32x4.sub
    local.get 5
    local.get 9
    f32x4.add
    local.get 7
    local.get 9
    f32x4.mul
    local.get 5
    local.get 11
    f32x4.mul
    f32x4.pmax
    f32x4.sub
    local.get 6
    local.get 10
    f32x4.add
    local.get 7
    local.get 10
    f32x4.mul
    local.get 6
    local.get 11
    f32x4.mul
    f32x4.pmax
    f32x4.sub
    local.get 7
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.get 11
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8093
  ;; Public source: SkString* std::__2::vector<SkString, std::__2::allocator<SkString>>::__emplace_back_slow_path<char const*&, int>(char const*&, int&&) | src/encode/SkPngEncoderImpl.cpp | match: exact
  ;; Initial table slot: 4877
  (func $fn_8093 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load
      local.tee 4
      i32.sub
      local.tee 5
      i32.const 2
      i32.shr_s
      i32.const 1
      i32.add
      local.tee 3
      i32.const 1073741824
      i32.lt_u
      if  ;; label = @2
        i32.const 1073741823
        local.get 0
        i32.load offset=8
        local.get 4
        i32.sub
        local.tee 4
        i32.const 1
        i32.shr_s
        local.tee 6
        local.get 3
        local.get 3
        local.get 6
        i32.lt_u
        select
        local.get 4
        i32.const 2147483644
        i32.ge_u
        select
        local.tee 3
        i32.const 1073741824
        i32.ge_u
        br_if 1 (;@1;)
        local.get 3
        i32.const 2
        i32.shl
        local.tee 3
        call $allocate_or_abort_207
        local.tee 4
        local.get 3
        i32.add
        local.set 6
        local.get 4
        local.get 5
        i32.add
        local.get 1
        i32.load
        local.get 2
        i32.load
        call $fn_592
        local.tee 7
        local.get 0
        i32.load
        local.tee 2
        local.get 0
        i32.load offset=4
        local.tee 5
        i32.sub
        i32.add
        local.set 4
        local.get 2
        local.get 5
        i32.ne
        if  ;; label = @3
          local.get 2
          local.set 3
          local.get 4
          local.set 1
          loop  ;; label = @4
            local.get 1
            local.get 3
            call $fn_234
            i32.const 4
            i32.add
            local.set 1
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            local.get 2
            call $fn_209
            i32.const 4
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load
          local.set 2
        end
        local.get 0
        local.get 7
        i32.const 4
        i32.add
        local.tee 1
        i32.store offset=4
        local.get 0
        local.get 4
        i32.store
        local.get 0
        i32.load offset=8
        drop
        local.get 0
        local.get 6
        i32.store offset=8
        local.get 2
        if  ;; label = @3
          local.get 2
          call $free
        end
        local.get 1
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 8094
  ;; Public source: sk_write_fn(png_struct_def*, unsigned char*, unsigned long) | src/encode/SkPngEncoderImpl.cpp | match: exact
  ;; Initial table slot: 4905
  (func $fn_8094 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=188
    else
      i32.const 0
    end
    local.tee 3
    local.get 1
    local.get 2
    local.get 3
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 50434
      call $fn_284
      unreachable
    end)
  ;; Function 8095
  ;; Initial table slot: 4904
  (func $fn_8095 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i32.store
    i32.const 116747
    local.get 2
    call $fn_423
    local.get 0
    i32.const 1735
    i32.const 156
    call $fn_1782
    i32.const 1
    call $via_image_encode_to_bytes_484
    unreachable)
  ;; Function 8096
  ;; Public source: SkPngEncoderBase::~SkPngEncoderBase() | src/encode/SkPngEncoderBase.cpp | match: exact
  ;; Initial table slot: 4864
  (func $fn_8096 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1827180
    i32.store
    local.get 0
    i32.const -64
    i32.sub
    call $via_image_encode_to_bytes_466
    drop
    local.get 0
    i32.load8_u offset=60
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 40
      i32.add
      call $fn_211
      drop
    end
    local.get 0
    i32.load8_u offset=36
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 16
      i32.add
      call $fn_211
      drop
    end
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 1827236
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 8097
  ;; Public source: SkPngEncoderBase::onEncodeRows(int) | src/encode/SkPngEncoderBase.cpp | match: close
  ;; Initial table slot: 4866
  (func $fn_8097 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.load offset=20
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=24
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=8
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.const 40
        i32.add
        local.set 13
        local.get 0
        i32.const 16
        i32.add
        local.set 11
        local.get 0
        i32.load offset=8
        local.set 2
        loop  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 4
          i32.load offset=24
          local.get 2
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 5
            br 3 (;@1;)
          end
          local.get 4
          i32.load
          local.set 5
          local.get 4
          i32.const 8
          i32.add
          i32.const 0
          local.get 2
          local.get 4
          i32.load offset=4
          call $via_image_encode_to_bytes_1209
          local.get 0
          i32.load offset=4
          i32.load offset=12
          local.tee 4
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 4
          i32.const 2
          i32.shl
          i32.const 129760
          i32.add
          i32.load
          drop
          local.get 5
          i32.add
          local.tee 2
          local.set 8
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=4
                local.tee 4
                i32.load offset=12
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 0
                  i32.load offset=12
                  local.set 5
                  i32.const 130000
                  i32.load
                  drop
                  local.get 4
                  i32.load offset=20
                  local.tee 7
                  i32.const 0
                  i32.le_s
                  br_if 3 (;@4;)
                  i32.const 0
                  local.set 12
                  local.get 7
                  i32.const 16
                  i32.lt_u
                  br_if 1 (;@6;)
                  local.get 8
                  local.get 5
                  local.get 7
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.lt_u
                  local.get 2
                  local.get 7
                  i32.add
                  local.get 5
                  i32.gt_u
                  i32.and
                  br_if 1 (;@6;)
                  local.get 8
                  local.get 7
                  i32.const 2147483632
                  i32.and
                  local.tee 6
                  i32.add
                  local.set 4
                  local.get 5
                  local.get 6
                  i32.const 1
                  i32.shl
                  i32.add
                  local.set 2
                  i32.const 0
                  local.set 10
                  loop  ;; label = @8
                    local.get 5
                    local.get 10
                    i32.const 1
                    i32.shl
                    i32.add
                    local.tee 3
                    i32.const 0
                    i32.store8
                    local.get 3
                    i32.const 0
                    i32.store8 offset=30
                    local.get 3
                    i32.const 0
                    i32.store8 offset=28
                    local.get 3
                    i32.const 0
                    i32.store8 offset=26
                    local.get 3
                    i32.const 0
                    i32.store8 offset=24
                    local.get 3
                    i32.const 0
                    i32.store8 offset=22
                    local.get 3
                    i32.const 0
                    i32.store8 offset=20
                    local.get 3
                    i32.const 0
                    i32.store8 offset=18
                    local.get 3
                    i32.const 0
                    i32.store8 offset=16
                    local.get 3
                    i32.const 0
                    i32.store8 offset=14
                    local.get 3
                    i32.const 0
                    i32.store8 offset=12
                    local.get 3
                    i32.const 0
                    i32.store8 offset=10
                    local.get 3
                    i32.const 0
                    i32.store8 offset=8
                    local.get 3
                    i32.const 0
                    i32.store8 offset=6
                    local.get 3
                    i32.const 0
                    i32.store8 offset=4
                    local.get 3
                    i32.const 0
                    i32.store8 offset=2
                    local.get 3
                    i32.const 31
                    i32.add
                    local.get 8
                    local.get 10
                    i32.add
                    v128.load align=1
                    local.tee 14
                    v128.store8_lane 15
                    local.get 3
                    i32.const 29
                    i32.add
                    local.get 14
                    v128.store8_lane 14
                    local.get 3
                    i32.const 27
                    i32.add
                    local.get 14
                    v128.store8_lane 13
                    local.get 3
                    i32.const 25
                    i32.add
                    local.get 14
                    v128.store8_lane 12
                    local.get 3
                    i32.const 23
                    i32.add
                    local.get 14
                    v128.store8_lane 11
                    local.get 3
                    i32.const 21
                    i32.add
                    local.get 14
                    v128.store8_lane 10
                    local.get 3
                    i32.const 19
                    i32.add
                    local.get 14
                    v128.store8_lane 9
                    local.get 3
                    i32.const 17
                    i32.add
                    local.get 14
                    v128.store8_lane 8
                    local.get 3
                    i32.const 15
                    i32.add
                    local.get 14
                    v128.store8_lane 7
                    local.get 3
                    i32.const 13
                    i32.add
                    local.get 14
                    v128.store8_lane 6
                    local.get 3
                    i32.const 11
                    i32.add
                    local.get 14
                    v128.store8_lane 5
                    local.get 3
                    i32.const 9
                    i32.add
                    local.get 14
                    v128.store8_lane 4
                    local.get 3
                    i32.const 7
                    i32.add
                    local.get 14
                    v128.store8_lane 3
                    local.get 3
                    i32.const 5
                    i32.add
                    local.get 14
                    v128.store8_lane 2
                    local.get 3
                    i32.const 3
                    i32.add
                    local.get 14
                    v128.store8_lane 1
                    local.get 3
                    local.get 14
                    v128.store8_lane offset=1 0
                    local.get 10
                    i32.const 16
                    i32.add
                    local.tee 10
                    local.get 6
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 6
                  local.get 7
                  i32.eq
                  br_if 3 (;@4;)
                  br 2 (;@5;)
                end
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=60
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=36
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 5
                  local.get 11
                  i32.load offset=4
                  local.tee 2
                  i32.const 30
                  i32.ge_u
                  if  ;; label = @8
                    unreachable
                  end
                  local.get 13
                  local.get 0
                  i32.load offset=12
                  local.get 0
                  i32.load offset=204
                  local.get 11
                  local.get 8
                  local.get 0
                  i64.load32_s offset=28
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.const 129996
                  i32.add
                  i64.load32_s
                  i64.mul
                  local.tee 15
                  i32.wrap_i64
                  i32.const 0
                  local.get 15
                  i64.const 2147483648
                  i64.lt_u
                  select
                  call $via_image_encode_to_bytes_1143
                  i32.eqz
                  br_if 6 (;@1;)
                  br 3 (;@4;)
                end
                call $fn_237
                unreachable
              end
              i32.const 0
              local.set 6
              local.get 5
              local.set 2
              local.get 8
              local.set 4
            end
            local.get 6
            local.set 5
            local.get 7
            i32.const 3
            i32.and
            local.tee 8
            if  ;; label = @5
              loop  ;; label = @6
                local.get 2
                i32.const 0
                i32.store8
                local.get 2
                local.get 4
                i32.load8_u
                i32.store8 offset=1
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 2
                i32.const 2
                i32.add
                local.set 2
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                local.get 12
                i32.const 1
                i32.add
                local.tee 12
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 6
            local.get 7
            i32.sub
            i32.const -4
            i32.gt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 2
              i32.const 0
              i32.store8
              local.get 4
              i32.load8_u
              local.set 6
              local.get 2
              i32.const 0
              i32.store8 offset=2
              local.get 2
              local.get 6
              i32.store8 offset=1
              local.get 4
              i32.load8_u offset=1
              local.set 6
              local.get 2
              i32.const 0
              i32.store8 offset=4
              local.get 2
              local.get 6
              i32.store8 offset=3
              local.get 4
              i32.load8_u offset=2
              local.set 6
              local.get 2
              i32.const 0
              i32.store8 offset=6
              local.get 2
              local.get 6
              i32.store8 offset=5
              local.get 2
              local.get 4
              i32.load8_u offset=3
              i32.store8 offset=7
              local.get 2
              i32.const 8
              i32.add
              local.set 2
              local.get 4
              i32.const 4
              i32.add
              local.set 4
              local.get 5
              i32.const 4
              i32.add
              local.tee 5
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load offset=12
          local.set 2
          local.get 9
          local.get 0
          i32.load offset=204
          i32.store offset=12
          local.get 9
          local.get 2
          i32.store offset=8
          local.get 0
          i32.load
          i32.load offset=12
          local.set 2
          local.get 9
          local.get 9
          i64.load offset=8 align=4
          i64.store
          local.get 0
          local.get 9
          local.get 2
          call_indirect (type 3)
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 5
            br 3 (;@1;)
          end
          local.get 0
          local.get 0
          i32.load offset=8
          i32.const 1
          i32.add
          local.tee 2
          i32.store offset=8
          local.get 1
          i32.const 1
          i32.gt_s
          local.get 1
          i32.const 1
          i32.sub
          local.set 1
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=4
        i32.load offset=24
        local.set 4
      end
      i32.const 1
      local.set 5
      local.get 2
      local.get 4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=208
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=208
      local.get 0
      local.get 0
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.set 5
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 5)
  ;; Function 8098
  ;; Public source: portable::xor_(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 274
  (func $fn_8098 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 8
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 7
    f32x4.sub
    local.tee 12
    f32x4.mul
    local.get 4
    v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
    local.get 11
    f32x4.sub
    local.tee 4
    f32x4.mul
    f32x4.add
    local.get 12
    local.get 9
    f32x4.mul
    local.get 5
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 12
    local.get 10
    f32x4.mul
    local.get 6
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 12
    local.get 11
    f32x4.mul
    local.get 7
    local.get 4
    f32x4.mul
    f32x4.add
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 8099
  ;; Initial table slot: 4903
  (func $fn_8099 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=24
    local.get 2
    i64.const 0
    i64.store offset=16 align=4
    local.get 2
    i32.const 908872
    i32.store offset=12
    local.get 2
    i32.const 0
    i32.store16 offset=28
    local.get 2
    i32.const 12
    i32.add
    local.tee 3
    local.get 2
    i32.const 28
    i32.add
    local.tee 4
    i32.const 2
    i32.const 908880
    i32.load
    call_indirect (type 5)
    drop
    local.get 2
    i32.const 0
    i32.store16 offset=28
    local.get 3
    local.get 4
    i32.const 2
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.load offset=4
          local.tee 14
          local.get 1
          f32.load
          f32.ne
          br_if 0 (;@3;)
          local.get 14
          local.get 1
          f32.load offset=8
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=20
          local.tee 14
          local.get 1
          f32.load offset=16
          f32.ne
          br_if 0 (;@3;)
          local.get 14
          local.get 1
          f32.load offset=24
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=36
          local.tee 14
          local.get 1
          f32.load offset=32
          f32.ne
          br_if 0 (;@3;)
          local.get 14
          local.get 1
          f32.load offset=40
          f32.ne
          br_if 0 (;@3;)
          local.get 1
          f32.load offset=52
          local.tee 14
          local.get 1
          f32.load offset=48
          f32.ne
          br_if 0 (;@3;)
          local.get 14
          local.get 1
          f32.load offset=56
          f32.eq
          br_if 1 (;@2;)
        end
        i32.const -128
        i32.const -64
        local.get 1
        i32.load offset=96
        select
        local.set 3
        i32.const 3
        br 1 (;@1;)
      end
      i32.const 0
      i32.const 64
      local.get 1
      i32.load offset=96
      select
      local.tee 3
      local.get 3
      i32.const -128
      i32.or
      local.get 1
      f32.load offset=68
      local.tee 14
      local.get 1
      f32.load offset=64
      f32.eq
      local.get 14
      local.get 1
      f32.load offset=72
      f32.eq
      i32.and
      local.tee 6
      select
      local.set 3
      i32.const 1
      i32.const 3
      local.get 6
      select
    end
    local.set 11
    local.get 2
    local.get 3
    i32.store8 offset=28
    local.get 2
    i32.const 12
    i32.add
    local.get 2
    i32.const 28
    i32.add
    i32.const 1
    local.get 2
    i32.load offset=12
    i32.load offset=8
    call_indirect (type 5)
    drop
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=88
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 2
        local.get 1
        f32.load offset=80
        call $via_image_encode_to_bytes_797
        local.tee 14
        f64.promote_f32
        i32.const 4096
        i32.const 268435456
        local.get 14
        f32.const 0x1p+0 (;=1;)
        f32.gt
        select
        local.tee 6
        f64.convert_i32_u
        f64.mul
        call $fn_1059
        i32.wrap_i64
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
        i32.store offset=28
        local.get 2
        i32.const 12
        i32.add
        local.tee 4
        local.get 2
        i32.const 28
        i32.add
        local.tee 5
        i32.const 4
        local.get 2
        i32.load offset=12
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 2
        local.get 6
        i32.const 8
        i32.rotl
        i32.store offset=28
        local.get 4
        local.get 5
        i32.const 4
        local.get 2
        i32.load offset=12
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 2
        local.get 1
        f32.load offset=84
        call $via_image_encode_to_bytes_797
        local.tee 14
        f64.promote_f32
        i32.const 4096
        i32.const 268435456
        local.get 14
        f32.const 0x1p+0 (;=1;)
        f32.gt
        select
        local.tee 6
        f64.convert_i32_u
        f64.mul
        call $fn_1059
        i32.wrap_i64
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
        i32.store offset=28
        local.get 4
        local.get 5
        i32.const 4
        local.get 2
        i32.load offset=12
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 2
        local.get 6
        i32.const 8
        i32.rotl
        i32.store offset=28
        local.get 4
        local.get 5
        i32.const 4
        local.get 2
        i32.load offset=12
        i32.load offset=8
        call_indirect (type 5)
        drop
        br 1 (;@1;)
      end
      local.get 2
      local.get 1
      f32.load offset=84
      call $via_image_encode_to_bytes_797
      local.tee 14
      f64.promote_f32
      i32.const 4096
      i32.const 268435456
      local.get 14
      f32.const 0x1p+0 (;=1;)
      f32.gt
      select
      local.tee 6
      f64.convert_i32_u
      f64.mul
      call $fn_1059
      i32.wrap_i64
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
      i32.store offset=28
      local.get 2
      i32.const 12
      i32.add
      local.tee 4
      local.get 2
      i32.const 28
      i32.add
      local.tee 5
      i32.const 4
      local.get 2
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 2
      local.get 6
      i32.const 8
      i32.rotl
      i32.store offset=28
      local.get 4
      local.get 5
      i32.const 4
      local.get 2
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 2
      local.get 1
      f32.load offset=80
      call $via_image_encode_to_bytes_797
      local.tee 14
      f64.promote_f32
      i32.const 4096
      i32.const 268435456
      local.get 14
      f32.const 0x1p+0 (;=1;)
      f32.gt
      select
      local.tee 6
      f64.convert_i32_u
      f64.mul
      call $fn_1059
      i32.wrap_i64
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
      i32.store offset=28
      local.get 4
      local.get 5
      i32.const 4
      local.get 2
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 2
      local.get 6
      i32.const 8
      i32.rotl
      i32.store offset=28
      local.get 4
      local.get 5
      i32.const 4
      local.get 2
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
    end
    local.get 1
    i32.const 48
    i32.add
    local.set 9
    local.get 1
    i32.const -64
    i32.sub
    local.set 10
    local.get 1
    i32.const 32
    i32.add
    local.set 12
    local.get 1
    i32.const 16
    i32.add
    local.set 13
    i32.const 0
    local.set 6
    loop  ;; label = @1
      local.get 2
      local.get 1
      local.get 6
      i32.const 2
      i32.shl
      local.tee 3
      i32.add
      f32.load
      call $via_image_encode_to_bytes_797
      local.tee 14
      f64.promote_f32
      i32.const 4096
      i32.const 268435456
      local.get 14
      f32.abs
      f32.const 0x1p+0 (;=1;)
      f32.gt
      select
      local.tee 5
      f64.convert_i32_u
      f64.mul
      call $fn_1059
      i32.wrap_i64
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
      i32.store offset=28
      local.get 2
      i32.const 12
      i32.add
      local.tee 7
      local.get 2
      i32.const 28
      i32.add
      local.tee 8
      i32.const 4
      local.get 2
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 2
      local.get 5
      i32.const 8
      i32.rotl
      i32.store offset=28
      local.get 7
      local.get 8
      i32.const 4
      local.get 2
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 2
      local.get 3
      local.get 13
      i32.add
      f32.load
      call $via_image_encode_to_bytes_797
      local.tee 14
      f64.promote_f32
      i32.const 4096
      i32.const 268435456
      local.get 14
      f32.abs
      f32.const 0x1p+0 (;=1;)
      f32.gt
      select
      local.tee 5
      f64.convert_i32_u
      f64.mul
      call $fn_1059
      i32.wrap_i64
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
      i32.store offset=28
      local.get 7
      local.get 8
      i32.const 4
      local.get 2
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 2
      local.get 5
      i32.const 8
      i32.rotl
      i32.store offset=28
      local.get 7
      local.get 8
      i32.const 4
      local.get 2
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 2
      f32.const 0x1p+0 (;=1;)
      local.get 3
      local.get 12
      i32.add
      f32.load
      f32.div
      local.tee 14
      f64.promote_f32
      i32.const 4096
      i32.const 268435456
      local.get 14
      f32.const 0x1p+0 (;=1;)
      f32.gt
      select
      local.tee 5
      f64.convert_i32_u
      f64.mul
      call $fn_1059
      i32.wrap_i64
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
      i32.store offset=28
      local.get 7
      local.get 8
      i32.const 4
      local.get 2
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 2
      local.get 5
      i32.const 8
      i32.rotl
      i32.store offset=28
      local.get 7
      local.get 8
      i32.const 4
      local.get 2
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=88
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 2
          local.get 3
          local.get 9
          i32.add
          f32.load
          local.tee 14
          f64.promote_f32
          i32.const 4096
          i32.const 268435456
          local.get 14
          f32.abs
          f32.const 0x1p+0 (;=1;)
          f32.gt
          select
          local.tee 5
          f64.convert_i32_u
          f64.mul
          call $fn_1059
          i32.wrap_i64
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
          i32.store offset=28
          local.get 2
          i32.const 12
          i32.add
          local.tee 7
          local.get 2
          i32.const 28
          i32.add
          local.tee 8
          i32.const 4
          local.get 2
          i32.load offset=12
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 2
          local.get 5
          i32.const 8
          i32.rotl
          i32.store offset=28
          local.get 7
          local.get 8
          i32.const 4
          local.get 2
          i32.load offset=12
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 2
          local.get 3
          local.get 10
          i32.add
          f32.load
          local.tee 14
          f64.promote_f32
          i32.const 4096
          i32.const 268435456
          local.get 14
          f32.abs
          f32.const 0x1p+0 (;=1;)
          f32.gt
          select
          local.tee 4
          f64.convert_i32_u
          f64.mul
          call $fn_1059
          i32.wrap_i64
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
          i32.store offset=28
          local.get 7
          local.get 8
          i32.const 4
          local.get 2
          i32.load offset=12
          i32.load offset=8
          call_indirect (type 5)
          drop
          local.get 2
          local.get 4
          i32.const 8
          i32.rotl
          i32.store offset=28
          local.get 7
          local.get 8
          i32.const 4
          local.get 2
          i32.load offset=12
          i32.load offset=8
          call_indirect (type 5)
          drop
          br 1 (;@2;)
        end
        local.get 2
        local.get 3
        local.get 10
        i32.add
        f32.load
        local.tee 14
        f64.promote_f32
        i32.const 4096
        i32.const 268435456
        local.get 14
        f32.abs
        f32.const 0x1p+0 (;=1;)
        f32.gt
        select
        local.tee 5
        f64.convert_i32_u
        f64.mul
        call $fn_1059
        i32.wrap_i64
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
        i32.store offset=28
        local.get 2
        i32.const 12
        i32.add
        local.tee 7
        local.get 2
        i32.const 28
        i32.add
        local.tee 8
        i32.const 4
        local.get 2
        i32.load offset=12
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 2
        local.get 5
        i32.const 8
        i32.rotl
        i32.store offset=28
        local.get 7
        local.get 8
        i32.const 4
        local.get 2
        i32.load offset=12
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 2
        local.get 3
        local.get 9
        i32.add
        f32.load
        local.tee 14
        f64.promote_f32
        i32.const 4096
        i32.const 268435456
        local.get 14
        f32.abs
        f32.const 0x1p+0 (;=1;)
        f32.gt
        select
        local.tee 4
        f64.convert_i32_u
        f64.mul
        call $fn_1059
        i32.wrap_i64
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
        i32.store offset=28
        local.get 7
        local.get 8
        i32.const 4
        local.get 2
        i32.load offset=12
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 2
        local.get 4
        i32.const 8
        i32.rotl
        i32.store offset=28
        local.get 7
        local.get 8
        i32.const 4
        local.get 2
        i32.load offset=12
        i32.load offset=8
        call_indirect (type 5)
        drop
      end
      local.get 6
      i32.const 1
      i32.add
      local.tee 6
      local.get 11
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 0
    local.get 2
    i32.const 12
    i32.add
    local.tee 0
    call $fn_492
    local.get 0
    call $fn_341
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0)

  ;; Function 3600
  ;; Public source: aaa_fill_path(SkPathRaw const&, SkIRect const&, AdditiveBlitter*, int, int, bool, bool, bool) | src/core/SkScan_AAAPath.cpp | match: close
  (func $fn_3600 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 f32 v128 v128)
    global.get 0
    i32.const 640
    i32.sub
    local.tee 14
    global.set 0
    local.get 14
    i32.const 914416
    i32.store offset=84
    local.get 14
    i32.const 0
    i32.store offset=88
    local.get 14
    i32.const 92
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
    local.get 14
    i32.const 620
    i32.add
    local.get 14
    i32.const 108
    i32.add
    i32.const 512
    i32.const 512
    call $fn_375
    local.get 14
    i32.const 914004
    i32.store offset=84
    local.get 14
    i32.const 1
    i32.store8 offset=636
    local.get 14
    i32.const 84
    i32.add
    local.get 0
    i32.const 0
    local.get 1
    local.get 5
    select
    call $fn_5855
    local.set 15
    local.get 1
    i32.load offset=8
    local.set 13
    local.get 1
    i32.load
    local.set 21
    block  ;; label = @1
      local.get 15
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load8_u offset=40
        i32.const 2
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 13
        i64.extend_i32_s
        local.get 21
        i64.extend_i32_s
        i64.sub
        local.tee 39
        i64.const 0
        i64.le_s
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=12
        local.tee 0
        local.get 4
        local.get 0
        local.get 4
        i32.lt_s
        select
        local.tee 4
        i64.extend_i32_s
        local.get 1
        i32.load offset=4
        local.tee 0
        local.get 3
        local.get 0
        local.get 3
        i32.gt_s
        select
        local.tee 1
        i64.extend_i32_s
        i64.sub
        local.tee 38
        i64.const 0
        i64.le_s
        br_if 1 (;@1;)
        local.get 38
        local.get 39
        i64.or
        i64.const 2147483647
        i64.gt_u
        br_if 1 (;@1;)
        local.get 2
        i32.const 0
        local.get 2
        i32.load
        i32.load offset=52
        call_indirect (type 3)
        local.tee 0
        local.get 21
        local.get 1
        local.get 13
        local.get 21
        i32.sub
        local.get 4
        local.get 1
        i32.sub
        local.get 0
        i32.load
        i32.load offset=20
        call_indirect (type 9)
        br 1 (;@1;)
      end
      local.get 14
      i32.load offset=88
      local.set 19
      block  ;; label = @2
        local.get 15
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        i32.const 1
        local.set 10
        i32.const 64
        local.get 15
        i32.const 2
        i32.sub
        i32.clz
        i32.const 1
        i32.shl
        i32.sub
        local.get 19
        local.get 15
        i32.const 1091
        call $fn_5852
        local.get 15
        i32.const 1
        i32.sub
        local.tee 8
        i32.const 1
        i32.and
        local.get 15
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 8
          i32.const -2
          i32.and
          local.set 18
          loop  ;; label = @4
            local.get 19
            local.get 10
            i32.const 2
            i32.shl
            i32.add
            local.tee 17
            i32.const 4
            i32.sub
            local.tee 11
            i32.load
            local.get 17
            i32.load
            local.tee 8
            i32.store
            local.get 8
            local.get 11
            i32.load
            i32.store offset=4
            local.get 17
            i32.load
            local.get 17
            i32.load offset=4
            local.tee 8
            i32.store
            local.get 8
            local.get 17
            i32.load
            i32.store offset=4
            local.get 10
            i32.const 2
            i32.add
            local.set 10
            local.get 9
            i32.const 2
            i32.add
            local.tee 9
            local.get 18
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.eqz
        br_if 0 (;@2;)
        local.get 19
        local.get 10
        i32.const 2
        i32.shl
        i32.add
        local.tee 8
        i32.const 4
        i32.sub
        local.tee 11
        i32.load
        local.get 8
        i32.load
        local.tee 8
        i32.store
        local.get 8
        local.get 11
        i32.load
        i32.store offset=4
      end
      local.get 19
      local.get 15
      i32.const 2
      i32.shl
      i32.add
      i32.const 4
      i32.sub
      i32.load
      local.set 11
      local.get 14
      local.get 19
      i32.load
      local.tee 8
      i32.store offset=44
      local.get 14
      i64.const -9223372032559808512
      i64.store offset=48 align=4
      local.get 14
      i64.const -9223372030412324863
      i64.store offset=68 align=4
      local.get 14
      i32.const 2147483647
      i32.store offset=76
      local.get 14
      i64.const -9223372032559808512
      i64.store offset=56 align=4
      local.get 8
      local.get 14
      i32.const 44
      i32.add
      i32.store offset=4
      local.get 14
      i32.const 0
      i32.store offset=4
      local.get 14
      local.get 11
      i32.store offset=8
      local.get 14
      i64.const 9223372034707292159
      i64.store offset=28 align=4
      local.get 14
      i32.const 2147483647
      i32.store offset=36
      local.get 14
      i64.const 2147483647
      i64.store offset=12 align=4
      local.get 14
      i32.const 2147483647
      i32.store offset=20
      local.get 11
      local.get 14
      i32.const 4
      i32.add
      i32.store
      local.get 4
      local.get 1
      i32.load offset=12
      local.tee 8
      local.get 4
      local.get 8
      i32.lt_s
      select
      local.set 11
      local.get 13
      i32.const 16
      i32.shl
      local.set 20
      local.get 21
      i32.const 16
      i32.shl
      local.set 17
      local.get 6
      if  ;; label = @2
        local.get 0
        f32.load offset=32
        f32.ceil
        local.tee 42
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 42
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 42
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 42
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.const 16
        i32.shl
        local.tee 8
        local.get 20
        local.get 8
        local.get 20
        i32.lt_s
        select
        local.set 20
        local.get 17
        local.get 0
        f32.load offset=24
        f32.floor
        local.tee 42
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 42
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 42
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 42
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        i32.const 16
        i32.shl
        local.tee 8
        local.get 8
        local.get 17
        i32.lt_s
        select
        local.set 17
      end
      local.get 1
      i32.load offset=4
      local.set 10
      local.get 4
      local.get 11
      local.get 5
      select
      local.set 22
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=40
        local.tee 8
        i32.const 2
        i32.and
        local.tee 32
        i32.const 1
        i32.shr_u
        local.tee 18
        br_if 0 (;@2;)
        local.get 15
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=44
        i32.const 2
        i32.gt_u
        br_if 0 (;@2;)
        local.get 14
        i32.load offset=44
        local.tee 9
        i32.load offset=24
        local.tee 1
        local.get 9
        i32.load
        local.tee 11
        i32.load offset=24
        local.tee 0
        local.get 0
        local.get 1
        i32.lt_s
        select
        local.set 5
        local.get 20
        i32.const 2048
        i32.add
        local.set 23
        local.get 17
        i32.const 2048
        i32.add
        local.set 24
        local.get 22
        i32.const 16
        i32.shl
        local.set 21
        local.get 11
        i32.load
        local.set 3
        loop  ;; label = @3
          local.get 11
          local.set 8
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    local.tee 7
                    local.get 9
                    i32.load offset=28
                    i32.lt_s
                    if  ;; label = @9
                      local.get 8
                      i32.load offset=28
                      local.tee 12
                      local.get 5
                      i32.le_s
                      br_if 5 (;@4;)
                      local.get 5
                      i32.const 16
                      i32.shr_s
                      local.tee 13
                      local.get 22
                      i32.ge_s
                      br_if 8 (;@1;)
                      local.get 5
                      local.get 9
                      i32.load offset=20
                      local.tee 0
                      i32.const 65536
                      i32.add
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 9
                      i64.const -2147483647
                      i64.const 2147483647
                      local.get 9
                      i64.load32_s offset=12
                      local.get 9
                      i64.load32_s offset=8
                      i64.add
                      local.tee 38
                      local.get 38
                      i64.const 2147483647
                      i64.ge_s
                      select
                      local.tee 38
                      local.get 38
                      i64.const -2147483647
                      i64.le_s
                      select
                      i64.store32 offset=8
                      br 2 (;@7;)
                    end
                    loop  ;; label = @9
                      local.get 9
                      call $fn_5859
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.load16_s offset=26
                        local.get 22
                        i32.ge_s
                        br_if 9 (;@1;)
                        local.get 3
                        local.tee 9
                        i32.load
                        local.set 3
                      end
                      local.get 7
                      local.get 9
                      i32.load offset=28
                      i32.ge_s
                      br_if 0 (;@9;)
                    end
                    br 3 (;@5;)
                  end
                  local.get 0
                  local.get 7
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 9
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 9
                  i64.load32_s offset=16
                  local.get 9
                  i64.load32_s offset=12
                  local.get 7
                  local.get 9
                  i32.load offset=24
                  i32.sub
                  i64.extend_i32_s
                  i64.mul
                  i64.const 16
                  i64.shr_s
                  i64.add
                  local.tee 38
                  local.get 38
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 38
                  local.get 38
                  i64.const -2147483647
                  i64.le_s
                  select
                  i64.store32 offset=8
                end
                local.get 9
                local.get 7
                i32.store offset=20
              end
              block  ;; label = @6
                local.get 8
                block (result i32)  ;; label = @7
                  local.get 8
                  i32.load offset=20
                  local.tee 0
                  i32.const 65536
                  i32.add
                  local.get 7
                  i32.eq
                  if  ;; label = @8
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 8
                    i64.load32_s offset=12
                    local.get 8
                    i64.load32_s offset=8
                    i64.add
                    local.tee 38
                    local.get 38
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 38
                    local.get 38
                    i64.const -2147483647
                    i64.le_s
                    select
                    i32.wrap_i64
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 7
                  i32.eq
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=8
                    local.set 12
                    br 2 (;@6;)
                  end
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 8
                  i64.load32_s offset=16
                  local.get 8
                  i64.load32_s offset=12
                  local.get 7
                  local.get 8
                  i32.load offset=24
                  i32.sub
                  i64.extend_i32_s
                  i64.mul
                  i64.const 16
                  i64.shr_s
                  i64.add
                  local.tee 38
                  local.get 38
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 38
                  local.get 38
                  i64.const -2147483647
                  i64.le_s
                  select
                  i32.wrap_i64
                end
                local.tee 12
                i32.store offset=8
                local.get 8
                local.get 7
                i32.store offset=20
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  i32.load offset=8
                  local.tee 0
                  local.get 12
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 12
                  i32.ne
                  if  ;; label = @8
                    local.get 8
                    local.set 11
                    br 2 (;@6;)
                  end
                  local.get 9
                  i32.load offset=12
                  local.get 8
                  i32.load offset=12
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 8
                  local.set 11
                  br 1 (;@6;)
                end
                local.get 9
                local.set 11
                local.get 8
                local.set 9
              end
              local.get 11
              i32.load offset=28
              local.tee 5
              local.get 9
              i32.load offset=28
              local.tee 0
              local.get 0
              local.get 5
              i32.gt_s
              select
              local.set 1
              block  ;; label = @6
                local.get 3
                i32.load offset=24
                local.tee 4
                local.get 21
                i32.ge_s
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 5
                  local.get 0
                  i32.const 65536
                  i32.add
                  i32.gt_s
                  if  ;; label = @8
                    local.get 9
                    i32.load8_s offset=37
                    local.tee 0
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=48
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      local.get 9
                      i32.load offset=56
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 9
                      i32.load8_u offset=38
                      local.tee 8
                      i32.shr_u
                      i32.lt_u
                      br_if 3 (;@6;)
                      local.get 9
                      i32.load offset=52
                      local.tee 5
                      local.get 5
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      local.get 9
                      i32.load offset=60
                      local.tee 4
                      local.get 4
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 8
                      i32.shr_u
                      i32.lt_u
                      br_if 3 (;@6;)
                      local.get 5
                      local.get 4
                      local.get 8
                      i32.shr_s
                      i32.sub
                      local.get 9
                      i32.load8_u offset=84
                      i32.shr_s
                      i32.const 65535
                      i32.gt_s
                      br_if 2 (;@7;)
                      br 3 (;@6;)
                    end
                    local.get 0
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=56
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 9
                      i32.load offset=48
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      i32.gt_u
                      br_if 3 (;@6;)
                      local.get 9
                      i32.load offset=60
                      local.tee 5
                      local.get 5
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 9
                      i32.load offset=52
                      local.tee 4
                      local.get 4
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      i32.gt_u
                      br_if 3 (;@6;)
                      local.get 4
                      local.get 5
                      i32.sub
                      local.get 9
                      i32.load8_u offset=38
                      i32.shr_s
                      i32.const 65535
                      i32.gt_s
                      br_if 2 (;@7;)
                      br 3 (;@6;)
                    end
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 3
                    i64.load32_s offset=12
                    local.get 9
                    i64.load32_s offset=12
                    i64.sub
                    local.tee 38
                    local.get 38
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 38
                    local.get 38
                    i64.const -2147483647
                    i64.le_s
                    select
                    i32.wrap_i64
                    local.tee 0
                    local.get 0
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    i32.const 65536
                    i32.gt_u
                    br_if 2 (;@6;)
                    local.get 3
                    i32.load offset=28
                    local.get 4
                    i32.sub
                    i32.const 65535
                    i32.gt_s
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  local.get 5
                  i32.const 65536
                  i32.add
                  local.get 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 11
                    i32.load8_s offset=37
                    local.tee 0
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 11
                      i32.load offset=48
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      local.get 11
                      i32.load offset=56
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 11
                      i32.load8_u offset=38
                      local.tee 8
                      i32.shr_u
                      i32.lt_u
                      br_if 3 (;@6;)
                      local.get 11
                      i32.load offset=52
                      local.tee 5
                      local.get 5
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      local.get 11
                      i32.load offset=60
                      local.tee 4
                      local.get 4
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 8
                      i32.shr_u
                      i32.lt_u
                      br_if 3 (;@6;)
                      local.get 5
                      local.get 4
                      local.get 8
                      i32.shr_s
                      i32.sub
                      local.get 11
                      i32.load8_u offset=84
                      i32.shr_s
                      i32.const 65535
                      i32.gt_s
                      br_if 2 (;@7;)
                      br 3 (;@6;)
                    end
                    local.get 0
                    if  ;; label = @9
                      local.get 11
                      i32.load offset=56
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 11
                      i32.load offset=48
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      i32.gt_u
                      br_if 3 (;@6;)
                      local.get 11
                      i32.load offset=60
                      local.tee 5
                      local.get 5
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 11
                      i32.load offset=52
                      local.tee 4
                      local.get 4
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      i32.gt_u
                      br_if 3 (;@6;)
                      local.get 4
                      local.get 5
                      i32.sub
                      local.get 11
                      i32.load8_u offset=38
                      i32.shr_s
                      i32.const 65535
                      i32.gt_s
                      br_if 2 (;@7;)
                      br 3 (;@6;)
                    end
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 3
                    i64.load32_s offset=12
                    local.get 11
                    i64.load32_s offset=12
                    i64.sub
                    local.tee 38
                    local.get 38
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 38
                    local.get 38
                    i64.const -2147483647
                    i64.le_s
                    select
                    i32.wrap_i64
                    local.tee 0
                    local.get 0
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    i32.const 65536
                    i32.gt_u
                    br_if 2 (;@6;)
                    local.get 3
                    i32.load offset=28
                    local.get 4
                    i32.sub
                    i32.const 65535
                    i32.gt_s
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  local.get 3
                  i32.load
                  local.tee 18
                  i32.load offset=24
                  local.get 21
                  i32.ge_s
                  br_if 1 (;@6;)
                  local.get 18
                  i32.load offset=16
                  local.get 3
                  i32.load offset=16
                  i32.lt_s
                  local.set 10
                  block  ;; label = @8
                    local.get 9
                    i32.load8_s offset=37
                    local.tee 0
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=48
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      local.get 9
                      i32.load offset=56
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 9
                      i32.load8_u offset=38
                      local.tee 8
                      i32.shr_u
                      i32.lt_u
                      br_if 3 (;@6;)
                      local.get 9
                      i32.load offset=52
                      local.tee 5
                      local.get 5
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      local.get 9
                      i32.load offset=60
                      local.tee 4
                      local.get 4
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 8
                      i32.shr_u
                      i32.lt_u
                      br_if 3 (;@6;)
                      local.get 5
                      local.get 4
                      local.get 8
                      i32.shr_s
                      i32.sub
                      local.get 9
                      i32.load8_u offset=84
                      i32.shr_s
                      i32.const 65535
                      i32.gt_s
                      br_if 1 (;@8;)
                      br 3 (;@6;)
                    end
                    local.get 0
                    if  ;; label = @9
                      local.get 9
                      i32.load offset=56
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 9
                      i32.load offset=48
                      local.tee 0
                      local.get 0
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      i32.gt_u
                      br_if 3 (;@6;)
                      local.get 9
                      i32.load offset=60
                      local.tee 5
                      local.get 5
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      local.get 9
                      i32.load offset=52
                      local.tee 4
                      local.get 4
                      i32.const 31
                      i32.shr_s
                      local.tee 0
                      i32.xor
                      local.get 0
                      i32.sub
                      i32.const 1
                      i32.shr_u
                      i32.gt_u
                      br_if 3 (;@6;)
                      local.get 4
                      local.get 5
                      i32.sub
                      local.get 9
                      i32.load8_u offset=38
                      i32.shr_s
                      i32.const 65535
                      i32.gt_s
                      br_if 1 (;@8;)
                      br 3 (;@6;)
                    end
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 18
                    local.get 3
                    local.get 10
                    select
                    local.tee 4
                    i64.load32_s offset=12
                    local.get 9
                    i64.load32_s offset=12
                    i64.sub
                    local.tee 38
                    local.get 38
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 38
                    local.get 38
                    i64.const -2147483647
                    i64.le_s
                    select
                    i32.wrap_i64
                    local.tee 0
                    local.get 0
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    i32.const 65536
                    i32.gt_u
                    br_if 2 (;@6;)
                    local.get 4
                    i32.load offset=28
                    local.get 4
                    i32.load offset=24
                    i32.sub
                    i32.const 65536
                    i32.lt_s
                    br_if 2 (;@6;)
                  end
                  local.get 11
                  i32.load8_s offset=37
                  local.tee 0
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 11
                    i32.load offset=48
                    local.tee 0
                    local.get 0
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    i32.const 1
                    i32.shr_u
                    local.get 11
                    i32.load offset=56
                    local.tee 0
                    local.get 0
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    local.get 11
                    i32.load8_u offset=38
                    local.tee 8
                    i32.shr_u
                    i32.lt_u
                    br_if 2 (;@6;)
                    local.get 11
                    i32.load offset=52
                    local.tee 5
                    local.get 5
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    i32.const 1
                    i32.shr_u
                    local.get 11
                    i32.load offset=60
                    local.tee 4
                    local.get 4
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    local.get 8
                    i32.shr_u
                    i32.lt_u
                    br_if 2 (;@6;)
                    local.get 5
                    local.get 4
                    local.get 8
                    i32.shr_s
                    i32.sub
                    local.get 11
                    i32.load8_u offset=84
                    i32.shr_s
                    i32.const 65535
                    i32.gt_s
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  local.get 0
                  if  ;; label = @8
                    local.get 11
                    i32.load offset=56
                    local.tee 0
                    local.get 0
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    local.get 11
                    i32.load offset=48
                    local.tee 0
                    local.get 0
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    i32.const 1
                    i32.shr_u
                    i32.gt_u
                    br_if 2 (;@6;)
                    local.get 11
                    i32.load offset=60
                    local.tee 5
                    local.get 5
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    local.get 11
                    i32.load offset=52
                    local.tee 4
                    local.get 4
                    i32.const 31
                    i32.shr_s
                    local.tee 0
                    i32.xor
                    local.get 0
                    i32.sub
                    i32.const 1
                    i32.shr_u
                    i32.gt_u
                    br_if 2 (;@6;)
                    local.get 4
                    local.get 5
                    i32.sub
                    local.get 11
                    i32.load8_u offset=38
                    i32.shr_s
                    i32.const 65535
                    i32.gt_s
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 3
                  local.get 18
                  local.get 10
                  select
                  local.tee 4
                  i64.load32_s offset=12
                  local.get 11
                  i64.load32_s offset=12
                  i64.sub
                  local.tee 38
                  local.get 38
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 38
                  local.get 38
                  i64.const -2147483647
                  i64.le_s
                  select
                  i32.wrap_i64
                  local.tee 0
                  local.get 0
                  i32.const 31
                  i32.shr_s
                  local.tee 0
                  i32.xor
                  local.get 0
                  i32.sub
                  i32.const 65536
                  i32.gt_u
                  br_if 1 (;@6;)
                  local.get 4
                  i32.load offset=28
                  local.get 4
                  i32.load offset=24
                  i32.sub
                  i32.const 65536
                  i32.lt_s
                  br_if 1 (;@6;)
                end
                local.get 1
                i32.const 65535
                i32.add
                i32.const -65536
                i32.and
                local.set 1
              end
              local.get 17
              local.get 20
              local.get 11
              i32.load offset=8
              local.tee 0
              local.get 0
              local.get 20
              i32.gt_s
              select
              local.get 0
              local.get 17
              i32.lt_s
              select
              local.set 8
              local.get 17
              local.get 20
              local.get 9
              i32.load offset=8
              local.tee 0
              local.get 0
              local.get 20
              i32.gt_s
              select
              local.get 0
              local.get 17
              i32.lt_s
              select
              local.set 12
              local.get 21
              local.get 1
              local.get 1
              local.get 21
              i32.gt_s
              select
              local.set 5
              block  ;; label = @6
                local.get 11
                i32.load offset=12
                local.tee 16
                local.get 9
                i32.load offset=12
                local.tee 18
                i32.or
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.get 5
                  i32.const 65535
                  i32.and
                  local.get 5
                  i32.const 16
                  i32.shr_s
                  local.tee 15
                  local.get 7
                  i32.const 65535
                  i32.add
                  local.tee 1
                  i32.const 16
                  i32.shr_s
                  local.tee 26
                  i32.lt_s
                  local.tee 0
                  select
                  local.set 19
                  local.get 5
                  i32.const -65536
                  i32.or
                  i32.const 0
                  local.get 0
                  select
                  local.tee 4
                  local.get 1
                  i32.const -65536
                  i32.and
                  local.tee 1
                  local.get 7
                  i32.sub
                  i32.add
                  local.set 13
                  local.get 8
                  i32.const 16
                  i32.shr_s
                  local.tee 16
                  local.get 12
                  i32.const 65535
                  i32.add
                  local.tee 0
                  i32.const 16
                  i32.shr_s
                  local.tee 25
                  i32.ge_s
                  if  ;; label = @8
                    local.get 8
                    i32.const 65535
                    i32.and
                    local.set 18
                    local.get 0
                    i32.const -65536
                    i32.and
                    local.get 12
                    i32.sub
                    local.set 10
                    local.get 13
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 10
                        i32.const 0
                        i32.le_s
                        if  ;; label = @11
                          local.get 26
                          i32.const 1
                          i32.sub
                          local.set 27
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get 25
                        i32.const 1
                        i32.sub
                        local.get 26
                        i32.const 1
                        i32.sub
                        local.tee 27
                        local.get 10
                        i64.extend_i32_u
                        local.get 13
                        i64.extend_i32_u
                        i64.mul
                        i64.const 16
                        i64.shr_u
                        i32.wrap_i64
                        i32.const 255
                        i32.mul
                        i32.const 32768
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.const 255
                        i32.and
                        local.get 2
                        i32.load
                        i32.load offset=60
                        call_indirect (type 6)
                      end
                      local.get 2
                      local.get 25
                      local.get 27
                      local.get 16
                      local.get 25
                      i32.sub
                      local.get 13
                      i32.const 255
                      i32.mul
                      i32.const 32768
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.const 255
                      i32.and
                      local.get 2
                      i32.load
                      i32.load offset=64
                      call_indirect (type 9)
                      local.get 18
                      if  ;; label = @10
                        local.get 2
                        local.get 16
                        local.get 27
                        local.get 18
                        i64.extend_i32_u
                        local.get 13
                        i64.extend_i32_u
                        i64.mul
                        i64.const 16
                        i64.shr_u
                        i32.wrap_i64
                        i32.const 255
                        i32.mul
                        i32.const 32768
                        i32.add
                        i32.const 16
                        i32.shr_u
                        i32.const 255
                        i32.and
                        local.get 2
                        i32.load
                        i32.load offset=60
                        call_indirect (type 6)
                      end
                      local.get 2
                      local.get 7
                      local.get 1
                      local.get 4
                      i32.add
                      local.get 2
                      i32.load
                      i32.load offset=72
                      call_indirect (type 4)
                    end
                    block  ;; label = @9
                      local.get 15
                      local.get 26
                      i32.le_s
                      br_if 0 (;@9;)
                      local.get 10
                      i32.const 255
                      i32.mul
                      i32.const 32768
                      i32.add
                      local.set 1
                      block  ;; label = @10
                        local.get 16
                        local.get 25
                        i32.gt_s
                        br_if 0 (;@10;)
                        local.get 1
                        i32.const 16711680
                        i32.and
                        br_if 0 (;@10;)
                        local.get 18
                        i32.const 129
                        i32.lt_u
                        br_if 1 (;@9;)
                      end
                      local.get 2
                      i32.const 0
                      local.get 2
                      i32.load
                      i32.load offset=52
                      call_indirect (type 3)
                      local.tee 0
                      local.get 25
                      i32.const 1
                      i32.sub
                      local.get 26
                      local.get 16
                      local.get 25
                      i32.sub
                      local.get 15
                      local.get 26
                      i32.sub
                      local.get 1
                      i32.const 16
                      i32.shr_u
                      i32.const 255
                      i32.and
                      local.get 18
                      i32.const 255
                      i32.mul
                      i32.const 32768
                      i32.add
                      i32.const 16
                      i32.shr_u
                      local.get 0
                      i32.load
                      i32.load offset=24
                      call_indirect (type 13)
                    end
                    local.get 19
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 10
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 2
                      local.get 25
                      i32.const 1
                      i32.sub
                      local.get 15
                      local.get 10
                      i64.extend_i32_u
                      local.get 19
                      i64.extend_i32_u
                      i64.mul
                      i64.const 16
                      i64.shr_u
                      i32.wrap_i64
                      i32.const 255
                      i32.mul
                      i32.const 32768
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.const 255
                      i32.and
                      local.get 2
                      i32.load
                      i32.load offset=60
                      call_indirect (type 6)
                    end
                    local.get 2
                    local.get 25
                    local.get 15
                    local.get 16
                    local.get 25
                    i32.sub
                    local.get 19
                    i32.const 255
                    i32.mul
                    i32.const 32768
                    i32.add
                    i32.const 16
                    i32.shr_u
                    local.get 2
                    i32.load
                    i32.load offset=64
                    call_indirect (type 9)
                    local.get 18
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 2
                    local.get 16
                    local.get 15
                    local.get 18
                    local.get 19
                    i32.mul
                    i32.const 16
                    i32.shr_u
                    i32.const 255
                    i32.mul
                    i32.const 32768
                    i32.add
                    i32.const 16
                    i32.shr_u
                    local.get 2
                    i32.load
                    i32.load offset=60
                    call_indirect (type 6)
                    br 2 (;@6;)
                  end
                  local.get 8
                  local.get 12
                  i32.sub
                  local.tee 10
                  i32.const 0
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 13
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 2
                    local.get 25
                    i32.const 1
                    i32.sub
                    local.get 26
                    i32.const 1
                    i32.sub
                    i32.const 1
                    local.get 10
                    i64.extend_i32_u
                    local.get 13
                    i64.extend_i32_u
                    i64.mul
                    i64.const 16
                    i64.shr_u
                    i32.wrap_i64
                    i32.const 255
                    i32.mul
                    i32.const 32768
                    i32.add
                    i32.const 16
                    i32.shr_u
                    i32.const 255
                    i32.and
                    local.get 2
                    i32.load
                    i32.load offset=64
                    call_indirect (type 9)
                    local.get 2
                    local.get 7
                    local.get 1
                    local.get 4
                    i32.add
                    local.get 2
                    i32.load
                    i32.load offset=72
                    call_indirect (type 4)
                  end
                  local.get 15
                  local.get 26
                  i32.gt_s
                  if  ;; label = @8
                    local.get 2
                    i32.const 0
                    local.get 2
                    i32.load
                    i32.load offset=52
                    call_indirect (type 3)
                    local.tee 0
                    local.get 25
                    i32.const 1
                    i32.sub
                    local.get 26
                    local.get 15
                    local.get 26
                    i32.sub
                    local.get 10
                    i32.const 255
                    i32.mul
                    i32.const 32768
                    i32.add
                    i32.const 16
                    i32.shr_u
                    i32.const 255
                    i32.and
                    local.get 0
                    i32.load
                    i32.load offset=16
                    call_indirect (type 9)
                  end
                  local.get 19
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 2
                  local.get 25
                  i32.const 1
                  i32.sub
                  local.get 15
                  i32.const 1
                  local.get 10
                  i64.extend_i32_u
                  local.get 19
                  i64.extend_i32_u
                  i64.mul
                  i64.const 16
                  i64.shr_u
                  i32.wrap_i64
                  i32.const 255
                  i32.mul
                  i32.const 32768
                  i32.add
                  i32.const 16
                  i32.shr_u
                  i32.const 255
                  i32.and
                  local.get 2
                  i32.load
                  i32.load offset=64
                  call_indirect (type 9)
                  br 1 (;@6;)
                end
                local.get 5
                i32.const 65535
                i32.add
                i32.const 16
                i32.shr_s
                local.get 13
                i32.sub
                local.set 0
                i32.const 0
                local.set 4
                block  ;; label = @7
                  local.get 6
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=1096
                  local.get 13
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=1092
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 13
                  i32.store offset=1096
                  local.get 2
                  local.get 2
                  i32.load offset=16
                  local.get 2
                  i32.load offset=36
                  local.get 13
                  local.get 2
                  i32.load offset=24
                  i32.sub
                  i32.mul
                  i32.add
                  local.get 2
                  i32.load offset=20
                  i32.sub
                  local.tee 4
                  i32.store offset=1092
                end
                local.get 8
                i32.const 2048
                i32.add
                local.set 8
                local.get 12
                i32.const 2048
                i32.add
                local.set 12
                block  ;; label = @7
                  local.get 0
                  i32.const 2
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    local.set 13
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 7
                    i32.const 65535
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 16
                      i64.extend_i32_s
                      local.set 40
                      local.get 18
                      i64.extend_i32_s
                      local.set 41
                      local.get 7
                      local.set 13
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 13
                    local.get 12
                    i32.const -4096
                    i32.and
                    local.get 8
                    i32.const -4096
                    i32.and
                    local.get 24
                    local.get 23
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 12
                    i64.extend_i32_s
                    local.get 7
                    i32.const -65536
                    i32.and
                    i32.const 65536
                    i32.add
                    local.tee 13
                    local.get 7
                    i32.sub
                    local.tee 1
                    i64.extend_i32_s
                    i64.const 16
                    i64.shl
                    local.tee 39
                    local.get 18
                    i64.extend_i32_s
                    local.tee 41
                    i64.mul
                    i64.const 32
                    i64.shr_s
                    i64.add
                    local.tee 38
                    local.get 38
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 38
                    local.get 38
                    i64.const -2147483647
                    i64.le_s
                    select
                    i32.wrap_i64
                    local.tee 10
                    local.get 10
                    local.get 23
                    i32.gt_s
                    select
                    local.get 10
                    local.get 24
                    i32.lt_s
                    select
                    local.tee 12
                    i32.const -4096
                    i32.and
                    local.get 24
                    local.get 23
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 8
                    i64.extend_i32_s
                    local.get 39
                    local.get 16
                    i64.extend_i32_s
                    local.tee 40
                    i64.mul
                    i64.const 32
                    i64.shr_s
                    i64.add
                    local.tee 38
                    local.get 38
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 38
                    local.get 38
                    i64.const -2147483647
                    i64.le_s
                    select
                    i32.wrap_i64
                    local.tee 8
                    local.get 8
                    local.get 23
                    i32.gt_s
                    select
                    local.get 8
                    local.get 24
                    i32.lt_s
                    select
                    local.tee 8
                    i32.const -4096
                    i32.and
                    local.get 9
                    i32.load offset=32
                    local.get 11
                    i32.load offset=32
                    local.get 1
                    i32.const 255
                    i32.mul
                    i32.const 32768
                    i32.add
                    i32.const 16
                    i32.shr_u
                    i32.const 255
                    i32.and
                    local.get 4
                    i32.const 0
                    call $fn_2127
                    local.get 2
                    local.get 7
                    local.get 13
                    local.get 2
                    i32.load
                    i32.load offset=72
                    call_indirect (type 4)
                    local.get 0
                    i32.const 1
                    i32.sub
                    local.tee 0
                    i32.const 2
                    i32.lt_u
                    br_if 1 (;@7;)
                  end
                  loop  ;; label = @8
                    local.get 0
                    local.set 1
                    local.get 13
                    i32.const 16
                    i32.shr_s
                    local.set 7
                    block  ;; label = @9
                      local.get 6
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=1096
                      local.get 7
                      i32.eq
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=1092
                        local.set 4
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 7
                      i32.store offset=1096
                      local.get 2
                      local.get 2
                      i32.load offset=16
                      local.get 2
                      i32.load offset=36
                      local.get 7
                      local.get 2
                      i32.load offset=24
                      i32.sub
                      i32.mul
                      i32.add
                      local.get 2
                      i32.load offset=20
                      i32.sub
                      local.tee 4
                      i32.store offset=1092
                    end
                    local.get 1
                    i32.const 1
                    i32.sub
                    local.set 0
                    local.get 2
                    local.get 7
                    local.get 12
                    i32.const -4096
                    i32.and
                    local.get 8
                    i32.const -4096
                    i32.and
                    local.get 24
                    local.get 23
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 41
                    local.get 12
                    i64.extend_i32_s
                    i64.add
                    local.tee 38
                    local.get 38
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 38
                    local.get 38
                    i64.const -2147483647
                    i64.le_s
                    select
                    i32.wrap_i64
                    local.tee 7
                    local.get 7
                    local.get 23
                    i32.gt_s
                    select
                    local.get 7
                    local.get 24
                    i32.lt_s
                    select
                    local.tee 12
                    i32.const -4096
                    i32.and
                    local.get 24
                    local.get 23
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 40
                    local.get 8
                    i64.extend_i32_s
                    i64.add
                    local.tee 38
                    local.get 38
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 38
                    local.get 38
                    i64.const -2147483647
                    i64.le_s
                    select
                    i32.wrap_i64
                    local.tee 7
                    local.get 7
                    local.get 23
                    i32.gt_s
                    select
                    local.get 7
                    local.get 24
                    i32.lt_s
                    select
                    local.tee 8
                    i32.const -4096
                    i32.and
                    local.get 9
                    i32.load offset=32
                    local.get 11
                    i32.load offset=32
                    i32.const 255
                    local.get 4
                    i32.const 0
                    call $fn_2127
                    local.get 2
                    local.get 13
                    local.get 13
                    i32.const 65536
                    i32.add
                    local.tee 13
                    local.get 2
                    i32.load
                    i32.load offset=72
                    call_indirect (type 4)
                    local.get 1
                    i32.const 2
                    i32.gt_u
                    br_if 0 (;@8;)
                  end
                end
                local.get 13
                i32.const 16
                i32.shr_s
                local.set 0
                block  ;; label = @7
                  local.get 6
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=1096
                  local.get 0
                  i32.eq
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=1092
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 0
                  i32.store offset=1096
                  local.get 2
                  local.get 2
                  i32.load offset=16
                  local.get 2
                  i32.load offset=36
                  local.get 0
                  local.get 2
                  i32.load offset=24
                  i32.sub
                  i32.mul
                  i32.add
                  local.get 2
                  i32.load offset=20
                  i32.sub
                  local.tee 4
                  i32.store offset=1092
                end
                local.get 2
                local.get 0
                local.get 12
                i32.const -4096
                i32.and
                local.get 8
                i32.const -4096
                i32.and
                local.get 24
                local.get 23
                i64.const -2147483647
                i64.const 2147483647
                local.get 12
                i64.extend_i32_s
                local.get 5
                local.get 13
                i32.sub
                local.tee 7
                i64.extend_i32_s
                local.tee 39
                local.get 18
                i64.extend_i32_s
                i64.mul
                i64.const 16
                i64.shl
                i64.const 32
                i64.shr_s
                i64.add
                local.tee 38
                local.get 38
                i64.const 2147483647
                i64.ge_s
                select
                local.tee 38
                local.get 38
                i64.const -2147483647
                i64.le_s
                select
                i32.wrap_i64
                local.tee 0
                local.get 0
                local.get 23
                i32.gt_s
                select
                local.get 0
                local.get 24
                i32.lt_s
                select
                local.tee 1
                i32.const -4096
                i32.and
                local.get 24
                local.get 23
                i64.const -2147483647
                i64.const 2147483647
                local.get 8
                i64.extend_i32_s
                local.get 16
                i64.extend_i32_s
                local.get 39
                i64.mul
                i64.const 16
                i64.shl
                i64.const 32
                i64.shr_s
                i64.add
                local.tee 38
                local.get 38
                i64.const 2147483647
                i64.ge_s
                select
                local.tee 38
                local.get 38
                i64.const -2147483647
                i64.le_s
                select
                i32.wrap_i64
                local.tee 0
                local.get 0
                local.get 23
                i32.gt_s
                select
                local.get 0
                local.get 24
                i32.lt_s
                select
                local.tee 0
                i32.const -4096
                i32.and
                local.get 9
                i32.load offset=32
                local.get 11
                i32.load offset=32
                local.get 7
                i32.const 255
                i32.mul
                i32.const 32768
                i32.add
                i32.const 16
                i32.shr_u
                i32.const 255
                i32.and
                local.get 4
                i32.const 0
                call $fn_2127
                local.get 2
                local.get 13
                local.get 5
                local.get 2
                i32.load
                i32.load offset=72
                call_indirect (type 4)
                local.get 0
                i32.const 2048
                i32.sub
                local.set 8
                local.get 1
                i32.const 2048
                i32.sub
                local.set 12
              end
              local.get 9
              local.get 12
              i32.store offset=8
              local.get 11
              local.get 5
              i32.store offset=20
              local.get 11
              local.get 8
              i32.store offset=8
              local.get 9
              local.get 5
              i32.store offset=20
              br 2 (;@3;)
            end
            local.get 8
            i32.load offset=28
            local.set 12
          end
          local.get 7
          local.get 12
          i32.ge_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 8
              call $fn_5859
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.load16_s offset=26
                local.get 22
                i32.ge_s
                br_if 5 (;@1;)
                local.get 3
                local.tee 8
                i32.load
                local.set 3
              end
              local.get 8
              i32.load offset=28
              local.get 7
              i32.le_s
              br_if 0 (;@5;)
            end
          end
          local.get 2
          local.get 7
          local.get 7
          local.get 9
          i32.load offset=24
          local.tee 0
          local.get 0
          local.get 7
          i32.lt_s
          select
          local.tee 1
          local.get 8
          i32.load offset=24
          local.tee 0
          local.get 0
          local.get 1
          i32.lt_s
          select
          local.tee 5
          local.get 2
          i32.load
          i32.load offset=72
          call_indirect (type 4)
          local.get 8
          local.set 11
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      i64.load32_u offset=4
      local.get 14
      local.get 17
      i32.store offset=52
      local.get 14
      local.get 17
      i32.store offset=60
      local.get 14
      local.get 20
      i32.store offset=20
      local.get 14
      local.get 20
      i32.store offset=12
      local.get 14
      i32.load offset=44
      local.tee 0
      i32.load offset=24
      local.tee 1
      local.get 3
      local.get 3
      local.get 10
      local.get 3
      local.get 10
      i32.gt_s
      select
      local.get 5
      select
      local.tee 3
      i32.const 16
      i32.shl
      local.tee 9
      local.get 1
      local.get 9
      i32.gt_s
      select
      local.set 4
      local.get 22
      local.get 3
      i32.sub
      i32.const 1
      i32.shl
      local.set 13
      i32.const 2147483647
      local.set 10
      local.get 1
      local.set 16
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=20
            local.tee 5
            i32.const 65536
            i32.add
            local.get 4
            i32.eq
            if  ;; label = @5
              local.get 0
              i64.const -2147483647
              i64.const 2147483647
              local.get 0
              i64.load32_s offset=12
              local.get 0
              i64.load32_s offset=8
              i64.add
              local.tee 38
              local.get 38
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 38
              local.get 38
              i64.const -2147483647
              i64.le_s
              select
              i64.store32 offset=8
              br 1 (;@4;)
            end
            local.get 4
            local.get 5
            i32.eq
            br_if 1 (;@3;)
            local.get 0
            i64.const -2147483647
            i64.const 2147483647
            local.get 0
            i64.load32_s offset=16
            local.get 0
            i64.load32_s offset=12
            local.get 4
            local.get 16
            i32.sub
            i64.extend_i32_s
            i64.mul
            i64.const 16
            i64.shr_s
            i64.add
            local.tee 38
            local.get 38
            i64.const 2147483647
            i64.ge_s
            select
            local.tee 38
            local.get 38
            i64.const -2147483647
            i64.le_s
            select
            i64.store32 offset=8
          end
          local.get 0
          local.get 4
          i32.store offset=20
        end
        local.get 0
        i32.load offset=28
        local.tee 5
        local.get 10
        local.get 5
        local.get 10
        i32.lt_s
        select
        local.get 10
        local.get 4
        local.get 5
        i32.lt_s
        select
        local.set 10
        local.get 0
        i32.load
        local.tee 0
        i32.load offset=24
        local.tee 16
        local.get 4
        i32.le_s
        br_if 0 (;@2;)
      end
      local.get 8
      i32.const 1
      i32.and
      local.set 11
      local.get 10
      local.get 16
      i32.gt_s
      local.set 8
      i32.wrap_i64
      block  ;; label = @2
        local.get 32
        i32.const 0
        local.get 1
        local.get 9
        i32.gt_s
        select
        i32.eqz
        if  ;; label = @3
          local.get 17
          i32.const 16
          i32.shr_s
          local.set 19
          br 1 (;@2;)
        end
        local.get 20
        local.get 17
        i32.sub
        i32.const 16
        i32.shr_s
        local.set 15
        block  ;; label = @3
          local.get 3
          local.get 4
          i32.const 16
          i32.shr_s
          local.tee 0
          i32.eq
          if  ;; label = @4
            local.get 3
            local.set 0
            br 1 (;@3;)
          end
          local.get 2
          i32.const 0
          local.get 2
          i32.load
          i32.load offset=52
          call_indirect (type 3)
          local.tee 1
          local.get 17
          i32.const 16
          i32.shr_s
          local.get 3
          local.get 15
          local.get 0
          local.get 3
          i32.sub
          local.get 1
          i32.load
          i32.load offset=20
          call_indirect (type 9)
        end
        i32.const 0
        local.set 9
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=1096
          local.get 0
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load offset=1092
            local.set 9
            br 1 (;@3;)
          end
          local.get 2
          local.get 0
          i32.store offset=1096
          local.get 2
          local.get 2
          i32.load offset=16
          local.get 2
          i32.load offset=36
          local.get 0
          local.get 2
          i32.load offset=24
          i32.sub
          i32.mul
          i32.add
          local.get 2
          i32.load offset=20
          i32.sub
          local.tee 9
          i32.store offset=1092
        end
        local.get 17
        i32.const 16
        i32.shr_s
        local.set 19
        local.get 4
        local.get 0
        i32.const 16
        i32.shl
        i32.sub
        i32.const 255
        i32.mul
        i32.const 32768
        i32.add
        i32.const 16
        i32.shr_u
        local.set 3
        local.get 9
        if  ;; label = @3
          local.get 15
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 3
          i32.const 255
          i32.and
          local.set 21
          local.get 9
          local.get 19
          i32.add
          local.set 3
          i32.const 0
          local.set 0
          local.get 15
          i32.const 16
          i32.ge_u
          if  ;; label = @4
            local.get 15
            i32.const 2147483632
            i32.and
            local.set 0
            local.get 21
            i32x4.splat
            local.set 43
            i32.const 0
            local.set 9
            loop  ;; label = @5
              local.get 3
              local.get 9
              i32.add
              local.tee 1
              local.get 43
              local.get 1
              v128.load align=1
              local.tee 44
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              i32x4.add
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i32x4.min_u
              local.get 43
              local.get 44
              local.get 43
              i8x16.shuffle 4 5 6 7 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              i32x4.add
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i32x4.min_u
              i16x8.narrow_i32x4_u
              local.get 43
              local.get 44
              local.get 43
              i8x16.shuffle 8 9 10 11 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              i32x4.add
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i32x4.min_u
              local.get 43
              local.get 44
              local.get 43
              i8x16.shuffle 12 13 14 15 0 0 0 0 0 0 0 0 0 0 0 0
              i16x8.extend_low_i8x16_u
              i32x4.extend_low_i16x8_u
              i32x4.add
              v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
              i32x4.min_u
              i16x8.narrow_i32x4_u
              i8x16.narrow_i16x8_u
              v128.store align=1
              local.get 9
              i32.const 16
              i32.add
              local.tee 9
              local.get 0
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            local.get 15
            i32.eq
            br_if 2 (;@2;)
          end
          loop  ;; label = @4
            local.get 0
            local.get 3
            i32.add
            local.tee 1
            i32.const 255
            local.get 21
            local.get 1
            i32.load8_u
            i32.add
            local.tee 1
            local.get 1
            i32.const 255
            i32.ge_u
            select
            i32.store8
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 15
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 2
        i32.load
        local.set 1
        local.get 3
        i32.const 255
        i32.and
        i32.const 255
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.const 0
          local.get 1
          i32.load offset=52
          call_indirect (type 3)
          local.tee 1
          local.get 19
          local.get 0
          local.get 15
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 6)
          br 1 (;@2;)
        end
        local.get 2
        local.get 19
        local.get 0
        local.get 15
        local.get 3
        i32.const 255
        i32.and
        local.get 1
        i32.load offset=64
        call_indirect (type 9)
      end
      i32.const 1
      i32.const -1
      local.get 11
      select
      local.set 36
      local.get 16
      local.get 10
      local.get 8
      select
      local.set 0
      local.get 22
      i32.const 16
      i32.shl
      local.set 37
      local.get 13
      i32.gt_u
      local.set 23
      loop  ;; label = @2
        local.get 4
        i32.const 16384
        i32.add
        local.get 4
        i32.const -65536
        i32.and
        i32.const 65536
        i32.add
        local.tee 1
        local.get 0
        local.get 0
        local.get 1
        i32.gt_s
        select
        local.tee 0
        local.get 0
        local.get 4
        i32.sub
        local.tee 11
        i32.const 16384
        i32.and
        local.tee 3
        select
        local.tee 1
        local.get 4
        i32.sub
        i32.const 255
        i32.mul
        i32.const 32768
        i32.add
        local.get 14
        i32.load offset=44
        local.set 8
        local.get 14
        i32.load offset=52
        local.set 5
        i32.const 0
        local.set 27
        block  ;; label = @3
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 16
          i32.shr_s
          local.tee 10
          local.get 2
          i32.load offset=1096
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load offset=1092
            local.set 27
            br 1 (;@3;)
          end
          local.get 2
          local.get 10
          i32.store offset=1096
          local.get 2
          local.get 2
          i32.load offset=16
          local.get 2
          i32.load offset=36
          local.get 10
          local.get 2
          i32.load offset=24
          i32.sub
          i32.mul
          i32.add
          local.get 2
          i32.load offset=20
          i32.sub
          local.tee 27
          i32.store offset=1092
        end
        i32.const 16
        i32.shr_u
        local.set 31
        block  ;; label = @3
          local.get 4
          local.get 8
          i32.load offset=24
          i32.lt_s
          if  ;; label = @4
            local.get 14
            i32.const 44
            i32.add
            local.set 22
            i32.const 0
            local.set 30
            i32.const 2147483647
            local.set 12
            local.get 17
            local.set 3
            local.get 18
            local.set 11
            br 1 (;@3;)
          end
          i32.const 2
          local.get 11
          i32.const 15
          i32.shr_u
          i32.const 1
          i32.and
          local.get 3
          select
          local.set 33
          local.get 1
          i32.const 16384
          i32.add
          local.set 24
          local.get 4
          i32.const 16
          i32.shr_s
          local.set 25
          local.get 7
          local.get 31
          i32.const 255
          i32.and
          local.tee 26
          i32.const 255
          i32.ne
          i32.or
          local.set 15
          i32.const 2147483647
          local.set 12
          local.get 14
          i32.const 44
          i32.add
          local.set 22
          i32.const 0
          local.set 0
          local.get 18
          local.set 11
          local.get 17
          local.set 3
          i32.const 0
          local.set 30
          local.get 19
          local.set 21
          loop  ;; label = @4
            local.get 11
            local.set 10
            local.get 32
            i32.const 0
            i32.ne
            local.get 0
            local.get 8
            local.tee 9
            i32.load8_s offset=39
            i32.add
            local.tee 0
            local.get 36
            i32.and
            i32.const 0
            i32.ne
            i32.xor
            local.set 11
            block  ;; label = @5
              block  ;; label = @6
                local.get 10
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 11
                br_if 0 (;@6;)
                local.get 9
                local.get 1
                i32.store offset=20
                local.get 9
                i64.const -2147483647
                i64.const 2147483647
                local.get 9
                i32.load offset=12
                local.get 33
                i32.shr_s
                i64.extend_i32_s
                local.get 9
                i32.load offset=8
                local.tee 8
                i64.extend_i32_s
                i64.add
                local.tee 38
                local.get 38
                i64.const 2147483647
                i64.ge_s
                select
                local.tee 38
                local.get 38
                i64.const -2147483647
                i64.le_s
                select
                i32.wrap_i64
                local.tee 28
                i32.store offset=8
                local.get 20
                local.get 28
                local.get 20
                local.get 28
                i32.lt_s
                select
                local.set 13
                local.get 8
                local.get 20
                local.get 8
                local.get 20
                i32.lt_s
                select
                local.set 29
                local.get 17
                local.get 22
                i32.load offset=8
                local.tee 10
                local.get 10
                local.get 17
                i32.lt_s
                select
                local.set 16
                local.get 7
                local.set 8
                block  ;; label = @7
                  local.get 15
                  br_if 0 (;@7;)
                  i32.const 1
                  local.set 8
                  local.get 21
                  local.get 3
                  i32.const 16
                  i32.shr_s
                  i32.gt_s
                  br_if 0 (;@7;)
                  local.get 21
                  local.get 10
                  i32.const 16
                  i32.shr_s
                  i32.gt_s
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 8
                  local.get 9
                  i32.load
                  local.tee 10
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 10
                  i32.load offset=24
                  local.get 1
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 28
                  i32.const 65536
                  i32.add
                  local.get 10
                  i32.load offset=8
                  local.get 10
                  i32.load offset=12
                  local.tee 10
                  i32.const 31
                  i32.shr_s
                  local.tee 8
                  local.get 8
                  local.get 10
                  i32.xor
                  i32.sub
                  i32.add
                  i32.ge_s
                  local.set 8
                end
                local.get 2
                local.get 25
                local.get 3
                local.get 29
                local.get 16
                local.get 13
                local.get 30
                local.get 9
                i32.load offset=32
                local.get 26
                local.get 27
                local.get 8
                call $fn_2127
                local.get 29
                local.get 9
                i32.load offset=8
                local.tee 8
                local.get 8
                local.get 29
                i32.lt_s
                select
                i32.const 65535
                i32.add
                i32.const 16
                i32.shr_s
                local.set 21
                br 1 (;@5;)
              end
              local.get 9
              i32.load offset=8
              local.set 8
              local.get 11
              local.get 10
              i32.const 1
              i32.xor
              i32.and
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 9
                i32.load offset=32
                local.set 30
                local.get 9
                local.set 22
                local.get 8
                local.get 17
                local.get 8
                local.get 17
                i32.gt_s
                select
                local.set 3
              end
              local.get 9
              local.get 1
              i32.store offset=20
              local.get 9
              i64.const -2147483647
              i64.const 2147483647
              local.get 9
              i32.load offset=12
              local.get 33
              i32.shr_s
              i64.extend_i32_s
              local.get 8
              i64.extend_i32_s
              i64.add
              local.tee 38
              local.get 38
              i64.const 2147483647
              i64.ge_s
              select
              local.tee 38
              local.get 38
              i64.const -2147483647
              i64.le_s
              select
              i64.store32 offset=8
            end
            local.get 9
            i32.load
            local.set 8
            local.get 1
            local.get 9
            i32.load offset=28
            local.tee 13
            i32.ge_s
            if  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.load8_s offset=37
                    local.tee 10
                    i32.const 0
                    i32.lt_s
                    if  ;; label = @9
                      local.get 9
                      local.get 9
                      i32.load offset=8
                      i32.store offset=40
                      local.get 9
                      local.get 9
                      i32.load offset=20
                      i32.store offset=80
                      local.get 9
                      call $fn_3604
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                    local.get 10
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 9
                    local.get 9
                    i32.load offset=8
                    i32.store offset=72
                    local.get 9
                    local.get 9
                    i32.load offset=20
                    i32.store offset=76
                    local.get 9
                    call $fn_3603
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 9
                  i32.load offset=28
                  local.get 1
                  i32.le_s
                  br_if 1 (;@6;)
                end
              end
              local.get 9
              i32.load offset=28
              local.set 13
            end
            block  ;; label = @5
              local.get 1
              local.get 13
              i32.ge_s
              if  ;; label = @6
                local.get 9
                i32.load offset=4
                local.tee 16
                local.get 9
                i32.load
                local.tee 10
                i32.store
                local.get 10
                local.get 16
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 9
              i32.load offset=8
              local.tee 28
              local.set 10
              local.get 5
              local.get 28
              i32.gt_s
              if  ;; label = @6
                local.get 9
                i32.load offset=4
                local.tee 29
                local.set 16
                loop  ;; label = @7
                  local.get 16
                  local.tee 10
                  i32.load offset=4
                  local.tee 16
                  if  ;; label = @8
                    local.get 10
                    i32.load offset=8
                    local.get 28
                    i32.gt_s
                    br_if 1 (;@7;)
                  end
                end
                local.get 9
                local.get 10
                i32.load
                i32.ne
                if  ;; label = @7
                  local.get 29
                  local.get 9
                  i32.load
                  local.tee 16
                  i32.store
                  local.get 16
                  local.get 29
                  i32.store offset=4
                  local.get 9
                  local.get 10
                  i32.store offset=4
                  local.get 9
                  local.get 10
                  i32.load
                  local.tee 16
                  i32.store
                  local.get 16
                  local.get 9
                  i32.store offset=4
                  local.get 10
                  local.get 9
                  i32.store
                end
                local.get 5
                local.set 10
              end
              local.get 13
              local.get 12
              local.get 12
              local.get 13
              i32.gt_s
              select
              local.set 12
              block  ;; label = @6
                local.get 23
                br_if 0 (;@6;)
                local.get 9
                i32.load offset=4
                local.tee 5
                i32.load offset=4
                i32.eqz
                br_if 0 (;@6;)
                local.get 24
                local.get 12
                local.get 5
                i32.load offset=12
                local.get 5
                i32.load offset=8
                i32.add
                local.get 9
                i32.load offset=12
                local.get 28
                i32.add
                i32.gt_s
                select
                local.set 12
              end
              local.get 10
              local.set 5
            end
            local.get 8
            i32.load offset=24
            local.get 4
            i32.le_s
            br_if 0 (;@4;)
          end
        end
        local.get 11
        if  ;; label = @3
          local.get 17
          local.get 22
          i32.load offset=8
          local.tee 10
          local.get 10
          local.get 17
          i32.lt_s
          select
          local.set 11
          i32.const 1
          local.set 0
          block  ;; label = @4
            local.get 7
            br_if 0 (;@4;)
            i32.const 0
            local.set 0
            local.get 31
            i32.const 255
            i32.and
            i32.const 255
            i32.ne
            br_if 0 (;@4;)
            local.get 22
            i32.load offset=4
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 22
            i32.load offset=24
            local.get 1
            i32.ge_s
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=8
            i32.const 65536
            i32.add
            local.get 10
            local.get 22
            i32.load offset=12
            local.tee 5
            i32.const 31
            i32.shr_s
            local.tee 0
            local.get 0
            local.get 5
            i32.xor
            i32.sub
            i32.add
            i32.ge_s
            local.set 0
          end
          local.get 2
          local.get 4
          i32.const 16
          i32.shr_s
          local.get 3
          local.get 20
          local.get 11
          local.get 20
          local.get 30
          i32.const 0
          local.get 31
          i32.const 255
          i32.and
          local.get 27
          local.get 0
          call $fn_2127
        end
        local.get 7
        if  ;; label = @3
          local.get 2
          local.get 4
          local.get 1
          local.get 2
          i32.load
          i32.load offset=72
          call_indirect (type 4)
        end
        local.get 1
        local.get 37
        i32.ge_s
        br_if 1 (;@1;)
        local.get 1
        local.get 8
        i32.load offset=24
        local.tee 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.get 12
          local.get 0
          local.get 12
          i32.lt_s
          select
          local.set 0
          local.get 1
          local.set 4
          br 1 (;@2;)
        end
        local.get 8
        i32.load offset=8
        local.tee 3
        local.get 8
        i32.load offset=4
        local.tee 10
        i32.load offset=8
        i32.ge_s
        if  ;; label = @3
          local.get 1
          i32.const 16384
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 8
            i32.load offset=4
            local.tee 3
            i32.load offset=4
            if  ;; label = @5
              local.get 0
              local.get 12
              local.get 3
              i32.load offset=12
              local.get 3
              i32.load offset=8
              i32.add
              local.get 8
              i32.load offset=12
              local.get 8
              i32.load offset=8
              i32.add
              i32.gt_s
              select
              local.set 12
            end
            local.get 8
            i32.load offset=28
            local.tee 3
            local.get 12
            local.get 3
            local.get 12
            i32.lt_s
            select
            local.get 12
            local.get 1
            local.get 3
            i32.lt_s
            select
            local.set 12
            local.get 8
            i32.load
            local.tee 8
            i32.load offset=24
            local.tee 3
            local.get 1
            i32.le_s
            br_if 0 (;@4;)
          end
        else
          loop  ;; label = @4
            local.get 10
            local.tee 0
            i32.load offset=4
            local.tee 10
            if  ;; label = @5
              local.get 0
              i32.load offset=8
              local.get 3
              i32.gt_s
              br_if 1 (;@4;)
            end
          end
          local.get 1
          i32.const 16384
          i32.add
          local.set 5
          loop  ;; label = @4
            local.get 8
            local.tee 3
            i32.load
            local.set 8
            block  ;; label = @5
              loop  ;; label = @6
                local.get 0
                local.tee 4
                i32.load
                local.tee 0
                local.get 3
                i32.eq
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=8
                local.get 3
                i32.load offset=8
                i32.lt_s
                br_if 0 (;@6;)
              end
              local.get 3
              i32.load offset=4
              local.tee 0
              local.get 8
              i32.store
              local.get 8
              local.get 0
              i32.store offset=4
              local.get 3
              local.get 4
              i32.store offset=4
              local.get 3
              local.get 4
              i32.load
              local.tee 0
              i32.store
              local.get 0
              local.get 3
              i32.store offset=4
              local.get 4
              local.get 3
              i32.store
            end
            local.get 3
            i32.load offset=4
            local.tee 0
            i32.load offset=4
            if  ;; label = @5
              local.get 5
              local.get 12
              local.get 0
              i32.load offset=12
              local.get 0
              i32.load offset=8
              i32.add
              local.get 3
              i32.load offset=12
              local.get 3
              i32.load offset=8
              i32.add
              i32.gt_s
              select
              local.set 12
            end
            local.get 3
            i32.load
            local.tee 0
            i32.load
            if  ;; label = @5
              local.get 5
              local.get 12
              local.get 3
              i32.load offset=12
              local.get 3
              i32.load offset=8
              i32.add
              local.get 0
              i32.load offset=12
              local.get 0
              i32.load offset=8
              i32.add
              i32.gt_s
              select
              local.set 12
            end
            local.get 3
            i32.load offset=28
            local.tee 0
            local.get 12
            local.get 0
            local.get 12
            i32.lt_s
            select
            local.get 12
            local.get 0
            local.get 1
            i32.gt_s
            select
            local.set 12
            local.get 3
            local.set 0
            local.get 8
            i32.load offset=24
            local.tee 3
            local.get 1
            i32.le_s
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 12
        local.get 3
        local.get 12
        i32.lt_s
        select
        local.set 0
        local.get 1
        local.set 4
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 14
    i32.const 914416
    i32.store offset=84
    call $fn_280
    drop
    call $fn_264
    drop
    local.get 14
    i32.const 640
    i32.add
    global.set 0)
  ;; Function 3601
  ;; Public source: winding_mono_conic(SkConic const&, float, float, int*) | src/core/SkPathPriv.cpp | match: exact
  ;; Direct call path from pencil_path_contains
  (func $via_path_contains_3601 (type 42) (param i32 f32 f32 i32) (result i32)
    (local f32 f32 f32 f32 f32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      local.get 2
      local.get 0
      f32.load offset=20
      local.tee 4
      local.get 0
      f32.load offset=4
      local.tee 5
      local.get 4
      local.get 5
      f32.lt
      local.tee 11
      select
      f32.lt
      br_if 0 (;@1;)
      local.get 2
      local.get 5
      local.get 4
      local.get 11
      select
      local.tee 7
      f32.gt
      br_if 0 (;@1;)
      local.get 0
      f32.load
      local.set 6
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          local.get 5
          f32.eq
          if  ;; label = @4
            local.get 1
            local.get 0
            f32.load offset=16
            local.tee 8
            f32.eq
            br_if 2 (;@2;)
            local.get 6
            local.get 1
            f32.sub
            local.get 8
            local.get 1
            f32.sub
            f32.mul
            f32.const 0x0p+0 (;=0;)
            f32.le
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          local.get 2
          local.get 5
          f32.ne
          br_if 1 (;@2;)
          local.get 1
          local.get 6
          f32.ne
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 3
        i32.load
        i32.const 1
        i32.add
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      local.get 7
      f32.eq
      br_if 0 (;@1;)
      i32.const -1
      i32.const 1
      local.get 11
      select
      local.set 9
      block  ;; label = @2
        block (result f32)  ;; label = @3
          local.get 4
          local.get 5
          local.get 2
          local.get 0
          f32.load offset=12
          local.get 0
          f32.load offset=24
          local.tee 4
          f32.mul
          local.get 2
          local.get 4
          f32.mul
          f32.sub
          f32.add
          local.tee 4
          local.get 4
          f32.add
          f32.sub
          f32.add
          local.get 4
          local.get 5
          f32.sub
          local.tee 4
          local.get 4
          f32.add
          local.get 5
          local.get 2
          f32.sub
          local.get 10
          i32.const 8
          i32.add
          call $fn_711
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 1
            local.get 9
            i32.sub
            i32.const 3
            i32.shl
            i32.add
            f32.load
            br 1 (;@3;)
          end
          local.get 0
          f32.load
          local.tee 4
          local.get 10
          f32.load offset=8
          local.tee 5
          local.get 0
          f32.load offset=24
          local.tee 7
          local.get 0
          f32.load offset=8
          f32.mul
          local.tee 6
          local.get 4
          f32.sub
          local.tee 8
          local.get 8
          f32.add
          local.get 5
          local.get 4
          local.get 0
          f32.load offset=16
          local.get 6
          local.get 6
          f32.add
          f32.sub
          f32.add
          f32.mul
          f32.add
          f32.mul
          f32.add
          local.get 5
          local.get 7
          f32.const -0x1p+0 (;=-1;)
          f32.add
          local.tee 4
          local.get 4
          f32.add
          local.tee 4
          local.get 5
          local.get 4
          f32.mul
          f32.sub
          f32.mul
          f32.const 0x1p+0 (;=1;)
          f32.add
          f32.div
        end
        local.tee 5
        local.get 1
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=16
        local.get 1
        f32.eq
        if  ;; label = @3
          local.get 2
          local.get 0
          f32.load offset=20
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 3
        i32.load
        i32.const 1
        i32.add
        i32.store
        i32.const 0
        local.set 9
        br 1 (;@1;)
      end
      local.get 9
      i32.const 0
      local.get 1
      local.get 5
      f32.gt
      select
      local.set 9
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 9)
  ;; Function 3602
  ;; Public source: winding_mono_quad(SkSpan<SkPoint const, 4294967295ul>, float, float, int*) | src/core/SkPathPriv.cpp | match: exact
  ;; Direct call path from pencil_path_contains
  (func $via_path_contains_3602 (type 208) (param i32 i32 f32 f32 i32) (result i32)
    (local f32 f32 f32 f32 f32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 2
          i32.le_u
          br_if 0 (;@3;)
          i32.const 0
          local.set 1
          local.get 3
          local.get 0
          f32.load offset=20
          local.tee 5
          local.get 0
          f32.load offset=4
          local.tee 6
          local.get 5
          local.get 6
          f32.lt
          local.tee 11
          select
          f32.lt
          br_if 2 (;@1;)
          local.get 3
          local.get 6
          local.get 5
          local.get 11
          select
          local.tee 8
          f32.gt
          br_if 2 (;@1;)
          local.get 0
          f32.load
          local.set 7
          block  ;; label = @4
            local.get 5
            local.get 6
            f32.eq
            if  ;; label = @5
              local.get 2
              local.get 0
              f32.load offset=16
              local.tee 9
              f32.eq
              br_if 3 (;@2;)
              local.get 7
              local.get 2
              f32.sub
              local.get 9
              local.get 2
              f32.sub
              f32.mul
              f32.const 0x0p+0 (;=0;)
              f32.le
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
            local.get 3
            local.get 6
            f32.ne
            br_if 2 (;@2;)
            local.get 2
            local.get 7
            f32.ne
            br_if 2 (;@2;)
          end
          local.get 4
          local.get 4
          i32.load
          i32.const 1
          i32.add
          i32.store
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 3
      local.get 8
      f32.eq
      br_if 0 (;@1;)
      i32.const -1
      i32.const 1
      local.get 11
      select
      local.set 1
      block  ;; label = @2
        block (result f32)  ;; label = @3
          local.get 5
          local.get 6
          local.get 0
          f32.load offset=12
          local.tee 5
          local.get 5
          f32.add
          f32.sub
          f32.add
          local.get 5
          local.get 6
          f32.sub
          local.tee 5
          local.get 5
          f32.add
          local.get 6
          local.get 3
          f32.sub
          local.get 10
          i32.const 8
          i32.add
          call $fn_711
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 1
            local.get 1
            i32.sub
            i32.const 3
            i32.shl
            i32.add
            f32.load
            br 1 (;@3;)
          end
          local.get 0
          f32.load
          local.tee 6
          local.get 10
          f32.load offset=8
          local.tee 7
          local.get 0
          f32.load offset=8
          local.tee 5
          local.get 6
          f32.sub
          local.tee 8
          local.get 8
          f32.add
          local.get 7
          local.get 6
          local.get 0
          f32.load offset=16
          local.get 5
          local.get 5
          f32.add
          f32.sub
          f32.add
          f32.mul
          f32.add
          f32.mul
          f32.add
        end
        local.tee 6
        local.get 2
        f32.sub
        f32.abs
        f32.const 0x1p-12 (;=0.000244141;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        f32.load offset=16
        local.get 2
        f32.eq
        if  ;; label = @3
          local.get 3
          local.get 0
          f32.load offset=20
          f32.eq
          br_if 1 (;@2;)
        end
        local.get 4
        local.get 4
        i32.load
        i32.const 1
        i32.add
        i32.store
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 1
      i32.const 0
      local.get 2
      local.get 6
      f32.gt
      select
      local.set 1
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 3603
  ;; Public source: SkAnalyticQuadraticEdge::updateQuadratic() | src/core/SkAnalyticEdge.cpp | match: close
  (func $fn_3603 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load8_u offset=38
    local.set 10
    local.get 0
    i32.load offset=52
    local.set 7
    local.get 0
    i32.load offset=48
    local.set 8
    local.get 0
    i32.load offset=44
    local.set 5
    local.get 0
    i32.load offset=40
    local.set 4
    local.get 0
    i32.load8_s offset=37
    local.set 2
    loop  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.sub
        local.set 11
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 2
                  i32.lt_s
                  local.tee 12
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 7
                    local.get 10
                    i32.shr_s
                    local.tee 1
                    i32.add
                    local.set 5
                    local.get 4
                    local.get 8
                    local.get 10
                    i32.shr_s
                    i32.add
                    local.set 4
                    local.get 1
                    local.get 1
                    i32.const 31
                    i32.shr_s
                    local.tee 3
                    i32.xor
                    local.get 3
                    i32.sub
                    i32.const 131071
                    i32.le_u
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=76
                      local.set 9
                      br 2 (;@7;)
                    end
                    local.get 0
                    i32.load offset=76
                    local.set 9
                    local.get 8
                    local.get 8
                    i32.const 31
                    i32.shr_s
                    local.tee 1
                    i32.xor
                    local.get 1
                    i32.sub
                    i64.extend_i32_u
                    local.get 7
                    local.get 7
                    i32.const 31
                    i32.shr_s
                    local.tee 1
                    i32.xor
                    local.get 1
                    i32.sub
                    i64.extend_i32_u
                    i64.const 6
                    i64.shl
                    i64.ge_u
                    br_if 1 (;@7;)
                    block (result i32)  ;; label = @9
                      i32.const 2147483647
                      local.get 5
                      local.get 9
                      i32.sub
                      local.tee 6
                      i32.const 1024
                      i32.lt_u
                      br_if 0 (;@9;)
                      drop
                      local.get 4
                      local.get 0
                      i32.load offset=72
                      i32.sub
                      i32.const 10
                      i32.shr_s
                      local.set 3
                      block  ;; label = @10
                        local.get 6
                        i32.const 10
                        i32.shr_s
                        local.tee 1
                        local.get 6
                        i32.const 31
                        i32.shr_s
                        local.tee 2
                        i32.xor
                        local.get 2
                        i32.sub
                        i32.const 8
                        i32.sub
                        i32.const 1015
                        i32.gt_u
                        br_if 0 (;@10;)
                        local.get 3
                        local.get 3
                        i32.const 31
                        i32.shr_s
                        local.tee 2
                        i32.xor
                        local.get 2
                        i32.sub
                        i32.const 4095
                        i32.gt_u
                        br_if 0 (;@10;)
                        block (result i32)  ;; label = @11
                          local.get 1
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            i32.const 0
                            i32.const 0
                            local.get 1
                            i32.sub
                            i32.const 2
                            i32.shl
                            i32.const 135464
                            i32.add
                            i32.load
                            i32.sub
                            br 1 (;@11;)
                          end
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.const 135464
                          i32.add
                          i32.load
                        end
                        local.get 3
                        i32.mul
                        i32.const 6
                        i32.shr_s
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 32768
                      i32.add
                      i32.const 65535
                      i32.le_u
                      if  ;; label = @10
                        local.get 3
                        i32.const 16
                        i32.shl
                        local.get 1
                        i32.div_s
                        br 1 (;@9;)
                      end
                      i64.const -2147483647
                      i64.const 2147483647
                      local.get 3
                      i64.extend_i32_s
                      i64.const 16
                      i64.shl
                      local.get 1
                      i64.extend_i32_s
                      i64.div_s
                      local.tee 13
                      local.get 13
                      i64.const 2147483647
                      i64.ge_s
                      select
                      local.tee 13
                      local.get 13
                      i64.const -2147483647
                      i64.le_s
                      select
                      i32.wrap_i64
                    end
                    local.set 2
                    local.get 4
                    local.get 5
                    local.get 5
                    i32.const 32768
                    i32.add
                    i32.const -65536
                    i32.and
                    local.tee 1
                    local.get 0
                    i32.load offset=68
                    local.tee 3
                    local.get 1
                    local.get 3
                    i32.lt_s
                    select
                    local.tee 3
                    i32.sub
                    i64.extend_i32_s
                    local.get 2
                    i64.extend_i32_s
                    i64.mul
                    i64.const 16
                    i64.shr_u
                    i32.wrap_i64
                    i32.sub
                    br 2 (;@6;)
                  end
                  local.get 0
                  i32.load offset=64
                  local.set 1
                  local.get 0
                  i32.load offset=68
                  local.tee 3
                  local.get 0
                  i32.load offset=76
                  local.tee 9
                  i32.sub
                  local.tee 2
                  i32.const 1024
                  i32.lt_u
                  if  ;; label = @8
                    i32.const 0
                    local.set 6
                    local.get 1
                    local.set 4
                    local.get 3
                    local.set 5
                    br 6 (;@2;)
                  end
                  local.get 1
                  local.get 0
                  i32.load offset=72
                  local.tee 6
                  i32.sub
                  i32.const 10
                  i32.shr_s
                  local.set 4
                  block  ;; label = @8
                    local.get 2
                    i32.const 10
                    i32.shr_s
                    local.tee 5
                    local.get 2
                    i32.const 31
                    i32.shr_s
                    local.tee 2
                    i32.xor
                    local.get 2
                    i32.sub
                    i32.const 8
                    i32.sub
                    i32.const 1015
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 4
                    i32.const 31
                    i32.shr_s
                    local.tee 2
                    i32.xor
                    local.get 2
                    i32.sub
                    i32.const 4095
                    i32.gt_u
                    br_if 0 (;@8;)
                    block (result i32)  ;; label = @9
                      local.get 5
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        i32.const 0
                        i32.const 0
                        local.get 5
                        i32.sub
                        i32.const 2
                        i32.shl
                        i32.const 135464
                        i32.add
                        i32.load
                        i32.sub
                        br 1 (;@9;)
                      end
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.const 135464
                      i32.add
                      i32.load
                    end
                    local.get 4
                    i32.mul
                    i32.const 6
                    i32.shr_s
                    local.set 2
                    local.get 3
                    local.set 5
                    local.get 1
                    local.set 4
                    br 4 (;@4;)
                  end
                  block (result i32)  ;; label = @8
                    local.get 4
                    i32.const 32768
                    i32.add
                    i32.const 65535
                    i32.le_u
                    if  ;; label = @9
                      local.get 4
                      i32.const 16
                      i32.shl
                      local.get 5
                      i32.div_s
                      br 1 (;@8;)
                    end
                    i64.const -2147483647
                    i64.const 2147483647
                    local.get 4
                    i64.extend_i32_s
                    i64.const 16
                    i64.shl
                    local.get 5
                    i64.extend_i32_s
                    i64.div_s
                    local.tee 13
                    local.get 13
                    i64.const 2147483647
                    i64.ge_s
                    select
                    local.tee 13
                    local.get 13
                    i64.const -2147483647
                    i64.le_s
                    select
                    i32.wrap_i64
                  end
                  local.set 2
                  local.get 1
                  local.set 4
                  local.get 3
                  local.set 5
                  br 2 (;@5;)
                end
                block (result i32)  ;; label = @7
                  i32.const 2147483647
                  local.get 5
                  i32.const -8192
                  i32.sub
                  i32.const -16384
                  i32.and
                  local.tee 1
                  local.get 0
                  i32.load offset=68
                  local.tee 3
                  local.get 1
                  local.get 3
                  i32.lt_s
                  select
                  local.tee 3
                  local.get 9
                  i32.sub
                  local.tee 6
                  i32.const 1024
                  i32.lt_u
                  br_if 0 (;@7;)
                  drop
                  local.get 4
                  local.get 0
                  i32.load offset=72
                  i32.sub
                  i32.const 10
                  i32.shr_s
                  local.set 2
                  block  ;; label = @8
                    local.get 6
                    i32.const 10
                    i32.shr_s
                    local.tee 1
                    local.get 6
                    i32.const 31
                    i32.shr_s
                    local.tee 6
                    i32.xor
                    local.get 6
                    i32.sub
                    i32.const 8
                    i32.sub
                    i32.const 1015
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 2
                    i32.const 31
                    i32.shr_s
                    local.tee 6
                    i32.xor
                    local.get 6
                    i32.sub
                    i32.const 4095
                    i32.gt_u
                    br_if 0 (;@8;)
                    block (result i32)  ;; label = @9
                      local.get 1
                      i32.const 0
                      i32.gt_s
                      if  ;; label = @10
                        i32.const 0
                        i32.const 0
                        local.get 1
                        i32.sub
                        i32.const 2
                        i32.shl
                        i32.const 135464
                        i32.add
                        i32.load
                        i32.sub
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.const 135464
                      i32.add
                      i32.load
                    end
                    local.get 2
                    i32.mul
                    i32.const 6
                    i32.shr_s
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const 32768
                  i32.add
                  i32.const 65535
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 16
                    i32.shl
                    local.get 1
                    i32.div_s
                    br 1 (;@7;)
                  end
                  i64.const -2147483647
                  i64.const 2147483647
                  local.get 2
                  i64.extend_i32_s
                  i64.const 16
                  i64.shl
                  local.get 1
                  i64.extend_i32_s
                  i64.div_s
                  local.tee 13
                  local.get 13
                  i64.const 2147483647
                  i64.ge_s
                  select
                  local.tee 13
                  local.get 13
                  i64.const -2147483647
                  i64.le_s
                  select
                  i32.wrap_i64
                end
                local.set 2
                local.get 4
              end
              local.set 1
              local.get 0
              i32.load offset=60
              local.get 7
              i32.add
              local.set 7
              local.get 0
              i32.load offset=56
              local.get 8
              i32.add
              local.set 8
            end
            i32.const 0
            local.get 2
            i32.const 2147483647
            i32.eq
            br_if 1 (;@3;)
            drop
            local.get 0
            i32.load offset=72
            local.set 6
          end
          local.get 0
          local.get 6
          local.get 9
          local.get 1
          local.get 3
          local.get 2
          call $fn_5860
        end
        local.set 6
        local.get 12
        br_if 0 (;@2;)
        local.get 11
        local.set 2
        local.get 6
        i32.eqz
        br_if 1 (;@1;)
      end
    end
    local.get 0
    local.get 3
    i32.store offset=76
    local.get 0
    local.get 1
    i32.store offset=72
    local.get 0
    local.get 7
    i32.store offset=52
    local.get 0
    local.get 8
    i32.store offset=48
    local.get 0
    local.get 5
    i32.store offset=44
    local.get 0
    local.get 4
    i32.store offset=40
    local.get 0
    local.get 11
    i32.store8 offset=37
    local.get 6)
  ;; Function 3604
  ;; Public source: SkAnalyticCubicEdge::updateCubic() | src/core/SkAnalyticEdge.cpp | match: close
  (func $fn_3604 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load8_u offset=84
    local.set 9
    local.get 0
    i32.load8_u offset=38
    local.set 10
    local.get 0
    i32.load offset=44
    local.set 5
    local.get 0
    i32.load offset=40
    local.set 6
    local.get 0
    i32.load8_s offset=37
    local.set 7
    loop  ;; label = @1
      block  ;; label = @2
        local.get 7
        i32.const -2
        i32.le_s
        if  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=56
          local.tee 2
          local.get 0
          i32.load offset=64
          i32.add
          i32.store offset=56
          local.get 0
          local.get 0
          i32.load offset=60
          local.tee 1
          local.get 0
          i32.load offset=68
          i32.add
          i32.store offset=60
          local.get 0
          local.get 0
          i32.load offset=48
          local.tee 3
          local.get 2
          local.get 10
          i32.shr_s
          i32.add
          i32.store offset=48
          local.get 0
          local.get 0
          i32.load offset=52
          local.tee 2
          local.get 1
          local.get 10
          i32.shr_s
          i32.add
          i32.store offset=52
          local.get 2
          local.get 9
          i32.shr_s
          local.get 5
          i32.add
          local.set 1
          local.get 3
          local.get 9
          i32.shr_s
          local.get 6
          i32.add
          local.set 2
          local.get 0
          i32.load offset=76
          local.set 3
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=72
        local.set 2
        local.get 0
        i32.load offset=76
        local.tee 3
        local.set 1
      end
      i32.const 0
      local.get 7
      i32.const 1
      i32.add
      local.tee 7
      local.get 3
      local.get 1
      local.get 5
      local.get 1
      local.get 5
      i32.gt_s
      select
      local.tee 5
      i32.const -8192
      i32.sub
      i32.const -16384
      i32.and
      local.tee 4
      i32.lt_s
      local.tee 8
      select
      local.set 11
      block (result i32)  ;; label = @2
        i32.const 2147483647
        local.get 3
        local.get 4
        local.get 8
        select
        local.tee 3
        local.get 0
        i32.load offset=80
        local.tee 8
        i32.sub
        local.tee 4
        i32.const 1024
        i32.lt_u
        br_if 0 (;@2;)
        drop
        local.get 4
        i32.const 10
        i32.shr_s
        local.set 1
        local.get 2
        local.get 6
        i32.sub
        i32.const 10
        i32.shr_s
        local.tee 4
        i32.const 32768
        i32.add
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 4
          i32.const 16
          i32.shl
          local.get 1
          i32.div_s
          br 1 (;@2;)
        end
        i64.const -2147483647
        i64.const 2147483647
        local.get 4
        i64.extend_i32_s
        i64.const 16
        i64.shl
        local.get 1
        i64.extend_i32_s
        i64.div_s
        local.tee 12
        local.get 12
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 12
        local.get 12
        i64.const -2147483647
        i64.le_s
        select
        i32.wrap_i64
      end
      local.set 1
      local.get 0
      local.get 6
      local.get 8
      local.get 2
      local.get 3
      local.get 1
      call $fn_5860
      local.set 1
      local.get 0
      local.get 3
      i32.store offset=80
      local.get 11
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        local.set 6
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
    end
    local.get 0
    local.get 5
    i32.store offset=44
    local.get 0
    local.get 2
    i32.store offset=40
    local.get 0
    local.get 11
    i32.store8 offset=37
    local.get 1)
  ;; Function 3605
  (func $fn_3605 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 2
    f32.load
    f32.const 0x1p+6 (;=64;)
    f32.mul
    i32.trunc_sat_f32_s
    local.set 5
    local.get 1
    f32.load
    f32.const 0x1p+6 (;=64;)
    f32.mul
    i32.trunc_sat_f32_s
    local.set 4
    i32.const 1
    local.set 8
    block  ;; label = @1
      local.get 1
      f32.load offset=4
      f32.const 0x1p+6 (;=64;)
      f32.mul
      i32.trunc_sat_f32_s
      local.tee 1
      local.get 2
      f32.load offset=4
      f32.const 0x1p+6 (;=64;)
      f32.mul
      i32.trunc_sat_f32_s
      local.tee 6
      i32.le_s
      if  ;; label = @2
        local.get 4
        local.set 7
        local.get 1
        local.set 2
        local.get 5
        local.set 4
        local.get 6
        local.set 1
        br 1 (;@1;)
      end
      i32.const 255
      local.set 8
      local.get 5
      local.set 7
      local.get 6
      local.set 2
    end
    i32.const 0
    local.set 6
    block  ;; label = @1
      local.get 2
      i32.const 32
      i32.add
      local.tee 10
      i32.const 6
      i32.shr_s
      local.tee 5
      local.get 1
      i32.const 32
      i32.add
      i32.const 6
      i32.shr_s
      local.tee 9
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      if  ;; label = @2
        local.get 5
        local.get 3
        i32.load offset=12
        i32.ge_s
        br_if 1 (;@1;)
        local.get 9
        local.get 3
        i32.load offset=4
        i32.le_s
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 2
      i32.sub
      local.set 1
      block (result i32)  ;; label = @2
        local.get 4
        local.get 7
        i32.sub
        local.tee 4
        i32.const 32768
        i32.add
        i32.const 65535
        i32.le_u
        if  ;; label = @3
          local.get 4
          i32.const 16
          i32.shl
          local.get 1
          i32.div_s
          br 1 (;@2;)
        end
        i64.const -2147483647
        i64.const 2147483647
        local.get 4
        i64.extend_i32_s
        i64.const 16
        i64.shl
        local.get 1
        i64.extend_i32_s
        i64.div_s
        local.tee 11
        local.get 11
        i64.const 2147483647
        i64.ge_s
        select
        local.tee 11
        local.get 11
        i64.const -2147483647
        i64.le_s
        select
        i32.wrap_i64
      end
      local.set 1
      local.get 0
      i32.const 0
      i32.store8 offset=28
      local.get 0
      local.get 5
      i32.store offset=20
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 0
      i32.const 0
      i32.store16 offset=30
      local.get 0
      local.get 8
      i32.store8 offset=29
      local.get 0
      local.get 9
      i32.const 1
      i32.sub
      i32.store offset=24
      local.get 0
      local.get 7
      local.get 1
      i64.extend_i32_s
      local.get 10
      i32.const -64
      i32.and
      local.get 2
      i32.sub
      i32.const 32
      i32.add
      i64.extend_i32_s
      i64.mul
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.add
      i32.const 10
      i32.shl
      local.tee 4
      i32.store offset=12
      i32.const 1
      local.set 6
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      local.tee 2
      local.get 5
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.store offset=20
      local.get 0
      local.get 2
      local.get 5
      i32.sub
      local.get 1
      i32.mul
      local.get 4
      i32.add
      i32.store offset=12
    end
    local.get 6)
  ;; Function 3606
  ;; Public source: SkRectClipBlitter::~SkRectClipBlitter() | src/core/SkBlitter.cpp | match: exact
  ;; Initial table slot: 1033, 1042, 1059
  (func $fn_3606 (type 0) (param i32)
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
    local.get 0
    call $free)
  ;; Function 3607
  ;; Public source: SkShaderBlitter::~SkShaderBlitter() | src/core/SkBlitter.cpp | match: likely
  ;; Initial table slot: 1031
  (func $fn_3607 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 913568
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=40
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
    i32.const 913748
    i32.store
    local.get 0
    i32.const 20
    i32.add
    call $fn_211
    drop
    local.get 0
    i32.const 913508
    i32.store
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 3608
  ;; Public source: SkBlitterClipper::apply(SkBlitter*, SkRegion const*, SkIRect const*) | src/core/SkBlitter.cpp | match: exact
  (func $fn_3608 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=16
      local.tee 4
      i32.const -1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.set 1
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 5
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=8
            local.get 5
            local.get 2
            local.get 3
            call $fn_248
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.set 1
              br 4 (;@1;)
            end
            local.get 2
            i32.load offset=16
            br_if 1 (;@3;)
            local.get 3
            i32.load offset=8
            local.tee 4
            i64.extend_i32_s
            local.get 3
            i32.load
            local.tee 6
            i64.extend_i32_s
            i64.sub
            local.tee 8
            i64.const 0
            i64.le_s
            br_if 2 (;@2;)
            local.get 3
            i32.load offset=12
            local.tee 7
            i64.extend_i32_s
            local.get 3
            i32.load offset=4
            local.tee 3
            i64.extend_i32_s
            i64.sub
            local.tee 9
            i64.const 0
            i64.le_s
            br_if 2 (;@2;)
            local.get 8
            local.get 9
            i64.or
            i64.const 2147483647
            i64.gt_u
            br_if 2 (;@2;)
            local.get 7
            local.get 2
            i32.load offset=12
            local.tee 7
            i32.gt_s
            br_if 2 (;@2;)
            local.get 4
            local.get 2
            i32.load offset=8
            local.tee 4
            i32.gt_s
            br_if 2 (;@2;)
            local.get 3
            local.get 2
            i32.load offset=4
            local.tee 3
            i32.lt_s
            br_if 2 (;@2;)
            local.get 6
            local.get 2
            i32.load
            local.tee 6
            i32.lt_s
            br_if 2 (;@2;)
            local.get 4
            i64.extend_i32_s
            local.get 6
            i64.extend_i32_s
            i64.sub
            local.tee 8
            i64.const 0
            i64.le_s
            br_if 2 (;@2;)
            local.get 7
            i64.extend_i32_s
            local.get 3
            i64.extend_i32_s
            i64.sub
            local.tee 9
            i64.const 0
            i64.le_s
            br_if 2 (;@2;)
            local.get 8
            local.get 9
            i64.or
            i64.const 2147483648
            i64.lt_u
            br_if 3 (;@1;)
            br 2 (;@2;)
          end
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 0
        local.get 2
        i32.store offset=60
        local.get 0
        local.get 1
        i32.store offset=56
        local.get 0
        i32.const 44
        i32.add
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      i32.store offset=24
      local.get 0
      local.get 2
      v128.load align=4
      v128.store offset=28 align=4
      local.get 0
      i32.const 12
      i32.add
      local.set 1
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 3609
  (func $fn_3609 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 0
    i32.store offset=12
    local.get 5
    i32.const 913808
    i32.store offset=8
    local.get 5
    local.get 5
    i32.const 8
    i32.add
    local.tee 7
    i32.store offset=24
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=16
            local.tee 4
            i32.const 1
            i32.add
            br_table 3 (;@1;) 0 (;@4;) 1 (;@3;)
          end
          local.get 7
          i32.load offset=16
          local.tee 0
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 2)
          br 2 (;@1;)
        end
        local.get 4
        i32.const 16
        i32.add
        local.set 3
        local.get 4
        i32.load offset=20
        local.set 0
        local.get 4
        i32.load offset=16
        local.set 1
        loop  ;; label = @3
          local.get 0
          local.set 4
          block (result i32)  ;; label = @4
            local.get 3
            i32.load offset=8
            local.tee 8
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.load offset=12
              local.set 0
              local.get 2
              local.get 1
              i32.store offset=4
              local.get 2
              local.get 0
              i32.store
              local.get 3
              i32.load offset=16
              local.set 0
              local.get 2
              local.get 4
              i32.store offset=12
              local.get 2
              local.get 0
              i32.store offset=8
              local.get 7
              i32.load offset=16
              local.tee 0
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              local.get 2
              local.get 0
              i32.load
              i32.load offset=24
              call_indirect (type 2)
              local.get 3
              i32.const 20
              i32.add
              br 1 (;@4;)
            end
            local.get 3
            i32.const 12
            i32.add
            local.tee 3
            local.get 8
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            drop
            local.get 1
            local.get 4
            i32.lt_s
            if  ;; label = @5
              loop  ;; label = @6
                local.get 1
                i32.const 1
                i32.add
                local.set 9
                i32.const 0
                local.set 10
                local.get 3
                local.set 0
                loop  ;; label = @7
                  local.get 0
                  i32.load
                  local.set 6
                  local.get 2
                  local.get 1
                  i32.store offset=4
                  local.get 2
                  local.get 6
                  i32.store
                  local.get 0
                  i32.load offset=4
                  local.set 6
                  local.get 2
                  local.get 9
                  i32.store offset=12
                  local.get 2
                  local.get 6
                  i32.store offset=8
                  local.get 7
                  i32.load offset=16
                  local.tee 6
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 6
                  local.get 2
                  local.get 6
                  i32.load
                  i32.load offset=24
                  call_indirect (type 2)
                  local.get 0
                  i32.const 8
                  i32.add
                  local.set 0
                  local.get 10
                  i32.const 1
                  i32.add
                  local.tee 10
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 9
                local.tee 1
                local.get 4
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            local.get 8
            i32.const 3
            i32.shl
            i32.add
          end
          local.set 3
          local.get 4
          local.set 1
          local.get 3
          i32.load offset=4
          local.tee 0
          i32.const 2147483647
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      call $fn_237
      unreachable
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    block  ;; label = @1
      local.get 7
      local.get 5
      i32.load offset=24
      local.tee 0
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 0
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 1
      local.get 0
      local.get 0
      i32.load
      local.get 1
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 3610
  (func $fn_3610 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 3
      call $fn_729
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.set 0
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      local.get 0
      i32.store offset=12
      global.get 0
      i32.const 16
      i32.sub
      local.tee 0
      global.set 0
      block  ;; label = @2
        call $fn_2665
        local.get 3
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 1
        i32.store offset=12
        local.get 3
        i32.const 4
        i32.add
        local.get 0
        i32.const 12
        i32.add
        call $fn_3312
        local.get 0
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.const 16
      i32.add
      global.set 0
      local.get 2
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
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3611
  ;; Initial table slot: 996, 1011, 1017
  (func $fn_3611 (type 0) (param i32)
    local.get 0
    i32.const 913748
    i32.store
    local.get 0
    i32.const 20
    i32.add
    call $fn_211
    drop
    local.get 0
    call $fn_410
    call $free)
  ;; Function 3612
  ;; Public source: SkRRectPriv::ConservativeIntersect(SkRRect const&, SkRRect const&) | src/core/SkRRect.cpp | match: exact
  (func $fn_3612 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 3
    i32.const 0
    i32.store offset=56
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=40 align=8
    local.get 3
    i32.const 24
    i32.add
    local.tee 13
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=8
    local.get 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=8
    block  ;; label = @1
      local.get 3
      i32.const 8
      i32.add
      local.get 1
      local.get 2
      call $fn_3104
      if  ;; label = @2
        local.get 1
        i32.const 16
        i32.add
        local.set 14
        local.get 2
        i32.const 16
        i32.add
        local.set 10
        local.get 2
        i32.const 8
        i32.add
        local.set 15
        local.get 1
        i32.const 8
        i32.add
        local.set 16
        local.get 3
        i32.const 16
        i32.add
        local.set 17
        loop  ;; label = @3
          local.get 3
          i32.const 8
          i32.add
          local.set 11
          local.get 1
          local.set 4
          local.get 2
          local.set 5
          i32.const 4
          local.set 6
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.const 126480
                    i32.add
                    i32.load
                    local.tee 12
                    br_table 4 (;@4;) 1 (;@7;) 3 (;@5;) 2 (;@6;) 0 (;@8;)
                  end
                  unreachable
                end
                local.get 16
                local.set 4
                local.get 17
                local.set 11
                local.get 15
                local.set 5
                br 2 (;@4;)
              end
              i32.const 12
              local.set 6
              br 1 (;@4;)
            end
            i32.const 12
            local.set 6
            local.get 16
            local.set 4
            local.get 17
            local.set 11
            local.get 15
            local.set 5
          end
          local.get 13
          local.get 12
          i32.const 3
          i32.shl
          local.tee 7
          i32.add
          local.set 8
          local.get 11
          f32.load
          local.tee 22
          local.get 5
          f32.load
          local.tee 19
          f32.eq
          local.get 3
          i32.const 8
          i32.add
          local.get 6
          i32.add
          f32.load
          local.tee 23
          local.get 2
          local.get 6
          i32.add
          f32.load
          local.tee 20
          f32.eq
          i32.and
          local.set 5
          local.get 1
          local.get 6
          i32.add
          f32.load
          local.set 18
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 22
                local.get 4
                f32.load
                local.tee 21
                f32.ne
                br_if 0 (;@6;)
                local.get 18
                local.get 23
                f32.ne
                br_if 0 (;@6;)
                local.get 7
                local.get 14
                i32.add
                local.set 4
                local.get 5
                if  ;; label = @7
                  local.get 7
                  local.get 10
                  i32.add
                  local.tee 5
                  f32.load offset=4
                  local.set 18
                  local.get 4
                  f32.load offset=4
                  local.set 19
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      f32.load
                      local.tee 21
                      local.get 5
                      f32.load
                      local.tee 20
                      f32.ge
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 18
                      local.get 19
                      f32.le
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 21
                      local.set 20
                      local.get 19
                      local.set 18
                      br 1 (;@8;)
                    end
                    local.get 20
                    local.get 21
                    f32.ge
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 18
                    local.get 19
                    f32.ge
                    i32.eqz
                    br_if 3 (;@5;)
                  end
                  local.get 8
                  local.get 18
                  f32.store offset=4
                  local.get 8
                  local.get 20
                  f32.store
                  br 3 (;@4;)
                end
                local.get 8
                local.get 4
                i64.load align=4
                local.tee 24
                i64.store align=4
                block  ;; label = @7
                  local.get 7
                  local.get 10
                  i32.add
                  local.tee 4
                  f32.load
                  local.get 24
                  i32.wrap_i64
                  f32.reinterpret_i32
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  f32.load offset=4
                  local.get 24
                  i64.const 32
                  i64.shr_u
                  i32.wrap_i64
                  f32.reinterpret_i32
                  f32.ne
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 12
                          i32.const 1
                          i32.sub
                          br_table 1 (;@10;) 2 (;@9;) 3 (;@8;) 0 (;@11;)
                        end
                        local.get 19
                        local.get 21
                        f32.le
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 18
                        local.get 20
                        f32.ge
                        br_if 6 (;@4;)
                        br 5 (;@5;)
                      end
                      local.get 19
                      local.get 21
                      f32.ge
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 18
                      local.get 20
                      f32.ge
                      br_if 5 (;@4;)
                      br 4 (;@5;)
                    end
                    local.get 19
                    local.get 21
                    f32.ge
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 18
                    local.get 20
                    f32.le
                    br_if 4 (;@4;)
                    br 3 (;@5;)
                  end
                  local.get 19
                  local.get 21
                  f32.le
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 18
                  local.get 20
                  f32.le
                  br_if 3 (;@4;)
                  br 2 (;@5;)
                end
                local.get 2
                local.get 21
                local.get 18
                call $fn_1247
                br_if 2 (;@4;)
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 5
                if  ;; label = @7
                  local.get 8
                  local.get 7
                  local.get 10
                  i32.add
                  i64.load align=4
                  local.tee 24
                  i64.store align=4
                  block  ;; label = @8
                    local.get 7
                    local.get 14
                    i32.add
                    local.tee 4
                    f32.load
                    local.get 24
                    i32.wrap_i64
                    f32.reinterpret_i32
                    f32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    f32.load offset=4
                    local.get 24
                    i64.const 32
                    i64.shr_u
                    i32.wrap_i64
                    f32.reinterpret_i32
                    f32.ne
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 12
                          i32.const 1
                          i32.sub
                          br_table 0 (;@11;) 1 (;@10;) 2 (;@9;) 5 (;@6;)
                        end
                        local.get 19
                        local.get 21
                        f32.le
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 18
                        local.get 20
                        f32.le
                        br_if 6 (;@4;)
                        br 5 (;@5;)
                      end
                      local.get 19
                      local.get 21
                      f32.le
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 18
                      local.get 20
                      f32.ge
                      br_if 5 (;@4;)
                      br 4 (;@5;)
                    end
                    local.get 19
                    local.get 21
                    f32.ge
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 18
                    local.get 20
                    f32.ge
                    br_if 4 (;@4;)
                    br 3 (;@5;)
                  end
                  local.get 1
                  local.get 19
                  local.get 20
                  call $fn_1247
                  br_if 3 (;@4;)
                  br 2 (;@5;)
                end
                local.get 8
                i64.const 0
                i64.store align=4
                local.get 1
                local.get 22
                local.get 23
                call $fn_1247
                i32.eqz
                br_if 1 (;@5;)
                local.get 2
                local.get 22
                local.get 23
                call $fn_1247
                i32.eqz
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 19
              local.get 21
              f32.ge
              i32.eqz
              br_if 0 (;@5;)
              local.get 18
              local.get 20
              f32.le
              br_if 1 (;@4;)
            end
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=4
            local.get 0
            i32.const 0
            i32.store offset=48
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=32 align=4
            local.get 0
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            br 3 (;@1;)
          end
          local.get 9
          i32.const 4
          i32.add
          local.tee 9
          i32.const 16
          i32.ne
          br_if 0 (;@3;)
        end
        block  ;; label = @3
          local.get 3
          i32.const 8
          i32.add
          local.tee 1
          local.get 13
          call $fn_5873
          if  ;; label = @4
            local.get 1
            call $fn_5882
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 0
          i32.const 0
          i32.store offset=48
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=32 align=4
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          br 2 (;@1;)
        end
        local.get 3
        i32.const 8
        i32.add
        call $fn_5879
        local.get 0
        local.get 3
        v128.load offset=8 align=8
        v128.store align=4
        local.get 0
        local.get 3
        i32.load offset=56
        i32.store offset=48
        local.get 0
        local.get 3
        v128.load offset=40 align=8
        v128.store offset=32 align=4
        local.get 0
        local.get 3
        v128.load offset=24 align=8
        v128.store offset=16 align=4
        br 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const 0
      i32.store offset=48
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3613
  (func $fn_3613 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i64)
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.const 913748
    i32.store
    local.get 0
    local.get 1
    i64.load align=4
    i64.store offset=12 align=4
    local.get 0
    i32.const 20
    i32.add
    local.set 3
    local.get 1
    i32.load offset=8
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 4
    i32.store
    local.get 3
    local.get 1
    i64.load offset=12 align=4
    i64.store offset=4 align=4
    local.get 1
    i64.load offset=20 align=4
    local.set 5
    local.get 0
    i32.const 913268
    i32.store
    local.get 0
    local.get 5
    i64.store offset=32 align=4
    local.get 0
    local.get 2
    i32.const 24
    i32.add
    call $fn_853
    local.tee 1
    i32.store offset=40
    local.get 0
    local.get 1
    i32.const 24
    i32.shr_u
    i32.store8 offset=48
    local.get 0
    local.get 1
    call $fn_1969
    i32.store offset=44
    local.get 0)
  ;; Function 3614
  ;; Public source: SkRasterPipelineBlitter::~SkRasterPipelineBlitter() | src/core/SkRasterPipelineBlitter.cpp | match: exact
  ;; Initial table slot: 970
  (func $fn_3614 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=368
      local.tee 1
      local.get 0
      i32.const 352
      i32.add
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
    block  ;; label = @1
      local.get 0
      i32.load offset=344
      local.tee 1
      local.get 0
      i32.const 328
      i32.add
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
    block  ;; label = @1
      local.get 0
      i32.load offset=320
      local.tee 1
      local.get 0
      i32.const 304
      i32.add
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
    block  ;; label = @1
      local.get 0
      i32.load offset=296
      local.tee 1
      local.get 0
      i32.const 280
      i32.add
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
    block  ;; label = @1
      local.get 0
      i32.load offset=272
      local.tee 1
      local.get 0
      i32.const 256
      i32.add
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
    i32.load8_u offset=152
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=144
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load8_u offset=96
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=88
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 20
    i32.add
    call $fn_211
    drop
    local.get 0
    call $fn_410)
  ;; Function 3615
  ;; Public source: SkRasterPipelineBlitter::blitRect(int, int, int, int) | src/core/SkRasterPipelineBlitter.cpp | match: exact
  ;; Initial table slot: 975
  (func $fn_3615 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 7
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=240
        local.tee 5
        if  ;; label = @3
          local.get 0
          i32.const 12
          i32.add
          local.get 1
          local.get 2
          local.get 3
          local.get 4
          local.get 0
          i64.load offset=248
          local.get 5
          call_indirect (type 86)
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=272
          local.tee 5
          if  ;; label = @4
            local.get 7
            local.get 1
            i32.store offset=32
            local.get 7
            local.get 2
            i32.store offset=8
            local.get 7
            local.get 3
            i32.store offset=92
            local.get 7
            local.get 4
            i32.store offset=88
            br 1 (;@3;)
          end
          local.get 0
          i32.const 256
          i32.add
          local.set 8
          local.get 7
          i32.const 32
          i32.add
          local.tee 5
          local.get 0
          i32.load offset=40
          i32.store
          local.get 5
          i64.const 17179869184
          i64.store offset=48 align=4
          local.get 5
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=4 align=4
          local.get 5
          local.get 5
          i32.const 20
          i32.add
          i32.store offset=44
          local.get 5
          local.get 0
          i32.const 44
          i32.add
          call $fn_763
          local.get 5
          local.get 0
          i32.const 20
          i32.add
          call $fn_1816
          local.get 0
          i32.load offset=156
          local.set 6
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=160
                        local.tee 9
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 6
                        i32.const 3
                        i32.ne
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=24
                          i32.const 4
                          i32.sub
                          br_table 0 (;@11;) 2 (;@9;) 0 (;@11;) 2 (;@9;)
                        end
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=20
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load offset=28
                          i32.const 3
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 0
                          f32.load offset=380
                          f32.const 0x0p+0 (;=0;)
                          f32.eq
                          br_if 3 (;@8;)
                        end
                        local.get 0
                        i32.load8_u offset=160
                        local.set 9
                        local.get 0
                        i32.load offset=156
                        local.set 6
                      end
                      local.get 9
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                    end
                    local.get 5
                    local.get 0
                    i32.load offset=24
                    local.get 0
                    i32.const 208
                    i32.add
                    call $fn_1055
                    local.get 0
                    i32.load offset=28
                    i32.const 3
                    i32.eq
                    if  ;; label = @9
                      local.get 5
                      i32.const 7
                      i32.const 0
                      call $via_image_encode_to_bytes_227
                    end
                    local.get 5
                    local.get 0
                    i32.const 100
                    i32.add
                    call $fn_763
                    br 2 (;@6;)
                  end
                  local.get 0
                  i32.load offset=24
                  i32.const 6
                  i32.eq
                  if  ;; label = @8
                    local.get 5
                    i32.const 11
                    i32.const 0
                    call $via_image_encode_to_bytes_227
                  end
                  local.get 0
                  i32.load offset=164
                  local.tee 6
                  if  ;; label = @8
                    local.get 5
                    i32.const 55
                    local.get 6
                    call $via_image_encode_to_bytes_227
                  end
                  local.get 5
                  i32.const 80
                  local.get 0
                  i32.const 208
                  i32.add
                  call $via_image_encode_to_bytes_227
                  br 3 (;@4;)
                end
                local.get 0
                i32.load offset=164
                i32.eqz
                br_if 1 (;@5;)
                local.get 5
                local.get 0
                i32.load offset=24
                local.get 0
                i32.const 208
                i32.add
                call $fn_1055
                local.get 0
                i32.load offset=28
                i32.const 3
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                i32.const 7
                i32.const 0
                call $via_image_encode_to_bytes_227
              end
              local.get 0
              i32.load offset=164
              local.tee 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.const 59
              local.get 6
              call $via_image_encode_to_bytes_227
            end
            local.get 0
            i32.load offset=28
            i32.const 3
            i32.eq
            if  ;; label = @5
              local.get 5
              i32.const 115
              i32.const 0
              call $via_image_encode_to_bytes_227
            end
            local.get 5
            local.get 0
            i32.load offset=24
            local.get 0
            i32.const 208
            i32.add
            call $via_image_encode_to_bytes_1252
          end
          local.get 7
          i32.const 8
          i32.add
          local.get 5
          call $fn_1815
          local.get 0
          i32.load offset=272
          local.set 6
          local.get 0
          i32.const 0
          i32.store offset=272
          block  ;; label = @4
            local.get 6
            local.get 6
            local.get 8
            i32.eq
            if (result i32)  ;; label = @5
              i32.const 16
            else
              local.get 6
              i32.eqz
              br_if 1 (;@4;)
              i32.const 20
            end
            local.get 6
            i32.load
            i32.add
            i32.load
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 7
            i32.load offset=24
            local.tee 6
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store offset=272
              br 1 (;@4;)
            end
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 7
                i32.const 8
                i32.add
                local.tee 9
                local.get 6
                i32.eq
                if  ;; label = @7
                  local.get 0
                  local.get 8
                  i32.store offset=272
                  local.get 6
                  local.get 8
                  local.get 6
                  i32.load
                  i32.load offset=12
                  call_indirect (type 2)
                  local.get 9
                  local.get 7
                  i32.load offset=24
                  local.tee 6
                  i32.ne
                  br_if 1 (;@6;)
                  i32.const 16
                  br 2 (;@5;)
                end
                local.get 0
                local.get 6
                i32.store offset=272
                br 2 (;@4;)
              end
              local.get 6
              i32.eqz
              br_if 1 (;@4;)
              i32.const 20
            end
            local.set 8
            local.get 6
            local.get 6
            i32.load
            local.get 8
            i32.add
            i32.load
            call_indirect (type 0)
          end
          local.get 5
          i32.load8_u offset=52
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 5
            i32.load offset=44
            call $free_if_nonzero_208
          end
          local.get 0
          i32.load offset=272
          local.set 5
          local.get 7
          local.get 1
          i32.store offset=32
          local.get 7
          local.get 2
          i32.store offset=8
          local.get 7
          local.get 3
          i32.store offset=92
          local.get 7
          local.get 4
          i32.store offset=88
          local.get 5
          i32.eqz
          br_if 2 (;@1;)
        end
        local.get 5
        local.get 7
        i32.const 32
        i32.add
        local.get 7
        i32.const 8
        i32.add
        local.get 7
        i32.const 92
        i32.add
        local.get 7
        i32.const 88
        i32.add
        local.get 5
        i32.load
        i32.load offset=24
        call_indirect (type 9)
      end
      local.get 7
      i32.const 96
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 3616
  (func $fn_3616 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 v128)
    global.get 0
    i32.const 352
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    i32.const 24
    i32.add
    local.tee 9
    local.get 8
    i32.const 336
    i32.add
    local.tee 7
    i32.store
    local.get 9
    i64.const 17179869184
    i64.store offset=48 align=4
    local.get 9
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 9
    local.get 9
    i32.const 20
    i32.add
    i32.store offset=44
    local.get 7
    local.get 8
    i32.const 80
    i32.add
    i32.const 256
    i32.const 256
    call $fn_375
    global.get 0
    i32.const 160
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 1
    v128.load offset=24 align=4
    v128.store offset=8 align=8
    local.get 7
    i32.const 28
    i32.add
    local.tee 11
    call $fn_508
    i32.const 3
    local.get 0
    i32.load offset=8
    i32.const 3
    call $fn_428
    local.get 7
    i32.const 8
    i32.add
    call $fn_629
    local.get 8
    i32.const 8
    i32.add
    local.tee 10
    local.get 7
    v128.load offset=8 align=8
    v128.store align=4
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 12
      i32.eqz
      if  ;; label = @2
        local.get 7
        local.get 10
        f32.load
        local.get 10
        f32.load offset=12
        local.tee 17
        f32.mul
        f32.store offset=28
        local.get 7
        local.get 17
        local.get 10
        f32.load offset=4
        f32.mul
        f32.store offset=32
        local.get 10
        f32.load offset=8
        local.set 18
        local.get 7
        local.get 17
        f32.store offset=40
        local.get 7
        local.get 17
        local.get 18
        f32.mul
        f32.store offset=36
        local.get 9
        local.get 3
        local.get 11
        call $fn_1397
        local.get 8
        local.get 10
        f32.load offset=12
        f32.const 0x1p+0 (;=1;)
        f32.eq
        i32.store8 offset=7
        i32.const 1
        local.set 11
        local.get 8
        i32.const 1
        i32.store8 offset=6
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=8
      local.set 15
      local.get 0
      i32.load offset=12
      local.set 16
      i32.const 0
      local.set 11
      local.get 8
      local.get 12
      local.get 12
      i32.load
      i32.load offset=28
      call_indirect (type 1)
      if (result i32)  ;; label = @2
        local.get 10
        f32.load offset=12
        f32.const 0x1p+0 (;=1;)
        f32.eq
      else
        i32.const 0
      end
      i32.store8 offset=7
      local.get 8
      local.get 12
      i32.const 0
      local.get 12
      i32.load
      i32.load offset=32
      call_indirect (type 3)
      i32.store8 offset=6
      local.get 7
      local.get 15
      i32.store offset=40
      local.get 7
      local.get 16
      i32.store offset=36
      local.get 7
      local.get 3
      i32.store offset=32
      local.get 7
      local.get 9
      i32.store offset=28
      local.get 10
      v128.load align=4
      local.set 19
      local.get 7
      local.get 5
      i32.store offset=60
      local.get 7
      local.get 19
      v128.store offset=44 align=4
      local.get 7
      local.get 6
      v128.load align=4
      v128.store offset=64 align=4
      local.get 12
      local.get 7
      i32.const 28
      i32.add
      local.get 2
      call $fn_2487
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.set 11
      local.get 10
      f32.load offset=12
      local.tee 17
      f32.const 0x1p+0 (;=1;)
      f32.eq
      br_if 0 (;@1;)
      i32.const 0
      local.get 3
      i32.load offset=4
      local.tee 2
      i32.sub
      i32.const 3
      i32.and
      local.tee 5
      i32.const 4
      i32.or
      local.get 3
      i32.load offset=8
      local.get 2
      i32.sub
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.const 4
        i32.const 4
        call $fn_232
        local.get 10
        f32.load offset=12
        local.set 17
        i32.const 0
        local.get 3
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.set 5
      end
      local.get 3
      local.get 2
      local.get 5
      i32.add
      local.tee 2
      i32.const 4
      i32.add
      i32.store offset=4
      local.get 2
      local.get 17
      f32.store
      local.get 9
      i32.const 54
      local.get 2
      call $via_image_encode_to_bytes_227
    end
    local.get 7
    i32.const 160
    i32.add
    global.set 0
    local.get 11
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 10
      local.get 3
      local.get 9
      local.get 8
      i32.load8_u offset=7
      local.get 8
      i32.load8_u offset=6
      local.get 4
      i32.load
      call $fn_5878
      local.set 13
    end
    call $fn_280
    drop
    local.get 9
    i32.load8_u offset=52
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 9
      i32.load offset=44
      call $free_if_nonzero_208
    end
    local.get 8
    i32.const 352
    i32.add
    global.set 0
    local.get 13)
  ;; Function 3617
  ;; Public source: SkMaskBuilder::PrepareDestination(int, int, SkMask const&) | src/core/SkMask.cpp | match: exact
  (func $fn_3617 (type 6) (param i32 i32 i32 i32)
    (local v128 v128 v128 v128 i32 i32 i32 i64)
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const 1
    i32.store8 offset=24
    local.get 0
    i64.const 0
    i64.store offset=16 align=4
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        v128.load64_zero offset=12 align=4
        local.get 3
        v128.load64_zero offset=4 align=4
        local.tee 7
        i32x4.sub
        local.tee 5
        local.get 1
        i32x4.splat
        local.get 2
        i32x4.replace_lane 1
        local.tee 6
        i32.const 1
        i32x4.shl
        i32x4.add
        local.tee 4
        i32x4.extract_lane 0
        local.tee 8
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 8
        i64.extend_i32_u
        local.get 4
        i32x4.extract_lane 1
        local.tee 9
        i64.extend_i32_u
        i64.mul
        local.tee 11
        i32.wrap_i64
        local.tee 10
        local.get 9
        i32.or
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 4
        local.get 5
        i32x4.lt_u
        i64x2.extend_low_i32x4_s
        local.tee 5
        i32x4.extract_lane 2
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.or
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 5
        i32x4.extract_lane 0
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 11
        i64.const 32
        i64.shr_u
        i64.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=4 align=4
      local.get 0
      i32.const 0
      i32.store offset=20
      return
    end
    local.get 0
    local.get 8
    i32.store offset=20
    local.get 0
    local.get 7
    i64x2.extend_low_i32x4_s
    local.tee 7
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 7
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    local.get 6
    i32x4.neg
    i64x2.extend_low_i32x4_s
    local.tee 5
    i64x2.add
    local.tee 6
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    local.get 6
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i64x2.lt_s
    v128.bitselect
    local.tee 6
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 6
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    local.get 4
    i64x2.extend_low_i32x4_u
    local.get 7
    i64x2.add
    local.tee 4
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    local.get 4
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i64x2.lt_s
    v128.bitselect
    local.tee 4
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 4
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    local.get 5
    i64x2.add
    local.tee 4
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    local.get 4
    v128.const i32x4 0x7fffffff 0x00000000 0x7fffffff 0x00000000
    i64x2.lt_s
    v128.bitselect
    local.tee 4
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    local.get 4
    v128.const i32x4 0x80000001 0xffffffff 0x80000001 0xffffffff
    i64x2.gt_s
    v128.bitselect
    i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
    v128.store offset=4 align=4
    local.get 3
    i32.load
    if  ;; label = @1
      local.get 0
      local.get 10
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      i32.const 2
      call $fn_313
      i32.store
    end)
  ;; Function 3618
  (func $fn_3618 (type 31) (param i32 f32 f32)
    local.get 0
    local.get 1
    f32x4.splat
    local.get 0
    v128.load align=4
    f32x4.mul
    local.get 2
    f32x4.splat
    local.get 0
    v128.load offset=16 align=4
    f32x4.mul
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    v128.load offset=32 align=4
    f32x4.mul
    local.get 0
    v128.load offset=48 align=4
    f32x4.add
    f32x4.add
    f32x4.add
    v128.store offset=48 align=4)
  ;; Function 3619
  (func $fn_3619 (type 2) (param i32 i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128)
    local.get 1
    v128.load align=4
    local.set 5
    local.get 1
    v128.load offset=12 align=4
    local.set 6
    local.get 1
    v128.load offset=24 align=4
    local.set 7
    local.get 1
    v128.load offset=4 align=4
    local.set 8
    local.get 1
    v128.load offset=16 align=4
    local.set 9
    local.get 1
    v128.load32_splat offset=28
    local.set 10
    local.get 0
    local.get 0
    v128.load align=4
    local.tee 2
    local.get 1
    v128.load offset=8 align=4
    local.get 2
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 0
    v128.load offset=16 align=4
    local.tee 3
    local.get 1
    v128.load offset=20 align=4
    local.get 2
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 0
    v128.load offset=48 align=4
    local.tee 4
    local.get 1
    v128.load32_splat offset=32
    f32x4.mul
    f32x4.add
    f32x4.add
    v128.store offset=48 align=4
    local.get 0
    local.get 2
    local.get 8
    local.get 2
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 3
    local.get 9
    local.get 2
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 4
    local.get 10
    f32x4.mul
    f32x4.add
    f32x4.add
    v128.store offset=16 align=4
    local.get 0
    local.get 2
    local.get 5
    local.get 2
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 3
    local.get 6
    local.get 2
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    local.get 4
    local.get 7
    local.get 2
    i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 0 1 2 3
    f32x4.mul
    f32x4.add
    f32x4.add
    v128.store align=4)
  ;; Function 3620
  ;; Public source: SkInvert4x4Matrix(float const*, float*) | src/core/SkMatrixInvert.cpp | match: exact
  (func $fn_3620 (type 32) (param i32 i32) (result f32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 0
    f32.load offset=8
    f64.promote_f32
    local.tee 5
    local.get 0
    f32.load offset=28
    f64.promote_f32
    local.tee 6
    f64.mul
    local.get 0
    f32.load offset=12
    f64.promote_f32
    local.tee 7
    local.get 0
    f32.load offset=24
    f64.promote_f32
    local.tee 8
    f64.mul
    f64.sub
    local.tee 29
    local.get 0
    f32.load offset=32
    f64.promote_f32
    local.tee 9
    local.get 0
    f32.load offset=52
    f64.promote_f32
    local.tee 10
    f64.mul
    local.get 0
    f32.load offset=36
    f64.promote_f32
    local.tee 11
    local.get 0
    f32.load offset=48
    f64.promote_f32
    local.tee 12
    f64.mul
    f64.sub
    local.tee 3
    f64.mul
    local.get 0
    f32.load offset=4
    f64.promote_f32
    local.tee 13
    local.get 8
    f64.mul
    local.get 5
    local.get 0
    f32.load offset=20
    f64.promote_f32
    local.tee 14
    f64.mul
    f64.sub
    local.tee 15
    local.get 9
    local.get 0
    f32.load offset=60
    f64.promote_f32
    local.tee 16
    f64.mul
    local.get 0
    f32.load offset=44
    f64.promote_f32
    local.tee 17
    local.get 12
    f64.mul
    f64.sub
    local.tee 18
    f64.mul
    local.get 0
    f32.load
    f64.promote_f32
    local.tee 19
    local.get 6
    f64.mul
    local.get 7
    local.get 0
    f32.load offset=16
    f64.promote_f32
    local.tee 20
    f64.mul
    f64.sub
    local.tee 21
    local.get 11
    local.get 0
    f32.load offset=56
    f64.promote_f32
    local.tee 22
    f64.mul
    local.get 0
    f32.load offset=40
    f64.promote_f32
    local.tee 23
    local.get 10
    f64.mul
    f64.sub
    local.tee 24
    f64.mul
    local.get 19
    local.get 14
    f64.mul
    local.get 13
    local.get 20
    f64.mul
    f64.sub
    local.tee 2
    local.get 23
    local.get 16
    f64.mul
    local.get 17
    local.get 22
    f64.mul
    f64.sub
    local.tee 30
    f64.mul
    local.get 19
    local.get 8
    f64.mul
    local.get 5
    local.get 20
    f64.mul
    f64.sub
    local.tee 25
    local.get 11
    local.get 16
    f64.mul
    local.get 17
    local.get 10
    f64.mul
    f64.sub
    local.tee 31
    f64.mul
    f64.sub
    f64.add
    f64.add
    local.get 13
    local.get 6
    f64.mul
    local.get 7
    local.get 14
    f64.mul
    f64.sub
    local.tee 26
    local.get 9
    local.get 22
    f64.mul
    local.get 23
    local.get 12
    f64.mul
    f64.sub
    local.tee 27
    f64.mul
    f64.sub
    f64.add
    local.set 28
    local.get 1
    if (result f64)  ;; label = @1
      local.get 1
      local.get 2
      f64.const 0x1p+0 (;=1;)
      local.get 28
      f64.div
      local.tee 2
      f64.mul
      local.tee 4
      local.get 23
      f64.mul
      local.get 15
      local.get 2
      f64.mul
      local.tee 15
      local.get 9
      f64.mul
      local.get 25
      local.get 2
      f64.mul
      local.tee 25
      local.get 11
      f64.mul
      f64.sub
      f64.add
      f32.demote_f64
      local.tee 33
      f32.store offset=60
      local.get 1
      local.get 25
      local.get 10
      f64.mul
      local.get 15
      local.get 12
      f64.mul
      f64.sub
      local.get 4
      local.get 22
      f64.mul
      f64.sub
      f32.demote_f64
      local.tee 34
      f32.store offset=56
      local.get 1
      local.get 3
      local.get 2
      f64.mul
      local.tee 3
      local.get 5
      f64.mul
      local.get 24
      local.get 2
      f64.mul
      local.tee 24
      local.get 19
      f64.mul
      local.get 27
      local.get 2
      f64.mul
      local.tee 27
      local.get 13
      f64.mul
      f64.sub
      f64.add
      f32.demote_f64
      local.tee 35
      f32.store offset=52
      local.get 1
      local.get 27
      local.get 14
      f64.mul
      local.get 24
      local.get 20
      f64.mul
      f64.sub
      local.get 3
      local.get 8
      f64.mul
      f64.sub
      f32.demote_f64
      local.tee 36
      f32.store offset=48
      local.get 1
      local.get 21
      local.get 2
      f64.mul
      local.tee 21
      local.get 11
      f64.mul
      local.get 26
      local.get 2
      f64.mul
      local.tee 26
      local.get 9
      f64.mul
      f64.sub
      local.get 4
      local.get 17
      f64.mul
      f64.sub
      f32.demote_f64
      local.tee 37
      f32.store offset=44
      local.get 1
      local.get 4
      local.get 16
      f64.mul
      local.get 26
      local.get 12
      f64.mul
      local.get 21
      local.get 10
      f64.mul
      f64.sub
      f64.add
      f32.demote_f64
      local.tee 38
      f32.store offset=40
      local.get 1
      local.get 18
      local.get 2
      f64.mul
      local.tee 4
      local.get 13
      f64.mul
      local.get 31
      local.get 2
      f64.mul
      local.tee 18
      local.get 19
      f64.mul
      f64.sub
      local.get 3
      local.get 7
      f64.mul
      f64.sub
      f32.demote_f64
      local.tee 39
      f32.store offset=36
      local.get 1
      local.get 3
      local.get 6
      f64.mul
      local.get 18
      local.get 20
      f64.mul
      local.get 4
      local.get 14
      f64.mul
      f64.sub
      f64.add
      f32.demote_f64
      local.tee 40
      f32.store offset=32
      local.get 1
      local.get 25
      local.get 17
      f64.mul
      local.get 29
      local.get 2
      f64.mul
      local.tee 3
      local.get 9
      f64.mul
      local.get 21
      local.get 23
      f64.mul
      f64.sub
      f64.add
      f32.demote_f64
      local.tee 41
      f32.store offset=28
      local.get 1
      local.get 21
      local.get 22
      f64.mul
      local.get 3
      local.get 12
      f64.mul
      f64.sub
      local.get 25
      local.get 16
      f64.mul
      f64.sub
      f32.demote_f64
      local.tee 42
      f32.store offset=24
      local.get 1
      local.get 27
      local.get 7
      f64.mul
      local.get 30
      local.get 2
      f64.mul
      local.tee 2
      local.get 19
      f64.mul
      local.get 4
      local.get 5
      f64.mul
      f64.sub
      f64.add
      f32.demote_f64
      local.tee 43
      f32.store offset=20
      local.get 1
      local.get 4
      local.get 8
      f64.mul
      local.get 2
      local.get 20
      f64.mul
      f64.sub
      local.get 27
      local.get 6
      f64.mul
      f64.sub
      f32.demote_f64
      local.tee 44
      f32.store offset=16
      local.get 1
      local.get 26
      local.get 23
      f64.mul
      local.get 3
      local.get 11
      f64.mul
      f64.sub
      local.get 15
      local.get 17
      f64.mul
      f64.sub
      f32.demote_f64
      local.tee 45
      f32.store offset=12
      local.get 1
      local.get 15
      local.get 16
      f64.mul
      local.get 3
      local.get 10
      f64.mul
      local.get 26
      local.get 22
      f64.mul
      f64.sub
      f64.add
      f32.demote_f64
      local.tee 46
      f32.store offset=8
      local.get 1
      local.get 18
      local.get 5
      f64.mul
      local.get 2
      local.get 13
      f64.mul
      f64.sub
      local.get 24
      local.get 7
      f64.mul
      f64.sub
      f32.demote_f64
      local.tee 47
      f32.store offset=4
      local.get 1
      local.get 24
      local.get 6
      f64.mul
      local.get 2
      local.get 14
      f64.mul
      local.get 18
      local.get 8
      f64.mul
      f64.sub
      f64.add
      f32.demote_f64
      local.tee 32
      f32.store
      local.get 28
      f64.const 0x0p+0 (;=0;)
      local.get 32
      local.get 32
      f32.sub
      local.get 47
      f32.mul
      local.get 46
      f32.mul
      local.get 45
      f32.mul
      local.get 44
      f32.mul
      local.get 43
      f32.mul
      local.get 42
      f32.mul
      local.get 41
      f32.mul
      local.get 40
      f32.mul
      local.get 39
      f32.mul
      local.get 38
      f32.mul
      local.get 37
      f32.mul
      local.get 36
      f32.mul
      local.get 35
      f32.mul
      local.get 34
      f32.mul
      local.get 33
      f32.mul
      local.tee 32
      local.get 32
      f32.eq
      select
    else
      local.get 28
    end
    f32.demote_f64)
  ;; Function 3621
  (func $fn_3621 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.const 1
    i32.atomic.rmw.add offset=4
    drop
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 2
    i32.load
    local.set 1
    local.get 2
    i32.const 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=8
    local.get 0
    local.get 3
    i32.const 12
    i32.add
    f32.const 0x1p+0 (;=1;)
    local.get 3
    i32.const 8
    i32.add
    call $fn_5896
    block  ;; label = @1
      local.get 3
      i32.load offset=8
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
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3622
  ;; Public source: SkComposeColorFilter::flatten(SkWriteBuffer&) const | src/effects/colorfilters/SkComposeColorFilter.cpp | match: exact
  ;; Initial table slot: 867, 1263, 1345
  (func $fn_3622 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=12
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2))
  ;; Function 3623
  ;; Public source: SkPixelStorage::SkPixelStorage(SkPixelStorage::Type) | src/core/SkPixelStorage.cpp | match: likely
  (func $fn_3623 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1
    i32.store offset=8
    local.get 0
    i32.const 1
    i32.store offset=4
    local.get 0
    i32.const 912532
    i32.store
    loop  ;; label = @1
      i32.const 912520
      i32.const 1
      i32.atomic.rmw.add
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
    end
    local.get 0
    i64.const 0
    i64.store offset=24 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=20
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0)
  ;; Function 3624
  ;; Public source: SkPixmap::erase(SkRGBA4f<(SkAlphaType)3> const&, SkIRect const*) const | src/core/SkPixmap.cpp | match: likely
  (func $fn_3624 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 i64 i64 v128)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=24
          local.set 4
          local.get 3
          local.get 0
          i32.load offset=20
          local.tee 6
          i32.store offset=120
          local.get 3
          local.get 4
          i32.store offset=124
          local.get 3
          i64.const 0
          i64.store offset=112 align=4
          local.get 3
          local.get 3
          v128.load offset=112 align=4
          v128.store offset=96 align=8
          local.get 2
          if  ;; label = @4
            local.get 3
            i32.const 96
            i32.add
            local.tee 5
            local.get 5
            local.get 2
            call $fn_248
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          i32.load offset=104
          local.tee 2
          i64.extend_i32_s
          local.get 3
          i32.load offset=96
          local.tee 5
          i64.extend_i32_s
          i64.sub
          local.tee 13
          i64.const 0
          i64.le_s
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=108
          local.tee 7
          i64.extend_i32_s
          local.get 3
          i32.load offset=100
          local.tee 8
          i64.extend_i32_s
          i64.sub
          local.tee 14
          i64.const 0
          i64.le_s
          br_if 1 (;@2;)
          local.get 13
          local.get 14
          i64.or
          i64.const 2147483648
          i64.ge_u
          br_if 1 (;@2;)
          local.get 2
          local.get 6
          i32.gt_s
          br_if 2 (;@1;)
          local.get 6
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 4
          local.get 6
          i32.or
          local.get 5
          i32.or
          local.get 8
          i32.or
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          local.get 7
          i32.lt_s
          br_if 2 (;@1;)
          local.get 3
          local.get 1
          f32.load
          local.get 1
          f32.load offset=12
          local.tee 11
          f32.mul
          f32.store offset=80
          local.get 3
          local.get 11
          local.get 1
          f32.load offset=4
          f32.mul
          f32.store offset=84
          local.get 1
          f32.load offset=8
          local.set 12
          local.get 3
          local.get 11
          f32.store offset=92
          local.get 3
          local.get 11
          local.get 12
          f32.mul
          f32.store offset=88
          local.get 0
          i32.load offset=16
          local.set 2
          local.get 0
          i32.load offset=12
          local.set 4
          local.get 0
          i32.const 8
          i32.add
          local.tee 6
          i32.load
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 3
          local.get 1
          i32.store offset=56
          local.get 3
          i32.const 60
          i32.add
          i32.const 1
          i32.const 1
          local.get 4
          local.get 2
          local.get 3
          i32.const 56
          i32.add
          call $fn_752
          block  ;; label = @4
            local.get 3
            i32.load offset=56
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
            call $free
          end
          local.get 3
          i32.const 0
          i32.store offset=32
          local.get 3
          i32.const 36
          i32.add
          i32.const 1
          i32.const 1
          i32.const 18
          i32.const 2
          local.get 3
          i32.const 32
          i32.add
          call $fn_752
          block  ;; label = @4
            local.get 3
            i32.load offset=32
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
            call $free
          end
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16
          block  ;; label = @4
            local.get 3
            i32.const 60
            i32.add
            local.get 3
            i32.const 16
            i32.add
            i32.const 16
            local.get 3
            i32.const 36
            i32.add
            local.get 3
            i32.const 80
            i32.add
            i32.const 16
            call $via_image_encode_to_bytes_1143
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        i32.load offset=12
                        br_table 5 (;@5;) 5 (;@5;) 4 (;@6;) 4 (;@6;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 1 (;@9;) 2 (;@8;) 2 (;@8;) 5 (;@5;) 2 (;@8;) 2 (;@8;) 2 (;@8;) 0 (;@10;) 4 (;@6;) 4 (;@6;) 4 (;@6;) 1 (;@9;) 4 (;@6;) 4 (;@6;) 1 (;@9;) 2 (;@8;) 1 (;@9;) 5 (;@5;) 1 (;@9;) 3 (;@7;)
                      end
                      local.get 3
                      local.get 3
                      v128.load offset=16
                      v128.store align=8
                      local.get 3
                      i32.load offset=100
                      local.tee 4
                      local.get 3
                      i32.load offset=108
                      i32.ge_s
                      br_if 5 (;@4;)
                      loop  ;; label = @10
                        local.get 0
                        i32.load
                        local.set 1
                        local.get 6
                        local.get 3
                        i32.load offset=96
                        local.get 4
                        local.get 0
                        i32.load offset=4
                        call $via_image_encode_to_bytes_1209
                        local.set 5
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=104
                          local.tee 8
                          local.get 3
                          i32.load offset=96
                          local.tee 9
                          i32.sub
                          local.tee 2
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          local.get 1
                          local.get 5
                          i32.add
                          local.set 1
                          i32.const 0
                          local.set 5
                          local.get 2
                          i32.const 3
                          i32.and
                          local.tee 10
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 1
                              local.get 3
                              v128.load align=8
                              v128.store align=1
                              local.get 2
                              i32.const 1
                              i32.sub
                              local.set 2
                              local.get 1
                              i32.const 16
                              i32.add
                              local.set 1
                              local.get 5
                              i32.const 1
                              i32.add
                              local.tee 5
                              local.get 10
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 9
                          local.get 8
                          i32.sub
                          i32.const -4
                          i32.gt_u
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            local.get 1
                            local.get 3
                            v128.load align=8
                            v128.store align=1
                            local.get 1
                            local.get 3
                            v128.load align=8
                            v128.store offset=16 align=1
                            local.get 1
                            local.get 3
                            v128.load align=8
                            v128.store offset=32 align=1
                            local.get 1
                            local.get 3
                            v128.load align=8
                            v128.store offset=48 align=1
                            local.get 1
                            i32.const -64
                            i32.sub
                            local.set 1
                            local.get 2
                            i32.const 5
                            i32.sub
                            local.get 2
                            i32.const 4
                            i32.sub
                            local.set 2
                            i32.const -2
                            i32.lt_u
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 4
                        local.get 3
                        i32.load offset=108
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                      br 5 (;@4;)
                    end
                    i32.const 2
                    local.set 2
                    br 3 (;@5;)
                  end
                  i32.const 3
                  local.set 2
                  br 2 (;@5;)
                end
                unreachable
              end
              i32.const 1
              local.set 2
            end
            local.get 3
            i32.load offset=100
            local.tee 1
            local.get 3
            i32.load offset=108
            i32.ge_s
            br_if 0 (;@4;)
            local.get 2
            i32.const 2
            i32.shl
            i32.const 912504
            i32.add
            i32.load
            local.set 2
            loop  ;; label = @5
              local.get 0
              i32.load
              local.get 6
              local.get 3
              i32.load offset=96
              local.get 1
              local.get 0
              i32.load offset=4
              call $via_image_encode_to_bytes_1209
              i32.add
              local.get 3
              i64.load offset=16
              local.get 3
              i32.load offset=104
              local.get 3
              i32.load offset=96
              i32.sub
              local.get 2
              call_indirect (type 45)
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 3
              i32.load offset=108
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const 36
          i32.add
          call $fn_211
          drop
          local.get 3
          i32.const 60
          i32.add
          call $fn_211
          drop
        end
        local.get 3
        i32.const 128
        i32.add
        global.set 0
        local.get 7
        return
      end
      global.get 0
      i32.const 16
      i32.sub
      local.tee 0
      global.set 0
      local.get 0
      i32.const 773
      i32.store offset=4
      local.get 0
      i32.const 110936
      i32.store offset=8
      local.get 0
      i32.const 43942
      i32.store
      i32.const 125774
      local.get 0
      call $fn_231
      unreachable
    end
    global.get 0
    i32.const 48
    i32.sub
    local.tee 0
    global.set 0
    local.get 3
    v128.load offset=96 align=4
    local.set 15
    local.get 0
    local.get 3
    v128.load offset=112 align=4
    v128.store offset=28 align=4
    local.get 0
    i32.const 777
    i32.store offset=4
    local.get 0
    i32.const 109219
    i32.store offset=8
    local.get 0
    local.get 15
    v128.store offset=12 align=4
    local.get 0
    i32.const 43942
    i32.store
    i32.const 123532
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 3625
  (func $fn_3625 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32)
    local.get 1
    i32.const 8
    i32.shr_s
    local.set 7
    local.get 0
    local.get 2
    local.get 3
    local.get 1
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      local.get 4
      i32.load
      local.get 7
      i32.add
      i32.load
    else
      local.get 7
    end
    local.get 4
    i32.add
    local.get 5
    i32.const 2
    local.get 1
    i32.const 2
    i32.and
    select
    local.get 6
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 11))
  ;; Function 3626
  ;; Public source: SkRBuffer::skip(unsigned long) | src/core/SkBuffer.cpp | match: exact
  (func $fn_3626 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=8
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      i32.add
      i32.store offset=4
      local.get 2
      return
    end
    local.get 0
    i32.const 0
    i32.store8 offset=12
    i32.const 0)
  ;; Function 3627
  ;; Public source: __cxxabiv1::__class_type_info::process_found_base_class(__cxxabiv1::__dynamic_cast_info*, void*, int) const | match: exact
  (func $fn_3627 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    i32.load offset=36
    local.tee 3
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=24
      local.get 0
      local.get 1
      i32.store offset=16
      local.get 0
      i32.const 1
      i32.store offset=36
      local.get 0
      local.get 0
      i32.load offset=56
      i32.store offset=20
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.get 0
        i32.load offset=56
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.get 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        i32.const 2
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.store offset=24
        return
      end
      local.get 0
      i32.const 1
      i32.store8 offset=54
      local.get 0
      i32.const 2
      i32.store offset=24
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      i32.store offset=36
    end)
  ;; Function 3628
  ;; Public source: __cxxabiv1::__class_type_info::process_static_type_above_dst(__cxxabiv1::__dynamic_cast_info*, void const*, void const*, int) const | match: exact
  (func $fn_3628 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.const 1
    i32.store8 offset=53
    block  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=4
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=52
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store offset=36
          local.get 0
          local.get 3
          i32.store offset=24
          local.get 0
          local.get 1
          i32.store offset=16
          local.get 3
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=48
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 1
        local.get 2
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load offset=24
          local.tee 2
          i32.const 2
          i32.eq
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.store offset=24
            local.get 3
            local.set 2
          end
          local.get 0
          i32.load offset=48
          i32.const 1
          i32.ne
          br_if 2 (;@1;)
          local.get 2
          i32.const 1
          i32.eq
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        local.get 0
        i32.load offset=36
        i32.const 1
        i32.add
        i32.store offset=36
      end
      local.get 0
      i32.const 1
      i32.store8 offset=54
    end)
  ;; Function 3629
  ;; Public source: week_num | match: exact
  (func $fn_3629 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    i32.const 53
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.load offset=28
      local.tee 2
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.const 6
      i32.add
      i32.const 7
      i32.rem_u
      i32.sub
      i32.const 7
      i32.add
      i32.const 7
      i32.div_u
      local.get 3
      local.get 2
      i32.sub
      local.tee 2
      i32.const 369
      i32.add
      i32.const 7
      i32.rem_u
      i32.const 3
      i32.lt_u
      i32.add
      local.tee 3
      i32.const 53
      i32.ne
      if  ;; label = @2
        local.get 3
        local.tee 1
        br_if 1 (;@1;)
        i32.const 52
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 6
            i32.add
            i32.const 7
            i32.rem_u
            i32.const 4
            i32.sub
            br_table 1 (;@3;) 0 (;@4;) 3 (;@1;)
          end
          local.get 0
          i32.load offset=20
          i32.const 400
          i32.rem_s
          i32.const 1
          i32.sub
          call $is_leap_year_since_1900_5905
          i32.eqz
          br_if 2 (;@1;)
        end
        i32.const 53
        return
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 371
          i32.add
          i32.const 7
          i32.rem_u
          i32.const 3
          i32.sub
          br_table 0 (;@3;) 2 (;@1;) 1 (;@2;)
        end
        local.get 0
        i32.load offset=20
        call $is_leap_year_since_1900_5905
        br_if 1 (;@1;)
      end
      i32.const 1
      local.set 1
    end
    local.get 1)
  ;; Function 3630
  ;; Public source: std::__2::__libcpp_wcrtomb_l[abi:nqn230103](char*, wchar_t, __mbstate_t*, __locale_struct*) | match: likely
  (func $fn_3630 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    i32.const 1853172
    i32.load
    local.set 3
    local.get 2
    if  ;; label = @1
      i32.const 1853172
      i32.const 1871736
      local.get 2
      local.get 2
      i32.const -1
      i32.eq
      select
      i32.store
    end
    i32.const -1
    local.get 3
    local.get 3
    i32.const 1871736
    i32.eq
    select
    local.set 2
    local.get 0
    local.get 1
    call $fn_2704
    local.get 2
    if  ;; label = @1
      i32.const 1853172
      i32.load
      drop
      local.get 2
      if  ;; label = @2
        i32.const 1853172
        i32.const 1871736
        local.get 2
        local.get 2
        i32.const -1
        i32.eq
        select
        i32.store
      end
    end)
  ;; Function 3631
  ;; Public source: void std::__2::__reverse_impl[abi:nqn230103]<std::__2::_ClassicAlgPolicy, wchar_t*>(wchar_t*, wchar_t*, std::__2::random_access_iterator_tag) | match: exact
  (func $fn_3631 (type 2) (param i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 4
        i32.sub
        local.tee 1
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.set 2
        local.get 0
        local.get 1
        i32.load
        i32.store
        local.get 1
        local.get 2
        i32.store
        local.get 0
        i32.const 4
        i32.add
        local.set 0
        br 0 (;@2;)
      end
      unreachable
    end)
  ;; Function 3632
  (func $fn_3632 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.const 10000
    i32.div_u
    local.tee 2
    i32.const 1
    i32.shl
    i32.load16_u offset=907744
    i32.store16 align=1
    local.get 0
    i32.const 2
    i32.add
    local.get 2
    i32.const -10000
    i32.mul
    local.get 1
    i32.add
    call $fn_3633)
  ;; Function 3633
  (func $fn_3633 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.const 100
    i32.div_u
    local.tee 2
    i32.const 1
    i32.shl
    i32.load16_u offset=907744
    i32.store16 align=1
    local.get 0
    local.get 2
    i32.const -100
    i32.mul
    local.get 1
    i32.add
    i32.const 1
    i32.shl
    i32.load16_u offset=907744
    i32.store16 offset=2 align=1
    local.get 0
    i32.const 4
    i32.add)
  ;; Function 3634
  ;; Public source: SkRasterPipeline::appendLoad(SkColorType, SkRasterPipelineContexts::MemoryCtx const*) | src/core/SkRasterPipeline.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_3634 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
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
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      local.get 1
                                                                      i32.const 1
                                                                      i32.sub
                                                                      br_table 0 (;@33;) 3 (;@30;) 4 (;@29;) 10 (;@23;) 18 (;@15;) 25 (;@8;) 11 (;@22;) 19 (;@14;) 20 (;@13;) 21 (;@12;) 23 (;@10;) 22 (;@11;) 15 (;@18;) 16 (;@17;) 13 (;@20;) 13 (;@20;) 24 (;@9;) 14 (;@19;) 5 (;@28;) 2 (;@31;) 7 (;@26;) 9 (;@24;) 1 (;@32;) 6 (;@27;) 8 (;@25;) 12 (;@21;) 27 (;@6;) 17 (;@16;) 26 (;@7;) 28 (;@5;)
                                                                    end
                                                                    local.get 0
                                                                    i32.const 18
                                                                    local.get 2
                                                                    call $via_image_encode_to_bytes_227
                                                                    return
                                                                  end
                                                                  local.get 0
                                                                  i32.const 122
                                                                  local.get 2
                                                                  call $via_image_encode_to_bytes_227
                                                                  return
                                                                end
                                                                local.get 0
                                                                i32.const 138
                                                                local.get 2
                                                                call $via_image_encode_to_bytes_227
                                                                return
                                                              end
                                                              local.get 0
                                                              i32.const 22
                                                              local.get 2
                                                              call $via_image_encode_to_bytes_227
                                                              return
                                                            end
                                                            local.get 0
                                                            i32.const 26
                                                            local.get 2
                                                            call $via_image_encode_to_bytes_227
                                                            return
                                                          end
                                                          local.get 0
                                                          i32.const 34
                                                          local.get 2
                                                          call $via_image_encode_to_bytes_227
                                                          return
                                                        end
                                                        local.get 0
                                                        i32.const 126
                                                        local.get 2
                                                        call $via_image_encode_to_bytes_227
                                                        return
                                                      end
                                                      local.get 0
                                                      i32.const 142
                                                      local.get 2
                                                      call $via_image_encode_to_bytes_227
                                                      return
                                                    end
                                                    local.get 0
                                                    i32.const 130
                                                    local.get 2
                                                    call $via_image_encode_to_bytes_227
                                                    return
                                                  end
                                                  local.get 0
                                                  i32.const 146
                                                  local.get 2
                                                  call $via_image_encode_to_bytes_227
                                                  return
                                                end
                                                local.get 0
                                                i32.const 30
                                                local.get 2
                                                call $via_image_encode_to_bytes_227
                                                return
                                              end
                                              local.get 0
                                              i32.const 154
                                              local.get 2
                                              call $via_image_encode_to_bytes_227
                                              return
                                            end
                                            local.get 0
                                            i32.const 118
                                            local.get 2
                                            call $via_image_encode_to_bytes_227
                                            return
                                          end
                                          local.get 0
                                          i32.const 134
                                          local.get 2
                                          call $via_image_encode_to_bytes_227
                                          return
                                        end
                                        local.get 0
                                        i32.const 150
                                        local.get 2
                                        call $via_image_encode_to_bytes_227
                                        return
                                      end
                                      local.get 0
                                      i32.const 162
                                      local.get 2
                                      call $via_image_encode_to_bytes_227
                                      return
                                    end
                                    local.get 0
                                    i32.const 18
                                    local.get 2
                                    call $via_image_encode_to_bytes_227
                                    local.get 0
                                    i32.load offset=8
                                    local.set 4
                                    i32.const 0
                                    local.get 0
                                    i32.load
                                    local.tee 1
                                    i32.load offset=4
                                    local.tee 2
                                    i32.sub
                                    i32.const 3
                                    i32.and
                                    local.tee 3
                                    i32.const 12
                                    i32.or
                                    local.get 1
                                    i32.load offset=8
                                    local.get 2
                                    i32.sub
                                    i32.gt_u
                                    if  ;; label = @17
                                      local.get 1
                                      i32.const 12
                                      i32.const 4
                                      call $fn_232
                                      i32.const 0
                                      local.get 1
                                      i32.load offset=4
                                      local.tee 2
                                      i32.sub
                                      i32.const 3
                                      i32.and
                                      local.set 3
                                    end
                                    local.get 1
                                    local.get 2
                                    local.get 3
                                    i32.add
                                    local.tee 1
                                    i32.const 12
                                    i32.add
                                    i32.store offset=4
                                    local.get 1
                                    i64.const 39
                                    i64.store offset=4 align=4
                                    br 14 (;@2;)
                                  end
                                  local.get 0
                                  i32.const 18
                                  local.get 2
                                  call $via_image_encode_to_bytes_227
                                  local.get 0
                                  i32.load offset=8
                                  local.set 4
                                  i32.const 0
                                  local.get 0
                                  i32.load
                                  local.tee 1
                                  i32.load offset=4
                                  local.tee 2
                                  i32.sub
                                  i32.const 3
                                  i32.and
                                  local.tee 3
                                  i32.const 12
                                  i32.or
                                  local.get 1
                                  i32.load offset=8
                                  local.get 2
                                  i32.sub
                                  i32.gt_u
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 12
                                    i32.const 4
                                    call $fn_232
                                    i32.const 0
                                    local.get 1
                                    i32.load offset=4
                                    local.tee 2
                                    i32.sub
                                    i32.const 3
                                    i32.and
                                    local.set 3
                                  end
                                  local.get 1
                                  local.get 2
                                  local.get 3
                                  i32.add
                                  local.tee 1
                                  i32.const 12
                                  i32.add
                                  i32.store offset=4
                                  local.get 1
                                  i64.const 41
                                  i64.store offset=4 align=4
                                  br 13 (;@2;)
                                end
                                local.get 0
                                i32.const 30
                                local.get 2
                                call $via_image_encode_to_bytes_227
                                br 10 (;@4;)
                              end
                              local.get 0
                              i32.const 154
                              local.get 2
                              call $via_image_encode_to_bytes_227
                              br 10 (;@3;)
                            end
                            local.get 0
                            i32.const 154
                            local.get 2
                            call $via_image_encode_to_bytes_227
                            br 8 (;@4;)
                          end
                          local.get 0
                          i32.const 154
                          local.get 2
                          call $via_image_encode_to_bytes_227
                          br 10 (;@1;)
                        end
                        local.get 0
                        i32.const 167
                        local.get 2
                        call $via_image_encode_to_bytes_227
                        br 7 (;@3;)
                      end
                      local.get 0
                      i32.const 158
                      local.get 2
                      call $via_image_encode_to_bytes_227
                      br 8 (;@1;)
                    end
                    local.get 0
                    i32.const 134
                    local.get 2
                    call $via_image_encode_to_bytes_227
                    br 4 (;@4;)
                  end
                  local.get 0
                  i32.const 30
                  local.get 2
                  call $via_image_encode_to_bytes_227
                  br 4 (;@3;)
                end
                local.get 0
                i32.const 30
                local.get 2
                call $via_image_encode_to_bytes_227
                br 5 (;@1;)
              end
              local.get 0
              i32.const 30
              local.get 2
              call $via_image_encode_to_bytes_227
              local.get 0
              i32.const 126576
              call $via_image_encode_to_bytes_1253
            end
            return
          end
          local.get 0
          i32.load offset=8
          local.set 4
          i32.const 0
          local.get 0
          i32.load
          local.tee 1
          i32.load offset=4
          local.tee 2
          i32.sub
          i32.const 3
          i32.and
          local.tee 3
          i32.const 12
          i32.or
          local.get 1
          i32.load offset=8
          local.get 2
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 1
            i32.const 12
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.sub
            i32.const 3
            i32.and
            local.set 3
          end
          local.get 1
          local.get 2
          local.get 3
          i32.add
          local.tee 1
          i32.const 12
          i32.add
          i32.store offset=4
          local.get 1
          i64.const 8
          i64.store offset=4 align=4
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.set 4
        i32.const 0
        local.get 0
        i32.load
        local.tee 1
        i32.load offset=4
        local.tee 2
        i32.sub
        i32.const 3
        i32.and
        local.tee 3
        i32.const 12
        i32.or
        local.get 1
        i32.load offset=8
        local.get 2
        i32.sub
        i32.gt_u
        if  ;; label = @3
          local.get 1
          i32.const 12
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 1
          i32.load offset=4
          local.tee 2
          i32.sub
          i32.const 3
          i32.and
          local.set 3
        end
        local.get 1
        local.get 2
        local.get 3
        i32.add
        local.tee 1
        i32.const 12
        i32.add
        i32.store offset=4
        local.get 1
        i64.const 11
        i64.store offset=4 align=4
      end
      local.get 1
      local.get 4
      i32.store
      local.get 0
      local.get 1
      i32.store offset=8
      local.get 0
      local.get 0
      i32.load offset=16
      i32.const 1
      i32.add
      i32.store offset=16
      return
    end
    local.get 0
    i32.load offset=8
    local.set 5
    i32.const 0
    local.get 0
    i32.load
    local.tee 2
    i32.load offset=4
    local.tee 1
    i32.sub
    i32.const 3
    i32.and
    local.tee 3
    i32.const 12
    i32.or
    local.get 2
    i32.load offset=8
    local.get 1
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 2
      i32.const 12
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 2
      i32.load offset=4
      local.tee 1
      i32.sub
      i32.const 3
      i32.and
      local.set 3
    end
    local.get 2
    local.get 1
    local.get 3
    i32.add
    local.tee 4
    i32.const 12
    i32.add
    i32.store offset=4
    local.get 4
    i64.const 8
    i64.store offset=4 align=4
    local.get 4
    local.get 5
    i32.store
    local.get 0
    local.get 4
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=16
    i32.const 1
    i32.add
    local.tee 1
    i32.store offset=16
    i32.const 0
    local.get 0
    i32.load
    local.tee 5
    i32.load offset=4
    local.tee 3
    i32.sub
    i32.const 3
    i32.and
    local.tee 2
    i32.const 12
    i32.or
    local.get 5
    i32.load offset=8
    local.get 3
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 5
      i32.const 12
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 5
      i32.load offset=4
      local.tee 3
      i32.sub
      i32.const 3
      i32.and
      local.set 2
      local.get 0
      i32.load offset=16
      local.set 1
    end
    local.get 5
    local.get 2
    local.get 3
    i32.add
    local.tee 2
    i32.const 12
    i32.add
    i32.store offset=4
    local.get 2
    i64.const 11
    i64.store offset=4 align=4
    local.get 2
    local.get 4
    i32.store
    local.get 0
    local.get 1
    i32.const 1
    i32.add
    i32.store offset=16
    local.get 0
    local.get 2
    i32.store offset=8)
  ;; Function 3635
  (func $fn_3635 (type 66) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 5
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.load8_u
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
            i32.const 0
            local.set 0
            local.get 1
            i32.const 0
            i32.store8
            local.get 4
            local.get 4
            i32.load
            local.tee 1
            i32.const 1
            i32.add
            i32.store
            local.get 1
            i32.const 46
            i32.store8
            local.get 7
            i32.load offset=4
            local.get 7
            i32.load8_s offset=11
            local.tee 1
            local.get 1
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 1 (;@3;)
            local.get 9
            i32.load
            local.tee 1
            local.get 8
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 1 (;@3;)
            local.get 10
            i32.load
            local.set 0
            local.get 9
            local.get 1
            i32.const 4
            i32.add
            i32.store
            local.get 1
            local.get 0
            i32.store
            i32.const 0
            return
          end
          block  ;; label = @4
            local.get 0
            local.get 6
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            i32.load offset=4
            local.get 7
            i32.load8_s offset=11
            local.tee 5
            local.get 5
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
            local.get 9
            i32.load
            local.tee 0
            local.get 8
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 2 (;@2;)
            local.get 10
            i32.load
            local.set 1
            local.get 9
            local.get 0
            i32.const 4
            i32.add
            i32.store
            local.get 0
            local.get 1
            i32.store
            local.get 10
            i32.const 0
            i32.store
            i32.const 0
            return
          end
          local.get 11
          local.get 11
          i32.const 112
          i32.add
          local.get 0
          call $fn_3637
          local.get 11
          i32.sub
          local.tee 0
          i32.const 2
          i32.shr_s
          local.tee 6
          i32.const 27
          i32.gt_s
          br_if 2 (;@1;)
          local.get 6
          i32.const 899536
          i32.add
          i32.load8_s
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.const -5
              i32.and
              local.tee 0
              i32.const 88
              i32.ne
              if  ;; label = @6
                local.get 0
                i32.const 96
                i32.ne
                br_if 1 (;@5;)
                local.get 3
                local.get 4
                i32.load
                local.tee 1
                i32.ne
                if  ;; label = @7
                  i32.const -1
                  local.set 0
                  local.get 1
                  i32.const 1
                  i32.sub
                  i32.load8_s
                  local.tee 3
                  i32.const 95
                  i32.and
                  local.get 3
                  local.get 3
                  i32.const 97
                  i32.sub
                  i32.const 26
                  i32.lt_u
                  select
                  local.get 2
                  i32.load8_s
                  local.tee 2
                  i32.const 95
                  i32.and
                  local.get 2
                  local.get 2
                  i32.const 97
                  i32.sub
                  i32.const 26
                  i32.lt_u
                  select
                  i32.ne
                  br_if 4 (;@3;)
                end
                local.get 4
                local.get 1
                i32.const 1
                i32.add
                i32.store
                local.get 1
                local.get 5
                i32.store8
                br 4 (;@2;)
              end
              local.get 2
              i32.const 80
              i32.store8
              br 1 (;@4;)
            end
            local.get 5
            i32.const 95
            i32.and
            local.get 5
            local.get 5
            i32.const 97
            i32.sub
            i32.const 26
            i32.lt_u
            select
            local.tee 0
            local.get 2
            i32.load8_s
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 0
            i32.const 32
            i32.or
            local.get 0
            local.get 0
            i32.const 65
            i32.sub
            i32.const 26
            i32.lt_u
            select
            i32.store8
            local.get 1
            i32.load8_u
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store8
            local.get 7
            i32.load offset=4
            local.get 7
            i32.load8_s offset=11
            local.tee 0
            local.get 0
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            i32.load
            local.tee 0
            local.get 8
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 0 (;@4;)
            local.get 10
            i32.load
            local.set 1
            local.get 9
            local.get 0
            i32.const 4
            i32.add
            i32.store
            local.get 0
            local.get 1
            i32.store
          end
          local.get 4
          local.get 4
          i32.load
          local.tee 0
          i32.const 1
          i32.add
          i32.store
          local.get 0
          local.get 5
          i32.store8
          i32.const 0
          local.set 0
          local.get 6
          i32.const 21
          i32.gt_s
          br_if 0 (;@3;)
          local.get 10
          local.get 10
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 0
        return
      end
      i32.const 0
      return
    end
    i32.const -1)
  ;; Function 3636
  (func $fn_3636 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store offset=12
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 5
    i32.const 12
    i32.add
    local.tee 6
    i32.const 1872104
    call $fn_350
    local.tee 7
    i32.const 899536
    i32.const 899564
    local.get 2
    local.get 7
    i32.load
    i32.load offset=48
    call_indirect (type 8)
    drop
    local.get 3
    local.get 6
    i32.const 1872176
    call $fn_350
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    i32.store
    local.get 4
    local.get 2
    local.get 2
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    i32.store
    local.get 0
    local.get 2
    local.get 2
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 0
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 0
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3637
  (func $fn_3637 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 2
    local.get 1
    local.get 0
    i32.sub
    i32.const 2
    i32.shr_s
    call $fn_2703
    local.tee 0
    local.get 1
    local.get 0
    select)
  ;; Function 3638
  (func $fn_3638 (type 66) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 5
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.load8_u
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
            i32.const 0
            local.set 11
            local.get 1
            i32.const 0
            i32.store8
            local.get 4
            local.get 4
            i32.load
            local.tee 0
            i32.const 1
            i32.add
            i32.store
            local.get 0
            i32.const 46
            i32.store8
            local.get 7
            i32.load offset=4
            local.get 7
            i32.load8_s offset=11
            local.tee 0
            local.get 0
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 1 (;@3;)
            local.get 9
            i32.load
            local.tee 0
            local.get 8
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 1 (;@3;)
            local.get 10
            i32.load
            local.set 1
            local.get 9
            local.get 0
            i32.const 4
            i32.add
            i32.store
            local.get 0
            local.get 1
            i32.store
            i32.const 0
            return
          end
          block  ;; label = @4
            local.get 0
            local.get 6
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            i32.load offset=4
            local.get 7
            i32.load8_s offset=11
            local.tee 5
            local.get 5
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
            local.get 9
            i32.load
            local.tee 0
            local.get 8
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 2 (;@2;)
            local.get 10
            i32.load
            local.set 1
            local.get 9
            local.get 0
            i32.const 4
            i32.add
            i32.store
            local.get 0
            local.get 1
            i32.store
            local.get 10
            i32.const 0
            i32.store
            i32.const 0
            return
          end
          local.get 11
          local.get 11
          i32.const 28
          i32.add
          local.get 0
          call $fn_3640
          local.get 11
          i32.sub
          local.tee 6
          i32.const 27
          i32.gt_s
          br_if 2 (;@1;)
          local.get 6
          i32.const 899536
          i32.add
          i32.load8_s
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.const -2
                  i32.and
                  i32.const 22
                  i32.sub
                  br_table 1 (;@6;) 2 (;@5;) 0 (;@7;) 2 (;@5;)
                end
                local.get 3
                local.get 4
                i32.load
                local.tee 0
                i32.ne
                if  ;; label = @7
                  i32.const -1
                  local.set 11
                  local.get 0
                  i32.const 1
                  i32.sub
                  i32.load8_s
                  local.tee 1
                  i32.const 95
                  i32.and
                  local.get 1
                  local.get 1
                  i32.const 97
                  i32.sub
                  i32.const 26
                  i32.lt_u
                  select
                  local.get 2
                  i32.load8_s
                  local.tee 1
                  i32.const 95
                  i32.and
                  local.get 1
                  local.get 1
                  i32.const 97
                  i32.sub
                  i32.const 26
                  i32.lt_u
                  select
                  i32.ne
                  br_if 4 (;@3;)
                end
                local.get 4
                local.get 0
                i32.const 1
                i32.add
                i32.store
                local.get 0
                local.get 5
                i32.store8
                br 4 (;@2;)
              end
              local.get 2
              i32.const 80
              i32.store8
              br 1 (;@4;)
            end
            local.get 5
            i32.const 95
            i32.and
            local.get 5
            local.get 5
            i32.const 97
            i32.sub
            i32.const 26
            i32.lt_u
            select
            local.tee 0
            local.get 2
            i32.load8_s
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 0
            i32.const 32
            i32.or
            local.get 0
            local.get 0
            i32.const 65
            i32.sub
            i32.const 26
            i32.lt_u
            select
            i32.store8
            local.get 1
            i32.load8_u
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.const 0
            i32.store8
            local.get 7
            i32.load offset=4
            local.get 7
            i32.load8_s offset=11
            local.tee 0
            local.get 0
            i32.const 0
            i32.lt_s
            select
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            i32.load
            local.tee 0
            local.get 8
            i32.sub
            i32.const 159
            i32.gt_s
            br_if 0 (;@4;)
            local.get 10
            i32.load
            local.set 1
            local.get 9
            local.get 0
            i32.const 4
            i32.add
            i32.store
            local.get 0
            local.get 1
            i32.store
          end
          local.get 4
          local.get 4
          i32.load
          local.tee 0
          i32.const 1
          i32.add
          i32.store
          local.get 0
          local.get 5
          i32.store8
          i32.const 0
          local.set 11
          local.get 6
          i32.const 21
          i32.gt_s
          br_if 0 (;@3;)
          local.get 10
          local.get 10
          i32.load
          i32.const 1
          i32.add
          i32.store
        end
        local.get 11
        return
      end
      i32.const 0
      return
    end
    i32.const -1)
  ;; Function 3639
  (func $fn_3639 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    i32.store offset=12
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 5
    i32.const 12
    i32.add
    local.tee 6
    i32.const 1872112
    call $fn_350
    local.tee 7
    i32.const 899536
    i32.const 899564
    local.get 2
    local.get 7
    i32.load
    i32.load offset=32
    call_indirect (type 8)
    drop
    local.get 3
    local.get 6
    i32.const 1872168
    call $fn_350
    local.tee 2
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 1)
    i32.store8
    local.get 4
    local.get 2
    local.get 2
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    i32.store8
    local.get 0
    local.get 2
    local.get 2
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    block  ;; label = @1
      local.get 1
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=4
      local.tee 0
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 0
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3640
  (func $fn_3640 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    local.get 2
    i32.extend8_s
    local.get 1
    local.get 0
    i32.sub
    call $fn_471
    local.tee 0
    local.get 1
    local.get 0
    select)
  ;; Function 3641
  ;; Public source: skia_private::TArray<SkRasterPipelineContexts::MemoryCtxInfo, true>::push_back(SkRasterPipelineContexts::MemoryCtxInfo&&) | src/core/SkRasterPipeline.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_3641 (type 2) (param i32 i32)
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
        i32.const 12
        i32.mul
        i32.add
        local.tee 2
        local.get 1
        i64.load align=4
        i64.store align=4
        local.get 2
        local.get 1
        i32.load offset=8
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 2
      i32.const 357913941
      i32.ge_u
      if  ;; label = @2
        call $fn_230
        local.get 0
        i32.load offset=4
        local.set 2
      end
      local.get 3
      i64.const 357913941
      i64.store offset=24
      local.get 3
      i32.const 12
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
      local.get 3
      i32.load offset=8
      local.get 0
      i32.load offset=4
      i32.const 12
      i32.mul
      i32.add
      local.tee 2
      local.get 1
      i64.load align=4
      i64.store align=4
      local.get 2
      local.get 1
      i32.load offset=8
      i32.store offset=8
      local.get 3
      i64.load offset=8
      local.set 4
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        i32.const 12
        i32.mul
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.wrap_i64
        local.get 0
        i32.load
        local.get 1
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
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      i32.const 12
      i32.div_u
      i32.const 1
      i32.shl
      i32.const 1
      i32.or
      i32.store offset=8
    end
    local.get 0
    local.get 0
    i32.load offset=4
    i32.const 1
    i32.add
    i32.store offset=4
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 3642
  ;; Public source: std::__2::locale::operator=(std::__2::locale const&) | match: likely
  (func $fn_3642 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.load
    local.tee 2
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.const 1871928
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load offset=4
      local.tee 3
      i32.const 1
      i32.sub
      i32.store offset=4
      local.get 3
      br_if 0 (;@1;)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    local.get 1
    i32.load
    i32.store)
  ;; Function 3643
  ;; Public source: std::__2::basic_stringstream<char, std::__2::char_traits<char>, std::__2::allocator<char>>::~basic_stringstream() | match: likely
  ;; Initial table slot: 9078
  (func $fn_3643 (type 0) (param i32)
    local.get 0
    call $fn_2700
    call $free)
  ;; Function 3644
  ;; Public source: std::__2::basic_stringbuf<char, std::__2::char_traits<char>, std::__2::allocator<char>>::~basic_stringbuf() | match: exact
  ;; Initial table slot: 9070
  (func $fn_3644 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 898680
    i32.store
    local.get 0
    i32.const 32
    i32.add
    call $fn_296
    drop
    local.get 0
    call $fn_1819)
  ;; Function 3645
  (func $fn_3645 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    i32.const 2147483638
    local.get 1
    i32.sub
    local.get 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load8_s offset=11
      i32.const 0
      i32.lt_s
      local.set 6
      local.get 0
      i32.load
      i32.const 2147483639
      local.set 5
      local.get 1
      i32.const 1073741810
      i32.le_u
      if  ;; label = @2
        i32.const 11
        local.get 1
        local.get 2
        i32.add
        local.tee 2
        local.get 1
        i32.const 1
        i32.shl
        local.tee 5
        local.get 2
        local.get 5
        i32.gt_u
        select
        local.tee 2
        i32.const 7
        i32.or
        i32.const 1
        i32.add
        local.get 2
        i32.const 11
        i32.lt_u
        select
        local.set 5
      end
      local.get 0
      local.get 6
      select
      local.set 2
      local.get 5
      call $allocate_or_abort_207
      local.set 6
      block  ;; label = @2
        local.get 4
        i32.eqz
        local.tee 7
        br_if 0 (;@2;)
        local.get 7
        br_if 0 (;@2;)
        local.get 6
        local.get 2
        local.get 4
        memory.copy
      end
      block  ;; label = @2
        local.get 3
        local.get 4
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        i32.sub
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        i32.add
        local.get 2
        local.get 4
        i32.add
        local.get 7
        memory.copy
      end
      local.get 1
      i32.const 10
      i32.ne
      if  ;; label = @2
        local.get 2
        call $free
      end
      local.get 0
      local.get 6
      i32.store
      local.get 0
      local.get 5
      i32.const -2147483648
      i32.or
      i32.store offset=8
      local.get 0
      local.get 3
      i32.store offset=4
      return
    end
    call $fn_237
    unreachable)
  ;; Function 3646
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>::append(unsigned long, char) | match: close
  (func $fn_3646 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    local.get 1
    if  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 1
        local.get 0
        i32.load offset=8
        local.tee 4
        i32.const 2147483647
        i32.and
        i32.const 1
        i32.sub
        i32.const 10
        local.get 0
        i32.load8_s offset=11
        local.tee 3
        i32.const 0
        i32.lt_s
        local.tee 5
        select
        local.tee 2
        local.get 0
        i32.load offset=4
        local.get 3
        local.get 5
        select
        local.tee 3
        i32.sub
        i32.le_u
        if  ;; label = @3
          local.get 4
          i32.const 24
          i32.shr_u
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        local.get 1
        local.get 3
        i32.add
        local.get 2
        i32.sub
        local.get 3
        local.get 3
        call $fn_3645
        local.get 0
        i32.load8_u offset=11
      end
      local.set 2
      local.get 0
      i32.load
      local.get 0
      local.get 2
      i32.extend8_s
      i32.const 0
      i32.lt_s
      select
      local.tee 5
      local.get 3
      i32.add
      local.set 4
      local.get 1
      local.set 2
      loop  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 4
          i32.const 0
          i32.store8
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          local.get 4
          i32.const 1
          i32.add
          local.set 4
          br 1 (;@2;)
        end
      end
      local.get 1
      local.get 3
      i32.add
      local.set 1
      block  ;; label = @2
        local.get 0
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.const 127
        i32.and
        i32.store8 offset=11
      end
      local.get 1
      local.get 5
      i32.add
      i32.const 0
      i32.store8
    end)
  ;; Function 3647
  ;; Public source: std::__2::basic_iostream<char, std::__2::char_traits<char>>::~basic_iostream() | match: exact
  ;; Initial table slot: 9084
  (func $fn_3647 (type 0) (param i32)
    local.get 0
    i32.const 12
    i32.add
    call $fn_876
    drop
    local.get 0
    call $free)
  ;; Function 3648
  ;; Public source: std::__2::ios_base::clear(unsigned int) | match: exact
  (func $fn_3648 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=24
    i32.eqz
    i32.or
    local.tee 1
    i32.store offset=16
    local.get 0
    i32.load offset=20
    local.get 1
    i32.and
    if  ;; label = @1
      call $fn_225
      unreachable
    end)
  ;; Function 3649
  ;; Public source: std::__2::basic_istream<char, std::__2::char_traits<char>>::sentry::sentry(std::__2::basic_istream<char, std::__2::char_traits<char>>&, bool) | match: likely
  (func $fn_3649 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 0
    i32.store8
    block  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      local.tee 5
      i32.const 12
      i32.sub
      i32.load
      i32.add
      local.tee 4
      i32.load offset=16
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.load offset=72
        local.tee 4
        if  ;; label = @3
          local.get 4
          call $fn_5983
          local.get 1
          i32.load
          local.set 5
        end
        block  ;; label = @3
          local.get 2
          br_if 0 (;@3;)
          local.get 1
          local.get 5
          i32.const 12
          i32.sub
          i32.load
          i32.add
          local.tee 2
          i32.load8_u offset=5
          i32.const 16
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 2
          i32.load offset=28
          local.tee 2
          i32.store offset=12
          local.get 2
          i32.const 1871928
          i32.ne
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load offset=4
            i32.const 1
            i32.add
            i32.store offset=4
          end
          local.get 3
          i32.const 12
          i32.add
          i32.const 1872112
          call $fn_350
          local.set 5
          block  ;; label = @4
            local.get 2
            i32.const 1871928
            i32.eq
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load offset=4
            local.tee 4
            i32.const 1
            i32.sub
            i32.store offset=4
            local.get 4
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 3
          local.get 1
          local.get 1
          i32.load
          i32.const 12
          i32.sub
          i32.load
          i32.add
          i32.load offset=24
          i32.store offset=8
          local.get 3
          i32.const 0
          i32.store offset=4
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 8
              i32.add
              local.get 3
              i32.const 4
              i32.add
              call $fn_411
              br_if 0 (;@5;)
              block (result i32)  ;; label = @6
                local.get 3
                i32.load offset=8
                local.tee 2
                i32.load offset=12
                local.tee 4
                local.get 2
                i32.load offset=16
                i32.eq
                if  ;; label = @7
                  local.get 2
                  local.get 2
                  i32.load
                  i32.load offset=36
                  call_indirect (type 1)
                  br 1 (;@6;)
                end
                local.get 4
                i32.load8_u
              end
              local.tee 4
              i32.const 128
              i32.and
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=8
              local.get 4
              i32.const 127
              i32.and
              i32.const 2
              i32.shl
              i32.add
              i32.load8_u
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              call $fn_794
              drop
              br 1 (;@4;)
            end
          end
          local.get 3
          i32.const 8
          i32.add
          local.get 3
          i32.const 4
          i32.add
          call $fn_411
          if  ;; label = @4
            local.get 1
            local.get 1
            i32.load
            i32.const 12
            i32.sub
            i32.load
            i32.add
            i32.const 6
            call $fn_1574
          end
          local.get 1
          i32.load
          local.set 5
        end
        local.get 0
        local.get 1
        local.get 5
        i32.const 12
        i32.sub
        i32.load
        i32.add
        i32.load offset=16
        i32.eqz
        i32.store8
        br 1 (;@1;)
      end
      local.get 4
      i32.const 4
      call $fn_1574
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 3650
  ;; Public source: std::__2::locale::locale() | match: likely
  (func $fn_3650 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      i32.const 1872096
      i32.load8_u
      if  ;; label = @2
        i32.const 1872092
        i32.load
        local.set 1
        br 1 (;@1;)
      end
      i32.const 1872092
      call $fn_2134
      i32.load
      local.tee 1
      i32.store
      local.get 1
      i32.const 1871928
      i32.ne
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=4
      end
      i32.const 1872096
      i32.const 1
      i32.store8
    end
    local.get 0
    local.get 1
    i32.store
    local.get 1
    i32.const 1871928
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
    end
    local.get 0)
  ;; Function 3651
  ;; Public source: std::__2::basic_ios<char, std::__2::char_traits<char>>::~basic_ios() | match: exact
  (func $fn_3651 (type 0) (param i32)
    local.get 0
    call $fn_876
    drop)
  ;; Function 3652
  ;; Public source: std::__2::__call_once(unsigned long volatile&, void*, void (*)(void*)) | match: exact
  (func $fn_3652 (type 4) (param i32 i32 i32)
    (local i32)
    loop  ;; label = @1
      local.get 0
      i32.load
      local.tee 3
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
    end
    local.get 3
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store
      local.get 1
      local.get 2
      call_indirect (type 0)
      local.get 0
      i32.const -1
      i32.store
    end)
  ;; Function 3653
  ;; Public source: expm1f | match: exact
  (func $fn_3653 (type 52) (param f32) (result f32)
    (local i32 i32 f32 f32 f32 f32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block (result f32)  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.reinterpret_f32
              local.tee 2
              i32.const 2147483647
              i32.and
              local.tee 1
              i32.const 1100331076
              i32.ge_u
              if  ;; label = @6
                local.get 1
                i32.const 2139095040
                i32.gt_u
                br_if 5 (;@1;)
                local.get 2
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  f32.const -0x1p+0 (;=-1;)
                  return
                end
                local.get 1
                i32.const 1118925336
                i32.lt_u
                br_if 1 (;@5;)
                local.get 0
                f32.const 0x1p+127 (;=1.70141e+38;)
                f32.mul
                return
              end
              local.get 1
              i32.const 1051816473
              i32.lt_u
              br_if 2 (;@3;)
              local.get 1
              i32.const 1065686417
              i32.gt_u
              br_if 0 (;@5;)
              local.get 2
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                i32.const 1
                local.set 1
                f32.const 0x1.2fefa2p-17 (;=9.058e-06;)
                local.set 3
                local.get 0
                f32.const -0x1.62e3p-1 (;=-0.693138;)
                f32.add
                br 2 (;@4;)
              end
              i32.const -1
              local.set 1
              f32.const -0x1.2fefa2p-17 (;=-9.058e-06;)
              local.set 3
              local.get 0
              f32.const 0x1.62e3p-1 (;=0.693138;)
              f32.add
              br 1 (;@4;)
            end
            local.get 0
            f32.const 0x1.715476p+0 (;=1.4427;)
            f32.mul
            f32.const 0x1p-1 (;=0.5;)
            local.get 0
            f32.copysign
            f32.add
            i32.trunc_sat_f32_s
            local.tee 1
            f32.convert_i32_s
            local.tee 4
            f32.const 0x1.2fefa2p-17 (;=9.058e-06;)
            f32.mul
            local.set 3
            local.get 0
            local.get 4
            f32.const -0x1.62e3p-1 (;=-0.693138;)
            f32.mul
            f32.add
          end
          local.tee 0
          local.get 0
          local.get 3
          f32.sub
          local.tee 0
          f32.sub
          local.get 3
          f32.sub
          local.set 3
          br 1 (;@2;)
        end
        local.get 1
        i32.const 855638016
        i32.lt_u
        br_if 1 (;@1;)
        i32.const 0
        local.set 1
      end
      local.get 0
      local.get 0
      f32.const 0x1p-1 (;=0.5;)
      f32.mul
      local.tee 5
      f32.mul
      local.tee 4
      local.get 4
      local.get 4
      f32.const 0x1.9e602p-10 (;=0.00158072;)
      f32.mul
      f32.const -0x1.1110dp-5 (;=-0.0333332;)
      f32.add
      f32.mul
      f32.const 0x1p+0 (;=1;)
      f32.add
      local.tee 6
      f32.const 0x1.8p+1 (;=3;)
      local.get 6
      local.get 5
      f32.mul
      f32.sub
      local.tee 5
      f32.sub
      f32.const 0x1.8p+2 (;=6;)
      local.get 0
      local.get 5
      f32.mul
      f32.sub
      f32.div
      f32.mul
      local.set 5
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        local.get 5
        f32.mul
        local.get 4
        f32.sub
        f32.sub
        return
      end
      local.get 0
      local.get 5
      local.get 3
      f32.sub
      f32.mul
      local.get 3
      f32.sub
      local.get 4
      f32.sub
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 1
            i32.add
            br_table 0 (;@4;) 2 (;@2;) 1 (;@3;) 2 (;@2;)
          end
          local.get 0
          local.get 3
          f32.sub
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          f32.const -0x1p-1 (;=-0.5;)
          f32.add
          return
        end
        local.get 0
        f32.const -0x1p-2 (;=-0.25;)
        f32.lt
        if  ;; label = @3
          local.get 3
          local.get 0
          f32.const 0x1p-1 (;=0.5;)
          f32.add
          f32.sub
          f32.const -0x1p+1 (;=-2;)
          f32.mul
          return
        end
        local.get 0
        local.get 3
        f32.sub
        local.tee 0
        local.get 0
        f32.add
        f32.const 0x1p+0 (;=1;)
        f32.add
        return
      end
      local.get 1
      i32.const 23
      i32.shl
      local.tee 2
      i32.const 1065353216
      i32.add
      f32.reinterpret_i32
      local.set 4
      local.get 1
      i32.const 57
      i32.ge_u
      if  ;; label = @2
        local.get 0
        local.get 3
        f32.sub
        f32.const 0x1p+0 (;=1;)
        f32.add
        local.tee 0
        local.get 0
        f32.add
        f32.const 0x1p+127 (;=1.70141e+38;)
        f32.mul
        local.get 0
        local.get 4
        f32.mul
        local.get 1
        i32.const 128
        i32.eq
        select
        f32.const -0x1p+0 (;=-1;)
        f32.add
        return
      end
      i32.const 1065353216
      local.get 2
      i32.sub
      f32.reinterpret_i32
      local.set 5
      local.get 1
      i32.const 22
      i32.le_u
      if (result f32)  ;; label = @2
        f32.const 0x1p+0 (;=1;)
        local.get 5
        f32.sub
        local.get 0
        local.get 3
        f32.sub
        f32.add
      else
        local.get 0
        local.get 3
        local.get 5
        f32.add
        f32.sub
        f32.const 0x1p+0 (;=1;)
        f32.add
      end
      local.get 4
      f32.mul
      local.set 0
    end
    local.get 0)
  ;; Function 3654
  ;; Public source: strtox | match: exact
  ;; Direct call path from pencil_path_make_from_svg
  (func $via_path_make_from_svg_3654 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 160
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i32.store offset=60
    local.get 4
    local.get 1
    i32.store offset=20
    local.get 4
    i32.const -1
    i32.store offset=24
    local.get 4
    i32.const 16
    i32.add
    local.tee 5
    i64.const 0
    call $fn_1057
    local.get 4
    local.get 5
    local.get 3
    i32.const 1
    call $fn_6002
    local.get 4
    i64.load offset=8
    local.set 6
    local.get 4
    i64.load
    local.set 7
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 4
      i32.load offset=136
      local.get 1
      local.get 4
      i32.load offset=20
      local.get 4
      i32.load offset=60
      i32.sub
      i32.add
      i32.add
      i32.store
    end
    local.get 0
    local.get 6
    i64.store offset=8
    local.get 0
    local.get 7
    i64.store
    local.get 4
    i32.const 160
    i32.add
    global.set 0)
  ;; Function 3655
  ;; Public source: sift | match: likely
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_3655 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 240
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 0
    i32.store
    i32.const 1
    local.set 7
    block  ;; label = @1
      local.get 3
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 0
      local.get 1
      i32.sub
      local.set 9
      local.get 0
      local.set 5
      loop  ;; label = @2
        local.get 0
        local.get 5
        local.get 9
        i32.add
        local.tee 5
        local.get 4
        local.get 3
        i32.const 2
        i32.sub
        local.tee 10
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.sub
        local.tee 8
        local.get 2
        call_indirect (type 3)
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 2
          call_indirect (type 3)
          i32.const 0
          i32.ge_s
          br_if 2 (;@1;)
        end
        local.get 6
        local.get 7
        i32.const 2
        i32.shl
        i32.add
        local.get 8
        local.get 5
        local.get 8
        local.get 5
        local.get 2
        call_indirect (type 3)
        i32.const 0
        i32.ge_s
        local.tee 8
        select
        local.tee 5
        i32.store
        local.get 7
        i32.const 1
        i32.add
        local.set 7
        local.get 3
        i32.const 1
        i32.sub
        local.get 10
        local.get 8
        select
        local.tee 3
        i32.const 1
        i32.gt_s
        br_if 0 (;@2;)
      end
    end
    local.get 1
    local.get 6
    local.get 7
    call $via_image_encode_to_bytes_6005
    local.get 6
    i32.const 240
    i32.add
    global.set 0)
  ;; Function 3656
  ;; Public source: __strchrnul | match: exact
  (func $fn_3656 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 255
          i32.and
          local.tee 2
          local.tee 3
          if  ;; label = @4
            local.get 0
            i32.const 3
            i32.and
            if  ;; label = @5
              loop  ;; label = @6
                local.get 0
                i32.load8_u
                local.tee 4
                i32.eqz
                br_if 5 (;@1;)
                local.get 2
                local.get 4
                i32.eq
                br_if 5 (;@1;)
                local.get 0
                i32.const 1
                i32.add
                local.tee 0
                i32.const 3
                i32.and
                br_if 0 (;@6;)
              end
            end
            i32.const 16843008
            local.get 0
            i32.load
            local.tee 2
            i32.sub
            local.get 2
            i32.or
            i32.const -2139062144
            i32.and
            i32.const -2139062144
            i32.ne
            br_if 1 (;@3;)
            local.get 3
            i32.const 16843009
            i32.mul
            local.set 4
            loop  ;; label = @5
              i32.const 16843008
              local.get 2
              local.get 4
              i32.xor
              local.tee 3
              i32.sub
              local.get 3
              i32.or
              i32.const -2139062144
              i32.and
              i32.const -2139062144
              i32.ne
              br_if 2 (;@3;)
              local.get 0
              i32.load offset=4
              local.set 2
              local.get 0
              i32.const 4
              i32.add
              local.tee 3
              local.set 0
              local.get 2
              i32.const 16843008
              local.get 2
              i32.sub
              i32.or
              i32.const -2139062144
              i32.and
              i32.const -2139062144
              i32.eq
              br_if 0 (;@5;)
            end
            br 2 (;@2;)
          end
          local.get 0
          call $fn_218
          local.get 0
          i32.add
          return
        end
        local.get 0
        local.set 3
      end
      loop  ;; label = @2
        local.get 3
        local.tee 0
        i32.load8_u
        local.tee 2
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.const 1
        i32.add
        local.set 3
        local.get 2
        local.get 1
        i32.const 255
        i32.and
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 3657
  ;; Public source: frexpf | match: exact
  (func $fn_3657 (type 209) (param f32 i32) (result f32)
    (local i32 i32 i32)
    local.get 0
    i32.reinterpret_f32
    local.tee 2
    i32.const 23
    i32.shr_u
    local.tee 3
    i32.const 255
    i32.and
    local.tee 4
    i32.const 255
    i32.ne
    if (result f32)  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 0
        f32.const 0x0p+0 (;=0;)
        f32.eq
        if (result i32)  ;; label = @3
          i32.const 0
        else
          local.get 0
          f32.const 0x1p+64 (;=1.84467e+19;)
          f32.mul
          local.get 1
          call $fn_3657
          local.set 0
          local.get 1
          i32.load
          i32.const -64
          i32.add
        end
        i32.store
        local.get 0
        return
      end
      local.get 1
      local.get 3
      i32.const 255
      i32.and
      i32.const 126
      i32.sub
      i32.store
      local.get 2
      i32.const -2139095041
      i32.and
      i32.const 1056964608
      i32.or
      f32.reinterpret_i32
    else
      local.get 0
    end)
  ;; Function 3658
  ;; Public source: freelocale | match: exact
  (func $fn_3658 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.ne
    local.get 0
    i32.const 908112
    i32.ne
    i32.and
    local.get 0
    i32.const 908136
    i32.ne
    i32.and
    local.get 0
    i32.const 1871344
    i32.ne
    i32.and
    local.get 0
    i32.const 1871368
    i32.ne
    i32.and
    if  ;; label = @1
      local.get 0
      call $free
    end)
  ;; Function 3659
  ;; Public source: __toread | match: exact
  (func $fn_3659 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    local.get 0
    i32.load offset=72
    local.tee 1
    i32.const 1
    i32.sub
    local.get 1
    i32.or
    i32.store offset=72
    local.get 0
    i32.load offset=20
    local.get 0
    i32.load offset=28
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.const 0
      local.get 0
      i32.load offset=36
      call_indirect (type 5)
      drop
    end
    local.get 0
    i32.const 0
    i32.store offset=28
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    i32.load
    local.tee 1
    i32.const 4
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 32
      i32.or
      i32.store
      i32.const -1
      return
    end
    local.get 0
    local.get 0
    i32.load offset=44
    local.get 0
    i32.load offset=48
    i32.add
    local.tee 2
    i32.store offset=8
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 1
    i32.const 27
    i32.shl
    i32.const 31
    i32.shr_s)
  ;; Function 3660
  ;; Public source: fiprintf | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_3660 (type 4) (param i32 i32 i32)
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
    i32.const 0
    i32.const 0
    call $fn_2143
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3661
  ;; Public source: normalize | match: exact
  (func $fn_3661 (type 106) (param i32 f64)
    (local i32 i32 i64)
    local.get 1
    i64.reinterpret_f64
    local.tee 4
    i64.const 52
    i64.shr_u
    i32.wrap_i64
    local.tee 3
    i32.const 2047
    i32.and
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 1
      f64.const 0x1p+63 (;=9.22337e+18;)
      f64.mul
      i64.reinterpret_f64
      local.tee 4
      i64.const 52
      i64.shr_u
      i32.wrap_i64
      i32.const 2047
      i32.and
      local.tee 2
      i32.const 63
      i32.sub
      i32.const 2048
      local.get 2
      select
      local.set 2
    end
    local.get 0
    local.get 3
    i32.const 2048
    i32.and
    i32.store offset=12
    local.get 0
    local.get 2
    i32.const 1076
    i32.sub
    i32.store offset=8
    local.get 0
    local.get 4
    i64.const 1
    i64.shl
    i64.const 9007199254740990
    i64.and
    i64.const 9007199254740992
    i64.or
    i64.store)
  ;; Function 3662
  ;; Public source: fclose | match: close
  (func $fn_3662 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    call $fn_2149
    drop
    local.get 0
    local.get 0
    i32.load offset=12
    call_indirect (type 1)
    drop
    local.get 0
    i32.load8_u
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=56
      local.set 1
      local.get 0
      i32.load offset=52
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 1
        i32.store offset=56
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.store offset=52
      end
      local.get 0
      i32.const 1871400
      i32.load
      i32.eq
      if  ;; label = @2
        i32.const 1871400
        local.get 1
        i32.store
      end
      local.get 0
      i32.load offset=96
      call $free
      local.get 0
      call $free
    end)
  ;; Function 3663
  ;; Public source: __rem_pio2f | match: exact
  (func $fn_3663 (type 82) (param f32 i32) (result i32)
    (local i32 i32 i32 f64 f64 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.reinterpret_f32
      local.tee 4
      i32.const 2147483647
      i32.and
      local.tee 2
      i32.const 1305022426
      i32.le_u
      if  ;; label = @2
        local.get 1
        local.get 0
        f64.promote_f32
        local.tee 6
        local.get 6
        f64.const 0x1.45f306dc9c883p-1 (;=0.63662;)
        f64.mul
        f64.const 0x1.8p+52 (;=6.7554e+15;)
        f64.add
        f64.const -0x1.8p+52 (;=-6.7554e+15;)
        f64.add
        local.tee 5
        f64.const -0x1.921fb5p+0 (;=-1.5708;)
        f64.mul
        f64.add
        local.get 5
        f64.const -0x1.110b4611a6263p-26 (;=-1.58933e-08;)
        f64.mul
        f64.add
        local.tee 7
        f64.store
        local.get 5
        i32.trunc_sat_f64_s
        local.set 2
        local.get 7
        f64.const -0x1.921fb6p-1 (;=-0.785398;)
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 6
          local.get 5
          f64.const -0x1p+0 (;=-1;)
          f64.add
          local.tee 5
          f64.const -0x1.921fb5p+0 (;=-1.5708;)
          f64.mul
          f64.add
          local.get 5
          f64.const -0x1.110b4611a6263p-26 (;=-1.58933e-08;)
          f64.mul
          f64.add
          f64.store
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          br 2 (;@1;)
        end
        local.get 7
        f64.const 0x1.921fb6p-1 (;=0.785398;)
        f64.gt
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 6
        local.get 5
        f64.const 0x1p+0 (;=1;)
        f64.add
        local.tee 5
        f64.const -0x1.921fb5p+0 (;=-1.5708;)
        f64.mul
        f64.add
        local.get 5
        f64.const -0x1.110b4611a6263p-26 (;=-1.58933e-08;)
        f64.mul
        f64.add
        f64.store
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
      local.get 2
      i32.const 2139095040
      i32.ge_u
      if  ;; label = @2
        local.get 1
        local.get 0
        local.get 0
        f32.sub
        f64.promote_f32
        f64.store
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 3
      local.get 2
      local.get 2
      i32.const 23
      i32.shr_u
      i32.const 150
      i32.sub
      local.tee 2
      i32.const 23
      i32.shl
      i32.sub
      f32.reinterpret_i32
      f64.promote_f32
      f64.store offset=8
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      local.get 2
      i32.const 1
      i32.const 0
      call $fn_6019
      local.set 2
      local.get 3
      f64.load
      local.set 5
      local.get 4
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        local.get 5
        f64.neg
        f64.store
        i32.const 0
        local.get 2
        i32.sub
        local.set 2
        br 1 (;@1;)
      end
      local.get 1
      local.get 5
      f64.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 3664
  ;; Public source: __rem_pio2 | match: close
  (func $fn_3664 (type 210) (param f64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 f64 f64 f64 f64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i64.reinterpret_f64
          local.tee 12
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 2
          i32.const 2147483647
          i32.and
          local.tee 3
          i32.const 1074752122
          i32.le_u
          if  ;; label = @4
            local.get 2
            i32.const 1048575
            i32.and
            i32.const 598523
            i32.eq
            br_if 1 (;@3;)
            local.get 3
            i32.const 1073928572
            i32.le_u
            if  ;; label = @5
              local.get 12
              i64.const 0
              i64.ge_s
              if  ;; label = @6
                local.get 1
                local.get 0
                f64.const -0x1.921fb544p+0 (;=-1.5708;)
                f64.add
                local.tee 8
                f64.const -0x1.0b4611a626331p-34 (;=-6.0771e-11;)
                f64.add
                local.tee 0
                f64.store
                local.get 1
                local.get 8
                local.get 0
                f64.sub
                f64.const -0x1.0b4611a626331p-34 (;=-6.0771e-11;)
                f64.add
                f64.store offset=8
                i32.const 1
                local.set 2
                br 5 (;@1;)
              end
              local.get 1
              local.get 0
              f64.const 0x1.921fb544p+0 (;=1.5708;)
              f64.add
              local.tee 8
              f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
              f64.add
              local.tee 0
              f64.store
              local.get 1
              local.get 8
              local.get 0
              f64.sub
              f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
              f64.add
              f64.store offset=8
              i32.const -1
              local.set 2
              br 4 (;@1;)
            end
            local.get 12
            i64.const 0
            i64.ge_s
            if  ;; label = @5
              local.get 1
              local.get 0
              f64.const -0x1.921fb544p+1 (;=-3.14159;)
              f64.add
              local.tee 8
              f64.const -0x1.0b4611a626331p-33 (;=-1.21542e-10;)
              f64.add
              local.tee 0
              f64.store
              local.get 1
              local.get 8
              local.get 0
              f64.sub
              f64.const -0x1.0b4611a626331p-33 (;=-1.21542e-10;)
              f64.add
              f64.store offset=8
              i32.const 2
              local.set 2
              br 4 (;@1;)
            end
            local.get 1
            local.get 0
            f64.const 0x1.921fb544p+1 (;=3.14159;)
            f64.add
            local.tee 8
            f64.const 0x1.0b4611a626331p-33 (;=1.21542e-10;)
            f64.add
            local.tee 0
            f64.store
            local.get 1
            local.get 8
            local.get 0
            f64.sub
            f64.const 0x1.0b4611a626331p-33 (;=1.21542e-10;)
            f64.add
            f64.store offset=8
            i32.const -2
            local.set 2
            br 3 (;@1;)
          end
          local.get 3
          i32.const 1075594811
          i32.le_u
          if  ;; label = @4
            local.get 3
            i32.const 1075183036
            i32.le_u
            if  ;; label = @5
              local.get 3
              i32.const 1074977148
              i32.eq
              br_if 2 (;@3;)
              local.get 12
              i64.const 0
              i64.ge_s
              if  ;; label = @6
                local.get 1
                local.get 0
                f64.const -0x1.2d97c7f3p+2 (;=-4.71239;)
                f64.add
                local.tee 8
                f64.const -0x1.90e91a79394cap-33 (;=-1.82313e-10;)
                f64.add
                local.tee 0
                f64.store
                local.get 1
                local.get 8
                local.get 0
                f64.sub
                f64.const -0x1.90e91a79394cap-33 (;=-1.82313e-10;)
                f64.add
                f64.store offset=8
                i32.const 3
                local.set 2
                br 5 (;@1;)
              end
              local.get 1
              local.get 0
              f64.const 0x1.2d97c7f3p+2 (;=4.71239;)
              f64.add
              local.tee 8
              f64.const 0x1.90e91a79394cap-33 (;=1.82313e-10;)
              f64.add
              local.tee 0
              f64.store
              local.get 1
              local.get 8
              local.get 0
              f64.sub
              f64.const 0x1.90e91a79394cap-33 (;=1.82313e-10;)
              f64.add
              f64.store offset=8
              i32.const -3
              local.set 2
              br 4 (;@1;)
            end
            local.get 3
            i32.const 1075388923
            i32.eq
            br_if 1 (;@3;)
            local.get 12
            i64.const 0
            i64.ge_s
            if  ;; label = @5
              local.get 1
              local.get 0
              f64.const -0x1.921fb544p+2 (;=-6.28319;)
              f64.add
              local.tee 8
              f64.const -0x1.0b4611a626331p-32 (;=-2.43084e-10;)
              f64.add
              local.tee 0
              f64.store
              local.get 1
              local.get 8
              local.get 0
              f64.sub
              f64.const -0x1.0b4611a626331p-32 (;=-2.43084e-10;)
              f64.add
              f64.store offset=8
              i32.const 4
              local.set 2
              br 4 (;@1;)
            end
            local.get 1
            local.get 0
            f64.const 0x1.921fb544p+2 (;=6.28319;)
            f64.add
            local.tee 8
            f64.const 0x1.0b4611a626331p-32 (;=2.43084e-10;)
            f64.add
            local.tee 0
            f64.store
            local.get 1
            local.get 8
            local.get 0
            f64.sub
            f64.const 0x1.0b4611a626331p-32 (;=2.43084e-10;)
            f64.add
            f64.store offset=8
            i32.const -4
            local.set 2
            br 3 (;@1;)
          end
          local.get 3
          i32.const 1094263290
          i32.gt_u
          br_if 1 (;@2;)
        end
        local.get 0
        f64.const 0x1.45f306dc9c883p-1 (;=0.63662;)
        f64.mul
        f64.const 0x1.8p+52 (;=6.7554e+15;)
        f64.add
        f64.const -0x1.8p+52 (;=-6.7554e+15;)
        f64.add
        local.tee 9
        i32.trunc_sat_f64_s
        local.set 2
        block  ;; label = @3
          local.get 0
          local.get 9
          f64.const -0x1.921fb544p+0 (;=-1.5708;)
          f64.mul
          f64.add
          local.tee 10
          local.get 9
          f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
          f64.mul
          local.tee 11
          f64.sub
          local.tee 8
          f64.const -0x1.921fb54442d18p-1 (;=-0.785398;)
          f64.lt
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.sub
            local.set 2
            local.get 9
            f64.const -0x1p+0 (;=-1;)
            f64.add
            local.tee 9
            f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
            f64.mul
            local.set 11
            local.get 0
            local.get 9
            f64.const -0x1.921fb544p+0 (;=-1.5708;)
            f64.mul
            f64.add
            local.set 10
            br 1 (;@3;)
          end
          local.get 8
          f64.const 0x1.921fb54442d18p-1 (;=0.785398;)
          f64.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 9
          f64.const 0x1p+0 (;=1;)
          f64.add
          local.tee 9
          f64.const 0x1.0b4611a626331p-34 (;=6.0771e-11;)
          f64.mul
          local.set 11
          local.get 0
          local.get 9
          f64.const -0x1.921fb544p+0 (;=-1.5708;)
          f64.mul
          f64.add
          local.set 10
        end
        local.get 1
        local.get 10
        local.get 11
        f64.sub
        local.tee 0
        f64.store
        block  ;; label = @3
          local.get 3
          i32.const 20
          i32.shr_u
          local.tee 5
          local.get 0
          i64.reinterpret_f64
          i64.const 52
          i64.shr_u
          i32.wrap_i64
          i32.const 2047
          i32.and
          i32.sub
          i32.const 17
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          local.get 10
          local.get 9
          f64.const 0x1.0b4611a6p-34 (;=6.0771e-11;)
          f64.mul
          local.tee 0
          f64.sub
          local.tee 8
          local.get 9
          f64.const 0x1.3198a2e037073p-69 (;=2.02227e-21;)
          f64.mul
          local.get 10
          local.get 8
          f64.sub
          local.get 0
          f64.sub
          f64.sub
          local.tee 11
          f64.sub
          local.tee 0
          f64.store
          local.get 5
          local.get 0
          i64.reinterpret_f64
          i64.const 52
          i64.shr_u
          i32.wrap_i64
          i32.const 2047
          i32.and
          i32.sub
          i32.const 50
          i32.lt_s
          if  ;; label = @4
            local.get 8
            local.set 10
            br 1 (;@3;)
          end
          local.get 1
          local.get 8
          local.get 9
          f64.const 0x1.3198a2ep-69 (;=2.02227e-21;)
          f64.mul
          local.tee 0
          f64.sub
          local.tee 10
          local.get 9
          f64.const 0x1.b839a252049c1p-104 (;=8.47843e-32;)
          f64.mul
          local.get 8
          local.get 10
          f64.sub
          local.get 0
          f64.sub
          f64.sub
          local.tee 11
          f64.sub
          local.tee 0
          f64.store
        end
        local.get 1
        local.get 10
        local.get 0
        f64.sub
        local.get 11
        f64.sub
        f64.store offset=8
        br 1 (;@1;)
      end
      local.get 3
      i32.const 2146435072
      i32.ge_u
      if  ;; label = @2
        local.get 1
        local.get 0
        local.get 0
        f64.sub
        local.tee 0
        f64.store
        local.get 1
        local.get 0
        f64.store offset=8
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 4
      i32.const 16
      i32.add
      local.tee 2
      i32.const 8
      i32.or
      local.set 7
      local.get 12
      i64.const 4503599627370495
      i64.and
      i64.const 4710765210229538816
      i64.or
      f64.reinterpret_i64
      local.set 0
      i32.const 1
      local.set 6
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.trunc_sat_f64_s
        f64.convert_i32_s
        local.tee 8
        f64.store
        local.get 0
        local.get 8
        f64.sub
        f64.const 0x1p+24 (;=1.67772e+07;)
        f64.mul
        local.set 0
        local.get 6
        i32.const 0
        local.set 6
        local.get 7
        local.set 2
        br_if 0 (;@2;)
      end
      local.get 4
      local.get 0
      f64.store offset=32
      i32.const 2
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.tee 5
        i32.const 1
        i32.sub
        local.set 2
        local.get 4
        i32.const 16
        i32.add
        local.tee 6
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        f64.load
        f64.const 0x0p+0 (;=0;)
        f64.eq
        br_if 0 (;@2;)
      end
      local.get 6
      local.get 4
      local.get 3
      i32.const 20
      i32.shr_u
      i32.const 1046
      i32.sub
      local.get 5
      i32.const 1
      i32.add
      i32.const 1
      call $fn_6019
      local.set 2
      local.get 4
      f64.load
      local.set 0
      local.get 12
      i64.const 0
      i64.lt_s
      if  ;; label = @2
        local.get 1
        local.get 0
        f64.neg
        f64.store
        local.get 1
        local.get 4
        f64.load offset=8
        f64.neg
        f64.store offset=8
        i32.const 0
        local.get 2
        i32.sub
        local.set 2
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      f64.store
      local.get 1
      local.get 4
      f64.load offset=8
      f64.store offset=8
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0
    local.get 2)
  ;; Function 3665
  (func $fn_3665 (type 53) (param f64) (result f64)
    (local f64 f64 f64 i32 i32 i64)
    local.get 0
    i64.reinterpret_f64
    local.tee 6
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 2147483647
    i32.and
    local.tee 4
    i32.const 1141899264
    i32.ge_u
    if  ;; label = @1
      local.get 0
      f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
      local.get 0
      f64.copysign
      local.get 6
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.gt_u
      select
      return
    end
    block  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 4
        i32.const 1071382527
        i32.le_u
        if  ;; label = @3
          i32.const -1
          local.get 4
          i32.const 1044381696
          i32.ge_u
          br_if 1 (;@2;)
          drop
          br 2 (;@1;)
        end
        local.get 0
        f64.abs
        local.set 0
        local.get 4
        i32.const 1072889855
        i32.le_u
        if  ;; label = @3
          local.get 4
          i32.const 1072037887
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 0
            f64.add
            f64.const -0x1p+0 (;=-1;)
            f64.add
            local.get 0
            f64.const 0x1p+1 (;=2;)
            f64.add
            f64.div
            local.set 0
            i32.const 0
            br 2 (;@2;)
          end
          local.get 0
          f64.const -0x1p+0 (;=-1;)
          f64.add
          local.get 0
          f64.const 0x1p+0 (;=1;)
          f64.add
          f64.div
          local.set 0
          i32.const 1
          br 1 (;@2;)
        end
        local.get 4
        i32.const 1073971199
        i32.le_u
        if  ;; label = @3
          local.get 0
          f64.const -0x1.8p+0 (;=-1.5;)
          f64.add
          local.get 0
          f64.const 0x1.8p+0 (;=1.5;)
          f64.mul
          f64.const 0x1p+0 (;=1;)
          f64.add
          f64.div
          local.set 0
          i32.const 2
          br 1 (;@2;)
        end
        f64.const -0x1p+0 (;=-1;)
        local.get 0
        f64.div
        local.set 0
        i32.const 3
      end
      local.get 0
      local.get 0
      f64.mul
      local.tee 2
      local.get 2
      f64.mul
      local.tee 1
      local.get 1
      local.get 1
      local.get 1
      local.get 1
      f64.const -0x1.2b4442c6a6c2fp-5 (;=-0.0365316;)
      f64.mul
      f64.const -0x1.dde2d52defd9ap-5 (;=-0.0583357;)
      f64.add
      f64.mul
      f64.const -0x1.3b0f2af749a6dp-4 (;=-0.0769188;)
      f64.add
      f64.mul
      f64.const -0x1.c71c6fe231671p-4 (;=-0.111111;)
      f64.add
      f64.mul
      f64.const -0x1.999999998ebc4p-3 (;=-0.2;)
      f64.add
      f64.mul
      local.set 3
      local.get 2
      local.get 1
      local.get 1
      local.get 1
      local.get 1
      local.get 1
      f64.const 0x1.0ad3ae322da11p-6 (;=0.0162858;)
      f64.mul
      f64.const 0x1.97b4b24760debp-5 (;=0.0497688;)
      f64.add
      f64.mul
      f64.const 0x1.10d66a0d03d51p-4 (;=0.0666107;)
      f64.add
      f64.mul
      f64.const 0x1.745cdc54c206ep-4 (;=0.0909089;)
      f64.add
      f64.mul
      f64.const 0x1.24924920083ffp-3 (;=0.142857;)
      f64.add
      f64.mul
      f64.const 0x1.555555555550dp-2 (;=0.333333;)
      f64.add
      f64.mul
      local.set 1
      local.get 4
      i32.const 1071382527
      i32.le_u
      if  ;; label = @2
        local.get 0
        local.get 0
        local.get 3
        local.get 1
        f64.add
        f64.mul
        f64.sub
        return
      end
      i32.const 3
      i32.shl
      local.tee 4
      f64.load offset=893616
      local.get 0
      local.get 3
      local.get 1
      f64.add
      f64.mul
      local.get 4
      f64.load offset=893648
      f64.sub
      local.get 0
      f64.sub
      f64.sub
      local.tee 0
      f64.neg
      local.get 0
      local.get 6
      i64.const 0
      i64.lt_s
      select
      local.set 0
    end
    local.get 0)
  ;; Function 3666
  ;; Public source: log1p | match: close
  (func $fn_3666 (type 53) (param f64) (result f64)
    (local f64 f64 f64 i64 i32 i32)
    block  ;; label = @1
      block (result f64)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i64.reinterpret_f64
            local.tee 4
            i64.const 4601133429810003967
            i64.le_s
            if  ;; label = @5
              local.get 4
              i64.const -4616189618054758400
              i64.ge_u
              if  ;; label = @6
                f64.const -inf (;=-inf;)
                local.get 0
                f64.const -0x1p+0 (;=-1;)
                f64.eq
                br_if 4 (;@2;)
                drop
                local.get 0
                local.get 0
                f64.sub
                f64.const 0x0p+0 (;=0;)
                f64.div
                return
              end
              local.get 4
              i64.const 31
              i64.shr_u
              i32.wrap_i64
              i32.const 2034237440
              i32.lt_u
              br_if 4 (;@1;)
              local.get 4
              i64.const -4624424114038243328
              i64.ge_u
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 4
            i64.const 9218868437227405311
            i64.gt_u
            br_if 3 (;@1;)
          end
          local.get 0
          f64.const 0x1p+0 (;=1;)
          f64.add
          local.tee 1
          i64.reinterpret_f64
          local.tee 4
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          i32.const 614242
          i32.add
          local.tee 5
          i32.const 20
          i32.shr_u
          i32.const 1023
          i32.sub
          local.get 5
          i32.const 1129316351
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 1
            f64.sub
            f64.const 0x1p+0 (;=1;)
            f64.add
            local.get 0
            local.get 1
            f64.const -0x1p+0 (;=-1;)
            f64.add
            f64.sub
            local.get 5
            i32.const 1074790399
            i32.gt_u
            select
            local.get 1
            f64.div
            local.set 2
          end
          local.get 4
          i64.const 4294967295
          i64.and
          local.get 5
          i32.const 1048575
          i32.and
          i32.const 1072079006
          i32.add
          i64.extend_i32_u
          i64.const 32
          i64.shl
          i64.or
          f64.reinterpret_i64
          f64.const -0x1p+0 (;=-1;)
          f64.add
          local.set 0
          f64.convert_i32_s
          local.tee 1
          f64.const 0x1.a39ef35793c76p-33 (;=1.90821e-10;)
          f64.mul
          local.get 2
          f64.add
          local.set 2
        end
        local.get 1
        f64.const 0x1.62e42feep-1 (;=0.693147;)
        f64.mul
        local.get 0
        local.get 0
        local.get 0
        f64.const 0x1p+1 (;=2;)
        f64.add
        f64.div
        local.tee 1
        local.get 0
        local.get 0
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        f64.mul
        local.tee 3
        local.get 1
        local.get 1
        f64.mul
        local.tee 1
        local.get 1
        f64.mul
        local.tee 0
        local.get 0
        local.get 0
        f64.const 0x1.39a09d078c69fp-3 (;=0.153138;)
        f64.mul
        f64.const 0x1.c71c51d8e78afp-3 (;=0.222222;)
        f64.add
        f64.mul
        f64.const 0x1.999999997fa04p-2 (;=0.4;)
        f64.add
        f64.mul
        local.get 1
        local.get 0
        local.get 0
        local.get 0
        f64.const 0x1.2f112df3e5244p-3 (;=0.147982;)
        f64.mul
        f64.const 0x1.7466496cb03dep-3 (;=0.181836;)
        f64.add
        f64.mul
        f64.const 0x1.2492494229359p-2 (;=0.285714;)
        f64.add
        f64.mul
        f64.const 0x1.5555555555593p-1 (;=0.666667;)
        f64.add
        f64.mul
        f64.add
        f64.add
        f64.mul
        local.get 2
        f64.add
        local.get 3
        f64.sub
        f64.add
        f64.add
      end
      return
    end
    local.get 0)
  ;; Function 3667
  ;; Public source: acos | match: exact
  (func $fn_3667 (type 53) (param f64) (result f64)
    (local f64 i64 i32)
    local.get 0
    i64.reinterpret_f64
    local.tee 2
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 2147483647
    i32.and
    local.tee 3
    i32.const 1072693248
    i32.ge_u
    if  ;; label = @1
      local.get 2
      i32.wrap_i64
      local.get 3
      i32.const 1072693248
      i32.sub
      i32.or
      i32.eqz
      if  ;; label = @2
        f64.const 0x0p+0 (;=0;)
        f64.const 0x1.921fb54442d18p+1 (;=3.14159;)
        local.get 2
        i64.const 0
        i64.ge_s
        select
        return
      end
      f64.const 0x0p+0 (;=0;)
      local.get 0
      local.get 0
      f64.sub
      f64.div
      return
    end
    block (result f64)  ;; label = @1
      local.get 3
      i32.const 1071644671
      i32.le_u
      if  ;; label = @2
        f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
        local.get 3
        i32.const 1012924417
        i32.lt_u
        br_if 1 (;@1;)
        drop
        f64.const 0x1.1a62633145c07p-54 (;=6.12323e-17;)
        local.get 0
        local.get 0
        local.get 0
        f64.mul
        call $fn_2156
        f64.mul
        f64.sub
        local.get 0
        f64.sub
        f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
        f64.add
        return
      end
      local.get 2
      i64.const 0
      i64.lt_s
      if  ;; label = @2
        f64.const 0x1.921fb54442d18p+0 (;=1.5708;)
        local.get 0
        f64.const 0x1p+0 (;=1;)
        f64.add
        f64.const 0x1p-1 (;=0.5;)
        f64.mul
        local.tee 0
        f64.sqrt
        local.tee 1
        local.get 1
        local.get 0
        call $fn_2156
        f64.mul
        f64.const -0x1.1a62633145c07p-54 (;=-6.12323e-17;)
        f64.add
        f64.add
        f64.sub
        local.tee 0
        local.get 0
        f64.add
        return
      end
      f64.const 0x1p+0 (;=1;)
      local.get 0
      f64.sub
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      local.tee 0
      f64.sqrt
      local.tee 1
      local.get 0
      call $fn_2156
      f64.mul
      local.get 0
      local.get 1
      i64.reinterpret_f64
      i64.const -4294967296
      i64.and
      f64.reinterpret_i64
      local.tee 0
      local.get 0
      f64.mul
      f64.sub
      local.get 1
      local.get 0
      f64.add
      f64.div
      f64.add
      local.get 0
      f64.add
      local.tee 0
      local.get 0
      f64.add
    end)
  ;; Function 3668
  ;; Direct callers in the API: pencil_surface_make_compatible_surface, pencil_surface_make_raster, pencil_surface_make_render_target
  (func $fn_3668 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;) 4 (;@3;) 5 (;@2;)
                end
                local.get 6
                i32.const 12
                i32.add
                call $fn_414
                br 5 (;@1;)
              end
              local.get 6
              i32.const 12
              i32.add
              call $fn_909
              br 4 (;@1;)
            end
            local.get 6
            i32.const 12
            i32.add
            i32.const 893504
            i32.const 893532
            call $fn_509
            br 3 (;@1;)
          end
          local.get 6
          i32.const 12
          i32.add
          i32.const 893504
          i32.const 893568
          call $fn_509
          br 2 (;@1;)
        end
        local.get 6
        i32.const 0
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 6
      i32.const 12
      i32.add
      call $fn_414
    end
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 6
    i32.const 12
    i32.add
    call $fn_752
    block  ;; label = @1
      local.get 6
      i32.load offset=12
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      local.tee 1
      i32.const 1
      i32.sub
      i32.store
      local.get 1
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store
      local.get 0
      call $free
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3669
  ;; Direct call path from pencil_runtime_effect_make_shader
  ;; Direct callers in the API: pencil_runtime_effect_make_shader
  (func $via_runtime_effect_make_shader_3669 (type 2) (param i32 i32)
    (local i32 i64 i64)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 2
      i32.const 1073741824
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 2
          i32.shl
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.get 0
          i32.load
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load
          call $free_if_nonzero_208
        end
        local.get 1
        i64.load align=4
        local.tee 4
        i64.const 34
        i64.shr_u
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.wrap_i64
            local.tee 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.eqz
              br_if 1 (;@4;)
              call $fn_631
              unreachable
            end
            local.get 3
            i64.const 1073741823
            i64.ne
            br_if 1 (;@3;)
            call $fn_613
            unreachable
          end
          local.get 0
          i32.const 1
          i32.store offset=8
          local.get 0
          local.get 1
          i32.store
          call $fn_6024
          unreachable
        end
        local.get 0
        local.get 1
        i32.store
        local.get 0
        local.get 3
        i32.wrap_i64
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=8
        return
      end
      call $fn_6023
      unreachable
    end
    call $fn_1062
    unreachable)
  ;; Function 3670
  ;; Direct call path from pencil_paragraph_get_line_metric_at
  ;; Direct callers in the API: pencil_paragraph_get_line_metric_at
  (func $via_paragraph_get_line_metric_at_3670 (type 0) (param i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load
      call $via_paragraph_get_line_metric_at_3670
      local.get 0
      i32.load offset=4
      call $via_paragraph_get_line_metric_at_3670
      local.get 0
      call $free
    end)
  ;; Function 3671
  ;; Public source: __trunctfdf2 | match: likely
  (func $fn_3671 (type 211) (param i64 i64) (result f64)
    (local i64 i64 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i64.const 281474976710655
    i64.and
    local.set 2
    block (result i64)  ;; label = @1
      local.get 1
      i64.const 48
      i64.shr_u
      i64.const 32767
      i64.and
      local.tee 3
      i32.wrap_i64
      local.tee 4
      i32.const 15361
      i32.sub
      i32.const 2045
      i32.le_u
      if  ;; label = @2
        local.get 2
        i64.const 4
        i64.shl
        local.get 0
        i64.const 60
        i64.shr_u
        i64.or
        local.set 2
        local.get 4
        i32.const 15360
        i32.sub
        i64.extend_i32_u
        local.set 3
        block  ;; label = @3
          local.get 0
          i64.const 1152921504606846975
          i64.and
          local.tee 0
          i64.const 576460752303423489
          i64.ge_u
          if  ;; label = @4
            local.get 2
            i64.const 1
            i64.add
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          i64.const 576460752303423488
          i64.ne
          br_if 0 (;@3;)
          local.get 2
          i64.const 1
          i64.and
          local.get 2
          i64.add
          local.set 2
        end
        i64.const 0
        local.get 2
        local.get 2
        i64.const 4503599627370495
        i64.gt_u
        local.tee 4
        select
        local.set 0
        local.get 4
        i64.extend_i32_u
        local.get 3
        i64.add
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 0
        local.get 2
        i64.or
        i64.eqz
        br_if 0 (;@2;)
        local.get 3
        i64.const 32767
        i64.ne
        br_if 0 (;@2;)
        local.get 2
        i64.const 4
        i64.shl
        local.get 0
        i64.const 60
        i64.shr_u
        i64.or
        i64.const 2251799813685248
        i64.or
        local.set 0
        i64.const 2047
        br 1 (;@1;)
      end
      local.get 4
      i32.const 17406
      i32.gt_u
      if  ;; label = @2
        i64.const 0
        local.set 0
        i64.const 2047
        br 1 (;@1;)
      end
      i32.const 15360
      i32.const 15361
      local.get 3
      i64.eqz
      local.tee 6
      select
      local.tee 8
      local.get 4
      i32.sub
      local.tee 7
      i32.const 112
      i32.gt_s
      if  ;; label = @2
        i64.const 0
        local.set 0
        i64.const 0
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i64.const 281474976710656
      i64.or
      local.get 6
      select
      local.set 2
      i32.const 0
      local.set 6
      local.get 4
      local.get 8
      i32.ne
      if  ;; label = @2
        local.get 5
        i32.const 16
        i32.add
        local.get 0
        local.get 2
        i32.const 128
        local.get 7
        i32.sub
        call $fn_739
        local.get 5
        i64.load offset=16
        local.get 5
        i64.load offset=24
        i64.or
        i64.const 0
        i64.ne
        local.set 6
      end
      local.get 5
      local.get 0
      local.get 2
      local.get 7
      call $fn_1578
      local.get 5
      i64.load offset=8
      i64.const 4
      i64.shl
      local.get 5
      i64.load
      local.tee 2
      i64.const 60
      i64.shr_u
      i64.or
      local.set 0
      block  ;; label = @2
        local.get 6
        i64.extend_i32_u
        local.get 2
        i64.const 1152921504606846975
        i64.and
        i64.or
        local.tee 2
        i64.const 576460752303423489
        i64.ge_u
        if  ;; label = @3
          local.get 0
          i64.const 1
          i64.add
          local.set 0
          br 1 (;@2;)
        end
        local.get 2
        i64.const 576460752303423488
        i64.ne
        br_if 0 (;@2;)
        local.get 0
        i64.const 1
        i64.and
        local.get 0
        i64.add
        local.set 0
      end
      local.get 0
      i64.const 4503599627370496
      i64.xor
      local.get 0
      local.get 0
      i64.const 4503599627370495
      i64.gt_u
      local.tee 4
      select
      local.set 0
      local.get 4
      i64.extend_i32_u
    end
    local.set 2
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 1
    i64.const -9223372036854775808
    i64.and
    local.get 2
    i64.const 52
    i64.shl
    i64.or
    local.get 0
    i64.or
    f64.reinterpret_i64)
  ;; Function 3672
  ;; Public source: __subtf3 | match: exact
  (func $fn_3672 (type 73) (param i32 i64 i64 i64 i64)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    i64.const -9223372036854775808
    i64.xor
    call $fn_836
    local.get 5
    i64.load
    local.set 1
    local.get 0
    local.get 5
    i64.load offset=8
    i64.store offset=8
    local.get 0
    local.get 1
    i64.store
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3673
  ;; Public source: __towrite | match: exact
  (func $fn_3673 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    local.get 0
    i32.load offset=72
    local.tee 1
    i32.const 1
    i32.sub
    local.get 1
    i32.or
    i32.store offset=72
    local.get 0
    i32.load
    local.tee 1
    i32.const 8
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 32
      i32.or
      i32.store
      i32.const -1
      return
    end
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    local.get 0
    i32.load offset=44
    local.tee 1
    i32.store offset=28
    local.get 0
    local.get 1
    i32.store offset=20
    local.get 0
    local.get 1
    local.get 0
    i32.load offset=48
    i32.add
    i32.store offset=16
    i32.const 0)
  ;; Function 3674
  (func $fn_3674 (type 53) (param f64) (result f64)
    (local i32 i32 f64 f64 f64 i64 i64)
    block (result f64)  ;; label = @1
      local.get 0
      i64.reinterpret_f64
      i64.const 52
      i64.shr_u
      i32.wrap_i64
      i32.const 2047
      i32.and
      local.tee 1
      i32.const 969
      i32.sub
      i32.const 63
      i32.ge_u
      if  ;; label = @2
        local.get 1
        i32.const 969
        i32.lt_u
        if  ;; label = @3
          local.get 0
          f64.const 0x1p+0 (;=1;)
          f64.add
          return
        end
        local.get 0
        i64.reinterpret_f64
        local.set 6
        block  ;; label = @3
          local.get 1
          i32.const 1033
          i32.lt_u
          br_if 0 (;@3;)
          f64.const 0x0p+0 (;=0;)
          local.get 6
          i64.const -4503599627370496
          i64.eq
          br_if 2 (;@1;)
          drop
          local.get 1
          i32.const 2047
          i32.ge_u
          if  ;; label = @4
            local.get 0
            f64.const 0x1p+0 (;=1;)
            f64.add
            return
          end
          local.get 6
          i64.const 0
          i64.ge_s
          if  ;; label = @4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 1
            f64.const 0x1p+769 (;=3.10504e+231;)
            f64.store offset=8
            local.get 1
            f64.load offset=8
            f64.const 0x1p+769 (;=3.10504e+231;)
            f64.mul
            return
          end
          local.get 6
          i64.const -4570929321408987136
          i64.lt_u
          br_if 0 (;@3;)
          global.get 0
          i32.const 16
          i32.sub
          local.tee 1
          f64.const 0x1p-767 (;=1.28823e-231;)
          f64.store offset=8
          local.get 1
          f64.load offset=8
          f64.const 0x1p-767 (;=1.28823e-231;)
          f64.mul
          return
        end
        local.get 1
        i32.const 0
        local.get 6
        i64.const 1
        i64.shl
        i64.const -9143996093422370816
        i64.le_u
        select
        local.set 1
      end
      local.get 0
      local.get 0
      i32.const 879648
      f64.load
      local.tee 0
      f64.add
      local.tee 4
      local.get 0
      f64.sub
      f64.sub
      local.tee 0
      local.get 0
      f64.mul
      local.tee 3
      local.get 3
      f64.mul
      local.get 0
      i32.const 879688
      f64.load
      f64.mul
      i32.const 879680
      f64.load
      f64.add
      f64.mul
      local.get 3
      local.get 0
      i32.const 879672
      f64.load
      f64.mul
      i32.const 879664
      f64.load
      f64.add
      f64.mul
      local.get 0
      i32.const 879656
      f64.load
      f64.mul
      local.get 4
      i64.reinterpret_f64
      local.tee 7
      i32.wrap_i64
      i32.const 4
      i32.shl
      i32.const 2032
      i32.and
      local.tee 2
      f64.load offset=879696
      f64.add
      f64.add
      f64.add
      local.set 0
      local.get 2
      i64.load offset=879704
      local.get 7
      i64.const 45
      i64.shl
      i64.add
      local.set 6
      local.get 1
      i32.eqz
      if  ;; label = @2
        block (result f64)  ;; label = @3
          local.get 7
          i64.const 2147483648
          i64.and
          i64.eqz
          if  ;; label = @4
            local.get 6
            i64.const 4503599627370496
            i64.sub
            f64.reinterpret_i64
            local.tee 3
            local.get 0
            f64.mul
            local.get 3
            f64.add
            local.tee 0
            local.get 0
            f64.add
            br 1 (;@3;)
          end
          local.get 6
          i64.const 4602678819172646912
          i64.add
          f64.reinterpret_i64
          local.tee 3
          local.get 0
          f64.mul
          local.tee 4
          local.get 3
          f64.add
          local.tee 0
          f64.const 0x1p+0 (;=1;)
          f64.lt
          if (result f64)  ;; label = @4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 1
            local.get 1
            i64.const 4503599627370496
            i64.store offset=8
            local.get 1
            f64.load offset=8
            f64.const 0x1p-1022 (;=2.22507e-308;)
            f64.mul
            f64.store offset=8
            f64.const 0x0p+0 (;=0;)
            local.get 0
            f64.const 0x1p+0 (;=1;)
            f64.add
            local.tee 5
            local.get 4
            local.get 3
            local.get 0
            f64.sub
            f64.add
            local.get 0
            f64.const 0x1p+0 (;=1;)
            local.get 5
            f64.sub
            f64.add
            f64.add
            f64.add
            f64.const -0x1p+0 (;=-1;)
            f64.add
            local.tee 0
            local.get 0
            f64.const 0x0p+0 (;=0;)
            f64.eq
            select
          else
            local.get 0
          end
          f64.const 0x1p-1022 (;=2.22507e-308;)
          f64.mul
        end
        return
      end
      local.get 6
      f64.reinterpret_i64
      local.tee 3
      local.get 0
      f64.mul
      local.get 3
      f64.add
    end)
  ;; Function 3675
  (func $fn_3675 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=72
      local.tee 4
      i32.load offset=84
      i32.load offset=168
      local.tee 3
      i32.const 512
      i32.and
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=476
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=4
          local.tee 4
          i32.const 1532
          i32.add
          i32.const 1
          local.get 9
          i32.const 12
          i32.add
          local.get 4
          i32.load offset=1528
          call_indirect (type 4)
          local.get 1
          i32.load offset=72
          i32.load offset=84
          i32.load offset=48
          local.set 3
          i32.const 476
          call $allocate_or_abort_207
          local.tee 4
          local.get 9
          i32.load offset=12
          i32.store
          local.get 4
          i32.const 0
          i32.store8 offset=469
          local.get 4
          i64.const 137438953472
          i64.store offset=456 align=4
          local.get 4
          local.get 4
          i32.const 4
          i32.add
          i32.store offset=452
          local.get 4
          i32.const 452
          i32.add
          local.get 3
          call $via_make_webgl_gr_context_3682
          block  ;; label = @4
            local.get 4
            i32.load offset=456
            local.tee 6
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=452
            local.set 8
            local.get 6
            i32.const 4
            i32.ge_u
            if  ;; label = @5
              local.get 6
              i32.const 2147483644
              i32.and
              local.set 10
              loop  ;; label = @6
                local.get 8
                local.get 5
                i32.const 28
                i32.mul
                i32.add
                local.tee 3
                i32.const 0
                i32.store
                local.get 3
                i64.const 4294967295
                i64.store offset=24 align=4
                local.get 3
                i32.const 0
                i32.store8 offset=4
                local.get 3
                i64.const 4294967295
                i64.store offset=52 align=4
                local.get 3
                i32.const 0
                i32.store8 offset=32
                local.get 3
                i32.const -1
                i32.store offset=108
                local.get 3
                i64.const 4294967295
                i64.store offset=80 align=4
                local.get 3
                i32.const 0
                i32.store8 offset=60
                local.get 3
                i32.const 0
                i32.store8 offset=88
                local.get 5
                i32.const 4
                i32.add
                local.set 5
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 10
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 6
            i32.const 3
            i32.and
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 7
            loop  ;; label = @5
              local.get 8
              local.get 5
              i32.const 28
              i32.mul
              i32.add
              local.tee 3
              i32.const -1
              i32.store offset=24
              local.get 3
              i32.const 0
              i32.store
              local.get 3
              i32.const 0
              i32.store8 offset=4
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 7
              i32.const 1
              i32.add
              local.tee 7
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 4
          i32.const 0
          i32.store offset=472
          local.get 4
          i32.const 0
          i32.store8 offset=469
          local.get 0
          i32.load offset=476
          local.set 3
          local.get 0
          local.get 4
          i32.store offset=476
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.load8_u offset=460
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 3
            i32.load offset=452
            call $free_if_nonzero_208
          end
          local.get 3
          call $free
        end
        local.get 0
        i32.load offset=476
        local.set 0
        local.get 2
        if  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 0
            local.get 0
            i32.load
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            drop
            block  ;; label = @5
              local.get 1
              i32.load offset=72
              local.tee 3
              i32.load offset=84
              i32.load8_u offset=168
              i32.const 8
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load8_u offset=188
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 4
                local.get 1
                i32.load offset=184
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 3
              i32.load offset=4
              local.tee 3
              i32.const 252
              i32.add
              local.get 4
              local.get 3
              i32.load offset=248
              call_indirect (type 2)
              local.get 1
              local.get 4
              i32.store offset=184
              local.get 1
              i32.const 1
              i32.store8 offset=188
            end
            local.get 0
            i32.const 4
            i32.add
            local.set 4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=20
            call_indirect (type 1)
            if  ;; label = @5
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 0
              i32.const 112
              i32.add
              i32.const 34963
              i32.const 0
              local.get 0
              i32.load offset=108
              call_indirect (type 4)
              local.get 4
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=472
            local.get 2
            i32.const 16
            i32.sub
            local.tee 3
            i32.load
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 1
              i32.const 112
              i32.add
              i32.const 34963
              local.get 2
              i32.load offset=24
              local.get 1
              i32.load offset=108
              call_indirect (type 4)
              local.get 0
              local.get 3
              i32.load
              i32.store offset=472
            end
            local.get 4
          end
          local.set 4
          br 2 (;@1;)
        end
        local.get 0
        i32.load
        local.tee 2
        if (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=72
            local.tee 4
            i32.load offset=84
            i32.load8_u offset=168
            i32.const 8
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load8_u offset=188
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              local.get 1
              i32.load offset=184
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 4
            i32.load offset=4
            local.tee 4
            i32.const 252
            i32.add
            local.get 2
            local.get 4
            i32.load offset=248
            call_indirect (type 2)
            local.get 1
            local.get 2
            i32.store offset=184
            local.get 1
            i32.const 1
            i32.store8 offset=188
          end
          local.get 0
          i32.const 4
          i32.add
        else
          i32.const 0
        end
        local.set 4
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 1
          i32.const 1
          local.get 2
          call $fn_1065
          drop
          br 1 (;@2;)
        end
        local.get 3
        i32.const 8
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load8_u offset=4
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 0
          i32.load
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 4
        i32.load offset=4
        local.tee 2
        i32.const 252
        i32.add
        i32.const 0
        local.get 2
        i32.load offset=248
        call_indirect (type 2)
        local.get 0
        i32.const 0
        i32.store
        local.get 0
        i32.const 1
        i32.store8 offset=4
      end
      local.get 0
      i32.const 8
      i32.add
      local.set 4
      local.get 1
      i32.load offset=72
      i32.load offset=84
      i32.load offset=48
      local.tee 1
      local.get 0
      i32.load offset=460
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.const 456
      i32.add
      local.get 1
      call $via_make_webgl_gr_context_3682
      block  ;; label = @2
        local.get 0
        i32.load offset=460
        local.tee 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=456
        local.set 5
        i32.const 0
        local.set 2
        local.get 3
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const 2147483644
          i32.and
          local.set 7
          loop  ;; label = @4
            local.get 5
            local.get 2
            i32.const 28
            i32.mul
            i32.add
            local.tee 1
            i32.const 0
            i32.store
            local.get 1
            i64.const 4294967295
            i64.store offset=24 align=4
            local.get 1
            i32.const 0
            i32.store8 offset=4
            local.get 1
            i64.const 4294967295
            i64.store offset=52 align=4
            local.get 1
            i32.const 0
            i32.store8 offset=32
            local.get 1
            i32.const -1
            i32.store offset=108
            local.get 1
            i64.const 4294967295
            i64.store offset=80 align=4
            local.get 1
            i32.const 0
            i32.store8 offset=60
            local.get 1
            i32.const 0
            i32.store8 offset=88
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 6
            i32.const 4
            i32.add
            local.tee 6
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 3
        i32.and
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 5
          local.get 2
          i32.const 28
          i32.mul
          i32.add
          local.tee 1
          i32.const -1
          i32.store offset=24
          local.get 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 0
          i32.store8 offset=4
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store8 offset=473
    end
    local.get 9
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 3676
  (func $fn_3676 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        local.get 3
        i32.load
        i32.load offset=48
        call_indirect (type 1)
        local.tee 18
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 6
          br 1 (;@2;)
        end
        local.get 8
        i64.const 4294967296
        i64.store offset=72 align=4
        local.get 8
        local.get 6
        i32.store offset=68
        i32.const 0
        local.set 6
        local.get 8
        i32.const 0
        i32.store16 offset=64
        local.get 8
        local.get 8
        v128.load offset=64 align=4
        v128.store offset=16 align=8
        local.get 0
        i32.const 0
        local.get 8
        i32.const 16
        i32.add
        local.get 18
        call $fn_2158
        block  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=56
          call_indirect (type 1)
          local.tee 10
          if  ;; label = @4
            local.get 0
            local.get 10
            local.get 2
            call $fn_1826
            br 1 (;@3;)
          end
          local.get 3
          local.get 3
          i32.load
          i32.load offset=48
          call_indirect (type 1)
          local.set 2
          local.get 0
          i32.load offset=72
          i32.load offset=84
          local.get 2
          i32.load offset=24
          call $fn_2724
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          local.get 1
          i32.const 0
          i32.const 36160
          i32.const 1
          call $fn_1582
          local.get 0
          i32.const 0
          i32.store offset=808
        end
        local.get 18
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 10
        local.tee 2
        i32.const 3
        i32.ge_u
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 0
          local.get 2
          i32.const 4
          i32.shl
          i32.add
          local.tee 16
          i32.load offset=848
          br_if 0 (;@3;)
          block (result i32)  ;; label = @4
            global.get 0
            i32.const 352
            i32.sub
            local.tee 7
            global.set 0
            block  ;; label = @5
              local.get 10
              i32.const 3
              i32.lt_u
              if  ;; label = @6
                local.get 0
                i32.load offset=8
                i32.load offset=12
                local.set 14
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=896
                    br_if 0 (;@8;)
                    local.get 7
                    i32.const 128
                    i32.add
                    local.get 0
                    i32.const 32
                    i32.const 0
                    i32.const 1
                    call $fn_3683
                    local.get 7
                    i32.load offset=128
                    local.set 2
                    local.get 7
                    i32.const 0
                    i32.store offset=128
                    local.get 0
                    i32.load offset=896
                    local.set 9
                    local.get 0
                    local.get 2
                    i32.store offset=896
                    local.get 9
                    if  ;; label = @9
                      local.get 9
                      i32.const -1
                      i32.atomic.rmw.add offset=4
                      i32.const 1
                      i32.eq
                      if  ;; label = @10
                        local.get 9
                        call $fn_241
                      end
                      block  ;; label = @10
                        local.get 7
                        i32.load offset=128
                        local.tee 2
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 2
                        call $fn_241
                      end
                      local.get 0
                      i32.load offset=896
                      local.set 2
                    end
                    local.get 2
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.const 0
                      i32.store offset=896
                      br 2 (;@7;)
                    end
                    local.get 2
                    i32.const 878752
                    i32.const 32
                    call $fn_1076
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=896
                    local.set 2
                    local.get 0
                    i32.const 0
                    i32.store offset=896
                    local.get 2
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 2
                    i32.const -1
                    i32.atomic.rmw.add offset=4
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 2
                    call $fn_241
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 10
                  i32.const 4
                  i32.shl
                  i32.add
                  local.tee 11
                  local.get 0
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 2
                  i32.const 652
                  i32.add
                  local.get 2
                  i32.load offset=648
                  call_indirect (type 1)
                  local.tee 2
                  i32.store offset=848
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 7
                  i32.const 128
                  i32.add
                  local.tee 2
                  i32.const 25950
                  call $fn_236
                  local.set 9
                  local.get 7
                  i64.const 2
                  i64.store offset=332 align=4
                  local.get 7
                  i32.const 21
                  i32.store8 offset=328
                  local.get 7
                  i32.const 340
                  i32.add
                  local.get 9
                  call $fn_234
                  local.get 7
                  i32.const 344
                  i32.add
                  local.tee 20
                  i32.const 1853300
                  i32.store
                  local.get 7
                  i32.const 348
                  i32.add
                  local.tee 21
                  i32.const 1853300
                  i32.store
                  local.get 9
                  call $fn_209
                  drop
                  local.get 2
                  i32.const 50014
                  call $fn_236
                  local.set 9
                  local.get 7
                  i64.const 4
                  i64.store offset=308 align=4
                  local.get 7
                  i32.const 23
                  i32.store8 offset=304
                  local.get 7
                  i32.const 316
                  i32.add
                  local.get 9
                  call $fn_234
                  local.get 7
                  i32.const 320
                  i32.add
                  local.tee 23
                  i32.const 1853300
                  i32.store
                  local.get 7
                  i32.const 324
                  i32.add
                  local.tee 24
                  i32.const 1853300
                  i32.store
                  local.get 9
                  call $fn_209
                  drop
                  local.get 2
                  i32.const 49950
                  call $fn_236
                  local.set 9
                  local.get 7
                  i64.const 4
                  i64.store offset=284 align=4
                  local.get 7
                  i32.const 23
                  i32.store8 offset=280
                  local.get 7
                  i32.const 292
                  i32.add
                  local.get 9
                  call $fn_234
                  local.get 7
                  i32.const 296
                  i32.add
                  local.tee 26
                  i32.const 1853300
                  i32.store
                  local.get 7
                  i32.const 300
                  i32.add
                  local.tee 27
                  i32.const 1853300
                  i32.store
                  local.get 9
                  call $fn_209
                  drop
                  local.get 2
                  i32.const 59240
                  call $fn_236
                  local.set 9
                  local.get 7
                  i64.const 0
                  i64.store offset=260 align=4
                  local.get 7
                  i32.const 2368803
                  local.get 10
                  i32.const 3
                  i32.shl
                  i32.const 16777208
                  i32.and
                  i32.shr_u
                  i32.store8 offset=256
                  local.get 7
                  i32.const 268
                  i32.add
                  local.get 9
                  call $fn_234
                  local.get 7
                  i32.const 272
                  i32.add
                  local.tee 29
                  i32.const 1853300
                  i32.store
                  local.get 7
                  i32.const 276
                  i32.add
                  local.tee 30
                  i32.const 1853300
                  i32.store
                  local.get 9
                  call $fn_209
                  drop
                  local.get 2
                  i32.const 63793
                  call $fn_236
                  local.set 10
                  local.get 7
                  i64.const 1
                  i64.store offset=236 align=4
                  local.get 7
                  i32.const 21
                  i32.store8 offset=232
                  local.get 7
                  i32.const 244
                  i32.add
                  local.get 10
                  call $fn_234
                  local.get 7
                  i32.const 248
                  i32.add
                  local.tee 32
                  i32.const 1853300
                  i32.store
                  local.get 7
                  i32.const 252
                  i32.add
                  local.tee 17
                  i32.const 1853300
                  i32.store
                  local.get 10
                  call $fn_209
                  drop
                  local.get 2
                  i32.const 39322
                  call $fn_236
                  local.set 2
                  local.get 7
                  i64.const 1
                  i64.store offset=212 align=4
                  local.get 7
                  i32.const 23
                  i32.store8 offset=208
                  local.get 7
                  i32.const 220
                  i32.add
                  local.get 2
                  call $fn_234
                  local.get 7
                  i32.const 224
                  i32.add
                  local.tee 34
                  i32.const 1853300
                  i32.store
                  local.get 7
                  i32.const 228
                  i32.add
                  local.tee 35
                  i32.const 1853300
                  i32.store
                  local.get 2
                  call $fn_209
                  drop
                  local.get 7
                  i32.const 204
                  i32.add
                  local.tee 10
                  i32.const 1853300
                  i32.store
                  block  ;; label = @8
                    local.get 14
                    i32.load8_u offset=18
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 14
                    i32.load offset=88
                    local.tee 2
                    if  ;; label = @9
                      local.get 7
                      local.get 2
                      i32.store offset=32
                      local.get 10
                      i32.const 118050
                      local.get 7
                      i32.const 32
                      i32.add
                      call $fn_291
                    end
                    local.get 17
                    i32.load
                    i32.load
                    i32.eqz
                    if  ;; label = @9
                      local.get 17
                      i32.const 58495
                      call $fn_382
                      br 1 (;@8;)
                    end
                    local.get 7
                    i32.const 58495
                    i32.store offset=16
                    local.get 17
                    i32.const 38166
                    local.get 7
                    i32.const 16
                    i32.add
                    call $fn_291
                  end
                  local.get 7
                  i32.const 328
                  i32.add
                  local.get 10
                  call $fn_598
                  local.get 10
                  i32.const 104767
                  call $fn_224
                  local.get 7
                  i32.const 304
                  i32.add
                  local.get 10
                  call $fn_598
                  local.get 10
                  i32.const 104767
                  call $fn_224
                  local.get 7
                  i32.const 280
                  i32.add
                  local.get 10
                  call $fn_598
                  local.get 10
                  i32.const 104767
                  call $fn_224
                  local.get 7
                  i32.const 232
                  i32.add
                  local.get 10
                  call $fn_598
                  local.get 10
                  i32.const 104767
                  call $fn_224
                  local.get 10
                  i32.const 18698
                  call $fn_224
                  local.get 7
                  i32.const 200
                  i32.add
                  local.tee 9
                  i32.const 1853300
                  i32.store
                  block  ;; label = @8
                    local.get 14
                    i32.load8_u offset=18
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 14
                    i32.load offset=88
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 2
                    i32.store
                    local.get 9
                    i32.const 118050
                    local.get 7
                    call $fn_291
                  end
                  local.get 7
                  i32.const 2
                  i32.store offset=236
                  local.get 7
                  i32.const 232
                  i32.add
                  local.get 9
                  call $fn_598
                  local.get 9
                  i32.const 104767
                  call $fn_224
                  local.get 7
                  i32.const 256
                  i32.add
                  local.get 9
                  call $fn_598
                  local.get 9
                  i32.const 104767
                  call $fn_224
                  local.get 9
                  i32.const 15258
                  i32.const 0
                  call $fn_291
                  local.get 10
                  i32.load
                  local.tee 12
                  i32.load
                  local.tee 2
                  i32.const 2147483640
                  i32.ge_u
                  br_if 2 (;@5;)
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 11
                      i32.ge_u
                      if  ;; label = @10
                        local.get 2
                        i32.const 7
                        i32.or
                        local.tee 15
                        i32.const 1
                        i32.add
                        call $allocate_or_abort_207
                        local.set 13
                        local.get 7
                        local.get 15
                        i32.const 2147483647
                        i32.sub
                        i32.store offset=196
                        local.get 7
                        local.get 13
                        i32.store offset=188
                        local.get 7
                        local.get 2
                        i32.store offset=192
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 2
                      i32.store8 offset=199
                      local.get 7
                      i32.const 188
                      i32.add
                      local.set 13
                      local.get 2
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 13
                    local.get 12
                    i32.const 8
                    i32.add
                    local.get 2
                    memory.copy
                  end
                  local.get 2
                  local.get 13
                  i32.add
                  i32.const 0
                  i32.store8
                  local.get 9
                  i32.load
                  local.tee 13
                  i32.load
                  local.tee 2
                  i32.const 2147483640
                  i32.ge_u
                  br_if 2 (;@5;)
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.const 11
                      i32.ge_u
                      if  ;; label = @10
                        local.get 2
                        i32.const 7
                        i32.or
                        local.tee 15
                        i32.const 1
                        i32.add
                        call $allocate_or_abort_207
                        local.set 12
                        local.get 7
                        local.get 15
                        i32.const 2147483647
                        i32.sub
                        i32.store offset=184
                        local.get 7
                        local.get 12
                        i32.store offset=176
                        local.get 7
                        local.get 2
                        i32.store offset=180
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 2
                      i32.store8 offset=187
                      local.get 7
                      i32.const 176
                      i32.add
                      local.set 12
                      local.get 2
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 12
                    local.get 13
                    i32.const 8
                    i32.add
                    local.get 2
                    memory.copy
                  end
                  i32.const 0
                  local.set 13
                  local.get 2
                  local.get 12
                  i32.add
                  i32.const 0
                  i32.store8
                  local.get 7
                  local.get 0
                  i32.load offset=16
                  i32.store offset=128
                  local.get 7
                  i32.const 128
                  i32.add
                  local.tee 12
                  i32.load
                  i32.load offset=8
                  i32.load offset=28
                  local.tee 2
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1835116
                    local.set 2
                  end
                  local.get 7
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=160
                  local.get 7
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=144
                  local.get 7
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=128
                  local.get 7
                  i32.const 1
                  i32.store8 offset=120
                  local.get 7
                  i32.const 0
                  i32.store offset=116
                  local.get 7
                  i64.const 281474976710706
                  i64.store offset=108 align=4
                  local.get 7
                  i32.const 1
                  i32.store8 offset=106
                  local.get 7
                  i32.const 257
                  i32.store16 offset=104
                  local.get 7
                  i64.const 0
                  i64.store offset=96
                  local.get 7
                  v128.const i32x4 0x00000000 0xffffffff 0xffffffff 0xffffffff
                  v128.store offset=80
                  local.get 7
                  i32.const 0
                  i32.store offset=76
                  local.get 14
                  local.get 7
                  i32.const 188
                  i32.add
                  i32.const 1
                  local.get 7
                  i32.const 80
                  i32.add
                  local.get 12
                  local.get 7
                  i32.const 76
                  i32.add
                  local.get 2
                  call $fn_1584
                  drop
                  local.get 0
                  i32.load offset=76
                  drop
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=72
                    local.get 11
                    i32.load offset=848
                    i32.const 35633
                    local.get 12
                    i32.const 0
                    local.get 2
                    call $fn_1585
                    local.tee 12
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=72
                      i32.load offset=4
                      local.tee 2
                      i32.const 772
                      i32.add
                      local.get 11
                      i32.load offset=848
                      local.get 2
                      i32.load offset=768
                      call_indirect (type 2)
                      local.get 11
                      i32.const 0
                      i32.store offset=848
                      br 1 (;@8;)
                    end
                    local.get 14
                    local.get 7
                    i32.const 176
                    i32.add
                    i32.const 0
                    local.get 7
                    i32.const 80
                    i32.add
                    local.get 7
                    i32.const 152
                    i32.add
                    local.tee 14
                    local.get 7
                    i32.const 76
                    i32.add
                    local.get 2
                    call $fn_1584
                    drop
                    local.get 0
                    i32.load offset=76
                    drop
                    local.get 0
                    i32.load offset=72
                    local.get 11
                    i32.load offset=848
                    i32.const 35632
                    local.get 14
                    i32.const 0
                    local.get 2
                    call $fn_1585
                    local.tee 15
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=72
                      i32.load offset=4
                      local.tee 2
                      i32.const 772
                      i32.add
                      local.get 11
                      i32.load offset=848
                      local.get 2
                      i32.load offset=768
                      call_indirect (type 2)
                      local.get 11
                      i32.const 0
                      i32.store offset=848
                      local.get 2
                      i32.const 852
                      i32.add
                      local.get 12
                      local.get 2
                      i32.load offset=848
                      call_indirect (type 2)
                      br 1 (;@8;)
                    end
                    local.get 7
                    local.get 7
                    i32.const 176
                    i32.add
                    i32.store offset=72
                    local.get 7
                    local.get 7
                    i32.const 188
                    i32.add
                    i32.store offset=68
                    local.get 0
                    i32.load offset=72
                    i32.load offset=4
                    local.tee 13
                    i32.const 2152
                    i32.add
                    local.get 11
                    i32.load offset=848
                    local.get 13
                    i32.load offset=2148
                    call_indirect (type 2)
                    local.get 0
                    local.get 11
                    i32.load offset=848
                    i32.const 0
                    local.get 2
                    local.get 7
                    i32.const 68
                    i32.add
                    local.get 7
                    i32.const 128
                    i32.add
                    call $fn_2723
                    local.set 13
                    local.get 0
                    i32.load offset=72
                    i32.load offset=4
                    local.set 2
                    local.get 11
                    i32.load offset=848
                    local.set 14
                    block  ;; label = @9
                      local.get 13
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.const 772
                        i32.add
                        local.get 14
                        local.get 2
                        i32.load offset=768
                        call_indirect (type 2)
                        local.get 11
                        i32.const 0
                        i32.store offset=848
                        br 1 (;@9;)
                      end
                      local.get 11
                      local.get 2
                      i32.const 1952
                      i32.add
                      local.get 14
                      i32.const 59240
                      local.get 2
                      i32.load offset=1948
                      call_indirect (type 5)
                      i32.store offset=852
                      local.get 11
                      local.get 0
                      i32.load offset=72
                      i32.load offset=4
                      local.tee 2
                      i32.const 1952
                      i32.add
                      local.get 11
                      i32.load offset=848
                      i32.const 49950
                      local.get 2
                      i32.load offset=1948
                      call_indirect (type 5)
                      i32.store offset=860
                      local.get 11
                      local.get 0
                      i32.load offset=72
                      i32.load offset=4
                      local.tee 2
                      i32.const 1952
                      i32.add
                      local.get 11
                      i32.load offset=848
                      i32.const 50014
                      local.get 2
                      i32.load offset=1948
                      call_indirect (type 5)
                      i32.store offset=856
                      local.get 0
                      i32.load offset=72
                      i32.load offset=4
                      local.tee 2
                      i32.const 92
                      i32.add
                      local.get 11
                      i32.load offset=848
                      i32.const 0
                      i32.const 25950
                      local.get 2
                      i32.load offset=88
                      call_indirect (type 6)
                      local.get 0
                      i32.load offset=72
                      i32.load offset=4
                      local.set 2
                    end
                    local.get 2
                    i32.const 852
                    i32.add
                    local.tee 11
                    local.get 12
                    local.get 2
                    i32.load offset=848
                    call_indirect (type 2)
                    local.get 11
                    local.get 15
                    local.get 2
                    i32.load offset=848
                    call_indirect (type 2)
                  end
                  local.get 7
                  i32.load offset=164
                  local.tee 2
                  if  ;; label = @8
                    local.get 7
                    local.get 2
                    i32.store offset=168
                    local.get 7
                    i32.load offset=172
                    drop
                    local.get 2
                    call $free
                  end
                  local.get 7
                  i32.load8_s offset=163
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    i32.load offset=160
                    drop
                    local.get 7
                    i32.load offset=152
                    call $free
                  end
                  local.get 7
                  i32.load offset=140
                  local.tee 2
                  if  ;; label = @8
                    local.get 7
                    local.get 2
                    i32.store offset=144
                    local.get 7
                    i32.load offset=148
                    drop
                    local.get 2
                    call $free
                  end
                  local.get 7
                  i32.load8_s offset=139
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    i32.load offset=136
                    drop
                    local.get 7
                    i32.load offset=128
                    call $free
                  end
                  local.get 7
                  i32.load8_s offset=187
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    i32.load offset=184
                    drop
                    local.get 7
                    i32.load offset=176
                    call $free
                  end
                  local.get 7
                  i32.load8_s offset=199
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    i32.load offset=196
                    drop
                    local.get 7
                    i32.load offset=188
                    call $free
                  end
                  local.get 9
                  call $fn_209
                  drop
                  local.get 10
                  call $fn_209
                  drop
                  local.get 35
                  call $fn_209
                  drop
                  local.get 34
                  call $fn_209
                  drop
                  call $fn_209
                  drop
                  local.get 17
                  call $fn_209
                  drop
                  local.get 32
                  call $fn_209
                  drop
                  call $fn_209
                  drop
                  local.get 30
                  call $fn_209
                  drop
                  local.get 29
                  call $fn_209
                  drop
                  call $fn_209
                  drop
                  local.get 27
                  call $fn_209
                  drop
                  local.get 26
                  call $fn_209
                  drop
                  call $fn_209
                  drop
                  local.get 24
                  call $fn_209
                  drop
                  local.get 23
                  call $fn_209
                  drop
                  call $fn_209
                  drop
                  local.get 21
                  call $fn_209
                  drop
                  local.get 20
                  call $fn_209
                  drop
                  call $fn_209
                  drop
                end
                local.get 7
                i32.const 352
                i32.add
                global.set 0
                local.get 13
                br 2 (;@4;)
              end
              local.get 7
              i32.const 62
              i32.store offset=52
              local.get 7
              i32.const 56863
              i32.store offset=48
              i32.const 122730
              local.get 7
              i32.const 48
              i32.add
              call $fn_231
              unreachable
            end
            call $fn_225
            unreachable
          end
          br_if 0 (;@3;)
          i32.const 120559
          i32.const 0
          call $fn_423
          br 1 (;@2;)
        end
        local.get 8
        local.get 1
        i64.load offset=140 align=4
        local.tee 45
        i32.wrap_i64
        local.tee 2
        i32.store offset=48
        local.get 8
        i64.const 0
        i64.store offset=40 align=4
        local.get 8
        local.get 45
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 6
        i32.store offset=52
        local.get 0
        i32.const 168
        i32.add
        local.get 8
        i32.const 40
        i32.add
        i32.const 16
        call $fn_219
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 10
          i32.const 3792
          i32.add
          i32.const 0
          i32.const 0
          local.get 2
          local.get 6
          local.get 10
          i32.load offset=3788
          call_indirect (type 9)
          local.get 0
          local.get 8
          v128.load offset=40 align=4
          v128.store offset=168 align=4
        end
        local.get 16
        i32.load offset=848
        local.tee 6
        local.get 0
        i32.load offset=84
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load offset=88
          local.set 2
          local.get 0
          i32.const 0
          i32.store offset=88
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 3632
          i32.add
          local.get 6
          local.get 2
          i32.load offset=3628
          call_indirect (type 2)
          local.get 0
          local.get 6
          i32.store offset=84
        end
        local.get 0
        i32.const 184
        i32.add
        block  ;; label = @3
          local.get 0
          i32.load offset=72
          local.tee 6
          i32.load offset=84
          i32.load8_u offset=168
          i32.const 8
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load8_u offset=188
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=184
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 6
          i32.load offset=4
          local.tee 6
          i32.const 252
          i32.add
          i32.const 0
          local.get 6
          i32.load offset=248
          call_indirect (type 2)
          local.get 0
          i32.const 0
          i32.store offset=184
          local.get 0
          i32.const 1
          i32.store8 offset=188
        end
        local.get 0
        i32.const 0
        call $fn_3675
        local.tee 2
        local.get 0
        i32.const 1
        i32.const 0
        call $fn_3685
        local.get 2
        local.get 0
        i32.const 0
        local.get 0
        i32.load offset=896
        local.tee 2
        i32.const 140
        i32.add
        i32.const 0
        local.get 2
        select
        i32.const 1
        i32.const 14
        i32.const 8
        i32.const 0
        i32.const 0
        call $fn_1150
        local.get 5
        i32.load offset=12
        f32.convert_i32_s
        local.tee 36
        local.get 36
        f32.add
        local.get 1
        i32.load offset=144
        f32.convert_i32_s
        local.tee 36
        f32.div
        f32.const -0x1p+0 (;=-1;)
        f32.add
        local.set 43
        local.get 5
        i32.load offset=4
        f32.convert_i32_s
        local.tee 37
        local.get 37
        f32.add
        local.get 36
        f32.div
        f32.const -0x1p+0 (;=-1;)
        f32.add
        local.set 41
        local.get 5
        i32.load offset=8
        f32.convert_i32_s
        local.tee 36
        local.get 36
        f32.add
        local.get 1
        i32.load offset=140
        f32.convert_i32_s
        local.tee 36
        f32.div
        f32.const -0x1p+0 (;=-1;)
        f32.add
        local.set 44
        local.get 5
        i32.load
        f32.convert_i32_s
        local.tee 37
        local.get 37
        f32.add
        local.get 36
        f32.div
        f32.const -0x1p+0 (;=-1;)
        f32.add
        local.set 42
        local.get 4
        i32.load offset=12
        f32.convert_i32_s
        local.set 38
        local.get 4
        i32.load offset=4
        f32.convert_i32_s
        local.set 36
        local.get 4
        i32.load offset=8
        f32.convert_i32_s
        local.set 39
        local.get 4
        i32.load
        f32.convert_i32_s
        local.set 37
        local.get 18
        i32.load offset=4
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 38
          local.get 3
          i32.load offset=144
          f32.convert_i32_s
          local.tee 40
          f32.div
          local.set 38
          local.get 36
          local.get 40
          f32.div
          local.set 36
          local.get 39
          local.get 3
          i32.load offset=140
          f32.convert_i32_s
          local.tee 40
          f32.div
          local.set 39
          local.get 37
          local.get 40
          f32.div
          local.set 37
        end
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 3432
        i32.add
        local.get 16
        i32.load offset=860
        local.get 44
        local.get 42
        f32.sub
        local.get 43
        local.get 41
        f32.sub
        local.get 42
        local.get 41
        local.get 2
        i32.load offset=3428
        call_indirect (type 43)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 3432
        i32.add
        local.get 16
        i32.load offset=856
        local.get 39
        local.get 37
        f32.sub
        local.get 38
        local.get 36
        f32.sub
        local.get 37
        local.get 36
        local.get 2
        i32.load offset=3428
        call_indirect (type 43)
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 2
        i32.const 3212
        i32.add
        local.get 16
        i32.load offset=852
        i32.const 0
        local.get 2
        i32.load offset=3208
        call_indirect (type 4)
        local.get 8
        i64.const 0
        i64.store offset=56
        local.get 8
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=40 align=8
        local.get 8
        i64.const 0
        i64.store offset=52 align=4
        local.get 8
        i64.const 0
        i64.store offset=44 align=4
        local.get 8
        i32.const 1
        i32.store8 offset=41
        local.get 8
        i32.const 1
        i32.store8 offset=60
        local.get 8
        i32.const 12816
        i32.store16 offset=38
        local.get 0
        local.get 8
        i32.const 40
        i32.add
        local.get 8
        i32.const 38
        i32.add
        call $fn_2718
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 2
          i32.load offset=16
          local.tee 3
          i32.const 4096
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=764
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 932
          i32.add
          i32.const 37702
          local.get 2
          i32.load offset=928
          call_indirect (type 2)
          local.get 0
          i32.const 0
          i32.store offset=764
          local.get 0
          i32.load offset=8
          local.tee 2
          i32.load offset=16
          local.set 3
        end
        block  ;; label = @3
          local.get 3
          i32.const 8192
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=768
          local.set 3
          block (result i32)  ;; label = @4
            local.get 2
            i32.load8_u offset=93
            i32.const 2
            i32.and
            if  ;; label = @5
              i32.const 1
              local.set 2
              local.get 3
              i32.const 1
              i32.eq
              br_if 2 (;@3;)
              i32.const 6913
              br 1 (;@4;)
            end
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
            i32.const 0
            local.set 2
            i32.const 6914
          end
          local.set 3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 4
          i32.const 2472
          i32.add
          i32.const 1032
          local.get 3
          local.get 4
          i32.load offset=2468
          call_indirect (type 4)
          local.get 0
          local.get 2
          i32.store offset=768
        end
        local.get 0
        i32.load offset=112
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 932
          i32.add
          i32.const 3089
          local.get 2
          i32.load offset=928
          call_indirect (type 2)
          local.get 0
          i32.const 0
          i32.store offset=112
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          i32.load offset=56
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.load offset=132
            i32.const -1
            i32.eq
            br_if 0 (;@4;)
            local.get 0
            i32.load8_u offset=144
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=148
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 4072
          i32.add
          i32.const 36625
          i32.const 0
          i32.const 0
          local.get 2
          i32.load offset=4068
          call_indirect (type 6)
          local.get 0
          i32.const 0
          i32.store8 offset=144
          local.get 0
          i32.const 0
          i32.store offset=132
          block  ;; label = @4
            local.get 0
            i32.load offset=148
            i32.const 2
            i32.lt_s
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=152
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 2
            i32.load
            i32.const 1
            i32.sub
            local.tee 3
            i32.store
            local.get 3
            br_if 0 (;@4;)
            local.get 2
            call $free
          end
          local.get 0
          i32.const 0
          i32.store offset=148
        end
        local.get 0
        i32.load offset=800
        if  ;; label = @3
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 932
          i32.add
          i32.const 2960
          local.get 2
          i32.load offset=928
          call_indirect (type 2)
          local.get 0
          i32.const 0
          i32.store offset=800
          local.get 0
          local.get 0
          i32.load offset=772
          i32.const 32
          i32.or
          i32.store offset=772
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=72
          local.tee 3
          i32.load offset=84
          i32.load8_u offset=171
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=816
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=4
          local.tee 2
          i32.const 1152
          i32.add
          i32.const 36281
          local.get 2
          i32.load offset=1148
          call_indirect (type 2)
          local.get 0
          i32.const 1
          i32.store offset=816
          local.get 0
          i32.load offset=72
          local.set 3
        end
        local.get 3
        i32.load offset=4
        local.tee 2
        i32.const 972
        i32.add
        i32.const 5
        i32.const 0
        i32.const 4
        local.get 2
        i32.load offset=968
        call_indirect (type 6)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=56
        call_indirect (type 1)
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=48
          call_indirect (type 1)
          call $fn_568
          local.set 2
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 0
          i32.const 1312
          i32.add
          i32.const 36160
          i32.const 36064
          local.get 2
          i32.const 0
          i32.const 0
          local.get 0
          i32.load offset=1308
          call_indirect (type 11)
        end
        i32.const 1
        local.set 6
        local.get 1
        local.get 5
        call $fn_1618
      end
      local.get 8
      i32.const 80
      i32.add
      global.set 0
      local.get 6
      return
    end
    local.get 8
    i32.const 62
    i32.store offset=4
    local.get 8
    i32.const 56863
    i32.store
    i32.const 122730
    local.get 8
    call $fn_231
    unreachable)
  ;; Function 3677
  ;; Public source: GrGLGpu::flushScissor(GrScissorState const&, int, GrSurfaceOrigin) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: close
  (func $fn_3677 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load offset=12
    local.set 7
    block  ;; label = @1
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=8
                local.tee 4
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 7
                i32.const 0
                i32.gt_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=16
                local.get 1
                i32.load
                i32.ge_s
                br_if 1 (;@5;)
              end
              local.get 0
              i32.load offset=112
              local.set 5
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=112
            local.set 5
            local.get 1
            i32.load offset=20
            local.get 1
            i32.load offset=4
            i32.ge_s
            br_if 1 (;@3;)
          end
          i32.const 1
          local.set 8
          local.get 5
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          i32.const 1148
          local.set 4
          i32.const 1152
          br 1 (;@2;)
        end
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
        i32.const 928
        local.set 4
        i32.const 932
      end
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 7
      i32.add
      i32.const 3089
      local.get 4
      local.get 7
      i32.add
      i32.load
      call_indirect (type 2)
      local.get 0
      local.get 8
      i32.store offset=112
      local.get 1
      i32.load offset=12
      local.set 7
      local.get 1
      i32.load offset=8
      local.set 4
    end
    local.get 1
    i32.load offset=16
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 7
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 5
        local.get 1
        i32.load
        i32.lt_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=20
        local.get 1
        i32.load offset=4
        i32.ge_s
        br_if 1 (;@1;)
      end
      local.get 6
      local.get 1
      i32.load offset=20
      local.tee 1
      local.get 7
      i32.sub
      local.tee 8
      i32.store offset=12
      local.get 6
      local.get 4
      i32.store
      local.get 6
      local.get 5
      local.get 4
      i32.sub
      local.tee 5
      i32.store offset=8
      local.get 6
      local.get 2
      local.get 1
      i32.sub
      local.get 7
      local.get 3
      i32.const 1
      i32.eq
      select
      local.tee 1
      i32.store offset=4
      local.get 0
      i32.const 116
      i32.add
      local.get 6
      i32.const 16
      call $fn_219
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 2
      i32.const 2772
      i32.add
      local.get 4
      local.get 1
      local.get 5
      local.get 8
      local.get 2
      i32.load offset=2768
      call_indirect (type 9)
      local.get 0
      local.get 6
      v128.load align=4
      v128.store offset=116 align=4
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3678
  (func $fn_3678 (type 2) (param i32 i32)
    (local f32 f32 f32 f32)
    local.get 1
    f32.load offset=12
    local.set 2
    local.get 1
    f32.load offset=8
    local.set 3
    local.get 1
    f32.load offset=4
    local.set 4
    local.get 1
    f32.load
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.load offset=72
      i32.load offset=84
      i32.load8_u offset=171
      i32.const 16
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      f32.const 0x1p+0 (;=1;)
      f32.ne
      local.get 5
      f32.const 0x0p+0 (;=0;)
      f32.ne
      i32.and
      br_if 0 (;@1;)
      local.get 4
      f32.const 0x1p+0 (;=1;)
      f32.ne
      local.get 4
      f32.const 0x0p+0 (;=0;)
      f32.ne
      i32.and
      br_if 0 (;@1;)
      local.get 3
      f32.const 0x1p+0 (;=1;)
      f32.ne
      local.get 3
      f32.const 0x0p+0 (;=0;)
      f32.ne
      i32.and
      br_if 0 (;@1;)
      local.get 2
      f32.const 0x1p+0 (;=1;)
      f32.ne
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.ne
      i32.and
      br_if 0 (;@1;)
      block  ;; label = @2
        i32.const 1870708
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1870708
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1870704
        f32.const 0x1p+0 (;=1;)
        f32.const 0x1p+1 (;=2;)
        call $fn_2147
        f32.store
        i32.const 1870708
        i32.const 257
        i32.store16 align=1
      end
      block  ;; label = @2
        i32.const 1870716
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1870716
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1870712
        f32.const 0x0p+0 (;=0;)
        f32.const -0x1p+0 (;=-1;)
        call $fn_2147
        f32.store
        i32.const 1870716
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1870704
      i32.const 1870712
      local.get 2
      f32.const 0x1p+0 (;=1;)
      f32.eq
      select
      f32.load
      local.set 2
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        local.get 0
        f32.load offset=828
        f32.ne
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        f32.load offset=832
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 0
        f32.load offset=836
        f32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        f32.load offset=840
        f32.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 1
      i32.const 452
      i32.add
      local.get 5
      local.get 4
      local.get 3
      local.get 2
      local.get 1
      i32.load offset=448
      call_indirect (type 46)
      local.get 0
      local.get 2
      f32.store offset=840
      local.get 0
      local.get 3
      f32.store offset=836
      local.get 0
      local.get 4
      f32.store offset=832
      local.get 0
      local.get 5
      f32.store offset=828
    end)
  ;; Function 3679
  ;; Public source: GrGLGpu::createTexture(SkISize, GrGLFormat, unsigned int, skgpu::Renderable, GrGLTextureParameters::SamplerOverriddenState*, int, skgpu::Protected, std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: close
  (func $fn_3679 (type 33) (param i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 9
    global.set 0
    local.get 9
    i32.const 0
    i32.store offset=60
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 10
    i32.const 1512
    i32.add
    i32.const 1
    local.get 9
    i32.const 60
    i32.add
    local.get 10
    i32.load offset=1508
    call_indirect (type 4)
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 9
      i32.load offset=60
      local.tee 11
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 0
      i32.load offset=8
      i32.load offset=12
      i32.load offset=100
      local.tee 12
      i32.const 1
      i32.sub
      local.tee 10
      local.get 0
      i32.load offset=80
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=72
        i32.load offset=4
        local.tee 13
        i32.const 32
        i32.add
        local.get 12
        i32.const 33983
        i32.add
        local.get 13
        i32.load offset=28
        call_indirect (type 2)
        local.get 0
        local.get 10
        i32.store offset=80
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=824
        local.get 10
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.load offset=820
          local.get 10
          i32.const 24
          i32.mul
          i32.add
          block (result i32)  ;; label = @4
            i32.const 0
            local.get 3
            i32.const 3553
            i32.eq
            br_if 0 (;@4;)
            drop
            local.get 3
            i32.const 36197
            i32.ne
            if  ;; label = @5
              i32.const 1
              local.get 3
              i32.const 34037
              i32.eq
              br_if 1 (;@4;)
              drop
              local.get 9
              i32.const 191
              i32.store offset=4
              local.get 9
              i32.const 43103
              i32.store
              i32.const 124004
              local.get 9
              call $fn_231
              unreachable
            end
            i32.const 2
          end
          i32.const 3
          i32.shl
          i32.add
          local.tee 10
          i32.const 1
          i32.store8 offset=4
          local.get 10
          i32.const 0
          i32.store
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 10
          i32.const 232
          i32.add
          local.get 3
          local.get 11
          local.get 10
          i32.load offset=228
          call_indirect (type 4)
          local.get 0
          local.get 9
          i32.load offset=60
          local.get 8
          i64.load align=4
          local.tee 14
          i32.wrap_i64
          local.get 14
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          call $fn_6047
          block  ;; label = @4
            local.get 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=72
            local.tee 4
            i32.load offset=84
            i32.load8_u offset=168
            i32.const 2
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=4
            local.tee 4
            i32.const 3072
            i32.add
            local.get 3
            i32.const 37794
            i32.const 37795
            local.get 4
            i32.load offset=3068
            call_indirect (type 6)
          end
          block  ;; label = @4
            local.get 5
            if  ;; label = @5
              local.get 0
              i32.load offset=72
              i32.load offset=4
              local.set 8
              local.get 9
              i32.const 16
              i32.add
              local.tee 4
              i32.const 0
              i32.store8 offset=28
              local.get 4
              i32.const 1065353216
              i32.store offset=24
              local.get 4
              i64.const 4934256345034129408
              i64.store offset=16 align=4
              local.get 4
              v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
              v128.store align=4
              local.get 4
              v128.const i32x4 0x00002600 0x00002600 0x0000812f 0x0000812f
              v128.store
              local.get 8
              i32.const 3072
              i32.add
              local.tee 10
              local.get 3
              i32.const 10240
              i32.const 9728
              local.get 8
              i32.load offset=3068
              call_indirect (type 6)
              local.get 10
              local.get 3
              i32.const 10241
              local.get 4
              i32.load
              local.get 8
              i32.load offset=3068
              call_indirect (type 6)
              local.get 10
              local.get 3
              i32.const 10242
              local.get 4
              i32.load offset=8
              local.get 8
              i32.load offset=3068
              call_indirect (type 6)
              local.get 10
              local.get 3
              i32.const 10243
              local.get 4
              i32.load offset=12
              local.get 8
              i32.load offset=3068
              call_indirect (type 6)
              local.get 5
              local.get 4
              i64.load offset=21 align=1
              i64.store offset=21 align=1
              local.get 5
              local.get 4
              i64.load offset=16 align=4
              i64.store offset=16 align=4
              local.get 5
              local.get 4
              v128.load align=4
              v128.store align=4
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.set 5
            local.get 9
            i32.const 16
            i32.add
            local.tee 4
            i32.const 0
            i32.store8 offset=28
            local.get 4
            i32.const 1065353216
            i32.store offset=24
            local.get 4
            i64.const 4934256345034129408
            i64.store offset=16 align=4
            local.get 4
            v128.const i32x4 0x00002702 0x00002601 0x00002901 0x00002901
            v128.store align=4
            local.get 4
            v128.const i32x4 0x00002600 0x00002600 0x0000812f 0x0000812f
            v128.store
            local.get 5
            i32.const 3072
            i32.add
            local.tee 8
            local.get 3
            i32.const 10240
            i32.const 9728
            local.get 5
            i32.load offset=3068
            call_indirect (type 6)
            local.get 8
            local.get 3
            i32.const 10241
            local.get 4
            i32.load
            local.get 5
            i32.load offset=3068
            call_indirect (type 6)
            local.get 8
            local.get 3
            i32.const 10242
            local.get 4
            i32.load offset=8
            local.get 5
            i32.load offset=3068
            call_indirect (type 6)
            local.get 8
            local.get 3
            i32.const 10243
            local.get 4
            i32.load offset=12
            local.get 5
            i32.load offset=3068
            call_indirect (type 6)
          end
          block  ;; label = @4
            local.get 7
            if  ;; label = @5
              local.get 0
              i32.load offset=72
              local.tee 5
              i32.load offset=4
              local.set 4
              local.get 5
              i32.load offset=84
              i32.load8_u offset=22
              i32.const 128
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 4
              i32.const 3072
              i32.add
              local.get 3
              i32.const 35834
              i32.const 1
              local.get 4
              i32.load offset=3068
              call_indirect (type 6)
            end
            block  ;; label = @5
              local.get 0
              i32.load offset=72
              local.tee 7
              i32.load offset=84
              local.tee 5
              local.get 2
              i32.const 6
              i32.shl
              local.tee 8
              i32.add
              i32.load offset=196
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 5
                local.get 8
                i32.add
                i32.load8_u offset=184
                i32.const 8
                i32.and
                i32.const 3
                i32.shr_u
                if  ;; label = @7
                  i32.const 1
                  local.get 6
                  local.get 6
                  i32.const 1
                  i32.le_s
                  select
                  local.set 2
                  local.get 7
                  local.tee 5
                  i32.load offset=84
                  i32.load8_u offset=171
                  i32.const 2
                  i32.and
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=4
                    local.tee 0
                    i32.const 3132
                    i32.add
                    local.get 3
                    local.get 2
                    local.get 4
                    local.get 1
                    i32.load
                    local.get 1
                    i32.load offset=4
                    local.get 0
                    i32.load offset=3128
                    call_indirect (type 11)
                    local.get 9
                    i32.load offset=60
                    br 7 (;@1;)
                  end
                  loop  ;; label = @8
                    local.get 5
                    i32.load offset=4
                    local.tee 5
                    i32.const 1572
                    i32.add
                    local.get 5
                    i32.load offset=1568
                    call_indirect (type 1)
                    local.tee 5
                    i32.const 1285
                    i32.ne
                    if  ;; label = @9
                      local.get 5
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=72
                        local.set 5
                        br 2 (;@8;)
                      end
                    else
                      local.get 0
                      i32.const 1
                      i32.store8 offset=64
                      local.get 0
                      i32.load offset=72
                      local.set 5
                      br 1 (;@8;)
                    end
                  end
                  local.get 0
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 5
                  i32.const 3132
                  i32.add
                  local.get 3
                  local.get 2
                  local.get 4
                  local.get 1
                  i32.load
                  local.get 1
                  i32.load offset=4
                  local.get 5
                  i32.load offset=3128
                  call_indirect (type 11)
                  local.get 0
                  i32.load offset=72
                  i32.load offset=4
                  local.tee 1
                  i32.const 1572
                  i32.add
                  local.get 1
                  i32.load offset=1568
                  call_indirect (type 1)
                  local.tee 1
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 1
                  i32.const 1285
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 0
                  i32.const 1
                  i32.store8 offset=64
                  br 2 (;@5;)
                end
                local.get 9
                local.get 0
                i32.load offset=72
                i32.load offset=84
                local.get 2
                i32.const 6
                i32.shl
                i32.add
                local.tee 2
                i32.load offset=208
                i32.store offset=12
                local.get 9
                local.get 2
                i32.load offset=204
                i32.store offset=16
                local.get 9
                i32.load offset=16
                i32.eqz
                br_if 1 (;@5;)
                local.get 9
                i32.load offset=12
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 0
                  i32.load offset=72
                  local.tee 2
                  i32.load offset=84
                  i32.load offset=148
                  i32.const 1
                  i32.sub
                  i32.const 1
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=708
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=4
                  local.tee 2
                  i32.const 112
                  i32.add
                  local.get 0
                  i32.load offset=700
                  i32.const 0
                  local.get 2
                  i32.load offset=108
                  call_indirect (type 4)
                  local.get 0
                  i32.const 1
                  i32.store8 offset=708
                  local.get 0
                  i32.const 0
                  i32.store offset=704
                end
                local.get 6
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=4
                local.set 10
                local.get 1
                i32.load
                local.set 11
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  i32.const 1
                  local.get 10
                  i32.const 1
                  local.get 1
                  i32.shl
                  local.tee 5
                  i32.div_s
                  local.tee 2
                  local.get 2
                  i32.const 1
                  i32.le_s
                  select
                  local.set 2
                  i32.const 1
                  local.get 11
                  local.get 5
                  i32.div_s
                  local.tee 5
                  local.get 5
                  i32.const 1
                  i32.le_s
                  select
                  local.set 7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=72
                    local.tee 5
                    i32.load offset=84
                    i32.load8_u offset=171
                    i32.const 2
                    i32.and
                    if  ;; label = @9
                      i32.const 0
                      local.set 8
                      local.get 5
                      i32.load offset=4
                      local.tee 5
                      i32.const 3012
                      i32.add
                      local.get 3
                      local.get 1
                      local.get 4
                      local.get 7
                      local.get 2
                      i32.const 0
                      local.get 9
                      i32.load offset=16
                      local.get 9
                      i32.load offset=12
                      i32.const 0
                      local.get 5
                      i32.load offset=3008
                      call_indirect (type 36)
                      br 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 5
                      i32.load offset=4
                      local.tee 5
                      i32.const 1572
                      i32.add
                      local.get 5
                      i32.load offset=1568
                      call_indirect (type 1)
                      local.tee 5
                      i32.const 1285
                      i32.ne
                      if  ;; label = @10
                        local.get 5
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=72
                          local.set 5
                          br 2 (;@9;)
                        end
                      else
                        local.get 0
                        i32.const 1
                        i32.store8 offset=64
                        local.get 0
                        i32.load offset=72
                        local.set 5
                        br 1 (;@9;)
                      end
                    end
                    local.get 0
                    i32.load offset=72
                    i32.load offset=4
                    local.tee 5
                    i32.const 3012
                    i32.add
                    local.get 3
                    local.get 1
                    local.get 4
                    local.get 7
                    local.get 2
                    i32.const 0
                    local.get 9
                    i32.load offset=16
                    local.get 9
                    i32.load offset=12
                    i32.const 0
                    local.get 5
                    i32.load offset=3008
                    call_indirect (type 36)
                    local.get 0
                    i32.load offset=72
                    i32.load offset=4
                    local.tee 2
                    i32.const 1572
                    i32.add
                    local.get 2
                    i32.load offset=1568
                    call_indirect (type 1)
                    local.tee 8
                    i32.const 1285
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 1
                    i32.store8 offset=64
                    br 3 (;@5;)
                  end
                  local.get 8
                  i32.eqz
                  local.get 6
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  i32.gt_s
                  i32.and
                  br_if 0 (;@7;)
                end
                local.get 8
                br_if 1 (;@5;)
              end
              local.get 9
              i32.load offset=60
              br 4 (;@1;)
            end
            local.get 0
            i32.load offset=72
            i32.load offset=4
            local.tee 0
            i32.const 872
            i32.add
            i32.const 1
            local.get 9
            i32.const 60
            i32.add
            local.get 0
            i32.load offset=868
            call_indirect (type 4)
            br 2 (;@2;)
          end
          local.get 4
          i32.const 872
          i32.add
          i32.const 1
          local.get 9
          i32.const 60
          i32.add
          local.get 4
          i32.load offset=868
          call_indirect (type 4)
          br 1 (;@2;)
        end
        unreachable
      end
      i32.const 0
    end
    local.get 9
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 3680
  ;; Public source: GrGLGpu::bindFramebuffer(unsigned int, unsigned int) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: likely
  (func $fn_3680 (type 4) (param i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=104
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      i32.load offset=4
      local.tee 4
      i32.const 172
      i32.add
      local.get 1
      local.get 3
      local.get 4
      i32.load offset=168
      call_indirect (type 4)
    end
    local.get 0
    i32.load offset=72
    i32.load offset=4
    local.tee 3
    i32.const 172
    i32.add
    local.get 1
    local.get 2
    local.get 3
    i32.load offset=168
    call_indirect (type 4)
    local.get 1
    i32.const 36160
    i32.ne
    local.get 1
    i32.const 36009
    i32.ne
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=844
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=997
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.load8_u offset=88
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=72
          local.tee 1
          i32.load offset=84
          i32.load offset=152
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 1
          i32.const 3812
          i32.add
          i32.const 37143
          i32.const 0
          local.get 1
          i32.load offset=3808
          call_indirect (type 5)
          local.set 2
          local.get 0
          i32.load offset=72
          local.set 1
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 1
          i32.const 3852
          i32.add
          local.get 2
          i32.const 1
          i32.const 0
          i32.const 0
          local.get 1
          i32.load offset=3848
          call_indirect (type 10)
          drop
          local.get 0
          i32.load offset=72
          i32.load offset=4
          local.tee 1
          i32.const 3892
          i32.add
          local.get 2
          local.get 1
          i32.load offset=3888
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=4
        local.tee 1
        i32.const 1212
        i32.add
        local.get 1
        i32.load offset=1208
        call_indirect (type 0)
      end
      local.get 0
      i32.const 0
      i32.store8 offset=997
    end)
  ;; Function 3681
  ;; Public source: SkLRUCache<unsigned int, GrGLGpu::SamplerObjectCache::Sampler, SkGoodHash, SkNoOpPurge>::~SkLRUCache() | src/gpu/ganesh/gl/GrGLGpu.cpp | match: exact
  ;; Direct call path from pencil_make_webgl_gr_context
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_3681 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=16
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.store offset=16
            br 1 (;@3;)
          end
          local.get 0
          local.get 3
          i32.store offset=16
        end
        block  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store offset=20
        end
        local.get 1
        i64.const 0
        i64.store offset=12 align=4
        local.get 1
        i32.load offset=4
        if  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 3
          i32.const 832
          i32.add
          i32.const 1
          local.get 1
          i32.const 4
          i32.add
          local.get 3
          i32.load offset=828
          call_indirect (type 4)
        end
        local.get 1
        call $free
        local.get 0
        i32.load offset=16
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=12
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=12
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
    local.get 0)
  ;; Function 3682
  ;; Public source: skia_private::TArray<GrGLAttribArrayState::AttribArrayState, true>::resize_back(int) | src/gpu/ganesh/gl/GrGLGpu.cpp (shared by several files) | match: exact
  ;; Direct call path from pencil_make_webgl_gr_context
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_3682 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 3
        local.get 1
        i32.lt_s
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            br_if 0 (;@4;)
            i32.const 0
            local.set 3
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.shr_u
            local.get 1
            i32.ge_s
            br_if 0 (;@4;)
            local.get 1
            i32.const 153391690
            i32.ge_u
            if  ;; label = @5
              call $fn_230
              local.get 0
              i32.load offset=4
              local.set 3
            end
            local.get 5
            i64.const 153391689
            i64.store offset=24
            local.get 5
            i32.const 28
            i32.store offset=16
            local.get 5
            i32.const 8
            i32.add
            local.get 5
            i32.const 16
            i32.add
            local.get 1
            local.get 3
            i32.add
            f64.const 0x1p+0 (;=1;)
            call $fn_220
            local.get 5
            i32.load offset=12
            local.set 4
            local.get 5
            i32.load offset=8
            local.set 3
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              i32.const 28
              i32.mul
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 0
              i32.load
              local.get 2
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
            local.get 3
            i32.store
            local.get 0
            local.get 4
            i32.const 28
            i32.div_u
            i32.const 1
            i32.shl
            i32.const 1
            i32.or
            i32.store offset=8
            local.get 0
            i32.load offset=4
            local.set 3
          end
          global.get 0
          i32.const 32
          i32.sub
          local.tee 2
          global.set 0
          block  ;; label = @4
            local.get 1
            local.get 3
            i32.sub
            local.tee 6
            local.get 0
            i32.load offset=8
            i32.const 1
            i32.shr_u
            local.get 0
            i32.load offset=4
            local.tee 4
            i32.sub
            i32.le_s
            if  ;; label = @5
              local.get 0
              i32.load
              local.set 7
              br 1 (;@4;)
            end
            i32.const 153391689
            local.get 4
            i32.sub
            local.get 6
            i32.lt_s
            if  ;; label = @5
              call $fn_230
              local.get 0
              i32.load offset=4
              local.set 4
            end
            local.get 2
            i64.const 153391689
            i64.store offset=24
            local.get 2
            i32.const 28
            i32.store offset=16
            local.get 2
            i32.const 8
            i32.add
            local.get 2
            i32.const 16
            i32.add
            local.get 4
            local.get 6
            i32.add
            f64.const 0x1.8p+0 (;=1.5;)
            call $fn_220
            local.get 2
            i32.load offset=12
            local.set 8
            local.get 2
            i32.load offset=8
            local.set 7
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              i32.const 28
              i32.mul
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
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
            local.get 7
            i32.store
            local.get 0
            local.get 8
            i32.const 28
            i32.div_u
            i32.const 1
            i32.shl
            i32.const 1
            i32.or
            i32.store offset=8
            local.get 0
            i32.load offset=4
            local.set 4
          end
          local.get 0
          local.get 4
          local.get 6
          i32.add
          i32.store offset=4
          local.get 2
          i32.const 32
          i32.add
          global.set 0
          local.get 7
          local.get 4
          i32.const 28
          i32.mul
          i32.add
          local.set 2
          local.get 6
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          i32.const 0
          local.set 0
          local.get 3
          local.get 1
          i32.sub
          i32.const -8
          i32.le_u
          if  ;; label = @4
            local.get 2
            i32.const 196
            i32.add
            local.set 4
            local.get 2
            i32.const 168
            i32.add
            local.set 7
            local.get 2
            i32.const 140
            i32.add
            local.set 8
            local.get 2
            i32.const 112
            i32.add
            local.set 9
            local.get 2
            i32.const 84
            i32.add
            local.set 10
            local.get 2
            i32.const 56
            i32.add
            local.set 11
            local.get 2
            i32.const 28
            i32.add
            local.set 12
            local.get 6
            i32.const 2147483640
            i32.and
            local.set 13
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 2
              local.get 0
              i32.const 28
              i32.mul
              local.tee 1
              i32.add
              i32.const 0
              i32.store
              local.get 1
              local.get 12
              i32.add
              i32.const 0
              i32.store
              local.get 1
              local.get 11
              i32.add
              i32.const 0
              i32.store
              local.get 1
              local.get 10
              i32.add
              i32.const 0
              i32.store
              local.get 1
              local.get 9
              i32.add
              i32.const 0
              i32.store
              local.get 1
              local.get 8
              i32.add
              i32.const 0
              i32.store
              local.get 1
              local.get 7
              i32.add
              i32.const 0
              i32.store
              local.get 1
              local.get 4
              i32.add
              i32.const 0
              i32.store
              local.get 0
              i32.const 8
              i32.add
              local.set 0
              local.get 3
              i32.const 8
              i32.add
              local.tee 3
              local.get 13
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 6
          i32.const 7
          i32.and
          local.tee 1
          i32.eqz
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 2
            local.get 0
            i32.const 28
            i32.mul
            i32.add
            i32.const 0
            i32.store
            local.get 0
            i32.const 1
            i32.add
            local.set 0
            local.get 14
            i32.const 1
            i32.add
            local.tee 14
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.ge_s
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.const -1
        i32.xor
        i32.add
        local.get 3
        local.get 3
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
  ;; Function 3683
  (func $fn_3683 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 3
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=72
        i32.load offset=84
        i32.load offset=148
        br_if 0 (;@2;)
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      i32.const 176
      call $allocate_or_abort_207
      local.set 5
      local.get 6
      i32.const 12
      i32.store offset=12
      local.get 6
      i32.const 41653
      i32.store offset=8
      local.get 6
      local.get 6
      i64.load offset=8 align=4
      i64.store
      block (result i32)  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 8
        global.set 0
        local.get 8
        local.get 6
        i64.load align=4
        local.tee 9
        i64.store
        local.get 8
        local.get 9
        i64.store offset=8
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        local.get 8
        i64.load align=4
        local.tee 9
        i64.store
        local.get 7
        local.get 9
        i64.store offset=8
        local.get 5
        local.get 1
        local.get 7
        call $fn_1260
        local.tee 5
        local.get 3
        i32.store offset=156
        local.get 5
        local.get 4
        i32.store offset=152
        local.get 5
        local.get 2
        i32.store offset=148
        local.get 5
        i32.const 0
        i32.store offset=144
        local.get 5
        i32.const 1835308
        i32.store offset=140
        local.get 5
        i32.const 1835224
        i32.store
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        local.get 5
        i32.const 0
        i32.store offset=164
        local.get 5
        local.get 3
        i32.store offset=160
        local.get 5
        i32.const 1852412
        i32.store offset=140
        local.get 5
        i32.const 1852328
        i32.store
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load offset=72
              i32.load offset=84
              i32.load offset=148
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 4
                i32.const 3
                i32.lt_u
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.const 4
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 4
                  i32.sub
                  br_table 1 (;@6;) 0 (;@7;) 4 (;@3;)
                end
                local.get 4
                i32.const 3
                i32.ge_u
                br_if 3 (;@3;)
                local.get 4
                i32.const 2
                i32.shl
                i32.const 878572
                i32.add
                i32.load
                br 2 (;@4;)
              end
              local.get 4
              i32.const 3
              i32.ge_u
              br_if 2 (;@3;)
              i32.const 35049
              local.get 4
              i32.const 2
              i32.shl
              i32.sub
              br 1 (;@4;)
            end
            local.get 4
            i32.const 2
            i32.shl
            i32.const 878572
            i32.add
            i32.load
          end
          local.set 3
          local.get 5
          i32.const 0
          i32.store8 offset=172
          local.get 5
          local.get 3
          i32.store offset=168
          local.get 5
          i32.load offset=112
          i32.load offset=72
          i32.load offset=4
          local.tee 3
          i32.const 1372
          i32.add
          i32.const 1
          local.get 5
          i32.const 164
          i32.add
          local.tee 4
          local.get 3
          i32.load offset=1368
          call_indirect (type 4)
          block  ;; label = @4
            local.get 5
            i32.load offset=164
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 5
            i32.load offset=160
            local.get 5
            i32.const 140
            i32.add
            call $fn_1065
            local.set 1
            local.get 5
            i32.load offset=112
            local.tee 3
            i32.load offset=72
            local.tee 7
            i32.load offset=84
            i32.load8_u offset=171
            i32.const 2
            i32.and
            if  ;; label = @5
              local.get 7
              i32.load offset=4
              local.tee 3
              i32.const 372
              i32.add
              local.get 1
              local.get 2
              i32.const 0
              local.get 5
              i32.load offset=168
              local.get 3
              i32.load offset=368
              call_indirect (type 9)
              br 1 (;@4;)
            end
            local.get 3
            call $fn_1583
            local.get 5
            i32.load offset=112
            i32.load offset=72
            i32.load offset=4
            local.tee 3
            i32.const 372
            i32.add
            local.get 1
            local.get 2
            i32.const 0
            local.get 5
            i32.load offset=168
            local.get 3
            i32.load offset=368
            call_indirect (type 9)
            local.get 5
            i32.load offset=112
            local.tee 1
            i32.load offset=72
            i32.load offset=4
            local.tee 2
            i32.const 1572
            i32.add
            local.get 2
            i32.load offset=1568
            call_indirect (type 1)
            local.tee 2
            i32.const 1285
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.const 1
              i32.store8 offset=64
            end
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.load offset=112
            i32.load offset=72
            i32.load offset=4
            local.tee 1
            i32.const 712
            i32.add
            i32.const 1
            local.get 4
            local.get 1
            i32.load offset=708
            call_indirect (type 4)
            local.get 5
            i32.const 0
            i32.store offset=164
          end
          local.get 5
          i32.const 1
          call $fn_1830
          local.get 5
          i32.load offset=164
          i32.eqz
          if  ;; label = @4
            local.get 5
            call $fn_3701
          end
          local.get 8
          i32.const 16
          i32.add
          global.set 0
          local.get 5
          br 1 (;@2;)
        end
        unreachable
      end
      local.tee 1
      i32.load offset=164
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      call $fn_241
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 3684
  ;; Initial table slot: 8887
  (func $fn_3684 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.const 1852060
    i32.store offset=80
    local.get 0
    i32.const 1851932
    i32.store offset=32
    local.get 0
    i32.const 32
    i32.add
    block  ;; label = @1
      local.get 0
      i32.load offset=48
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
      call $fn_241
    end
    i32.const 1851504
    call $fn_1272
    drop
    local.get 0
    i32.const 1851664
    i32.store offset=80
    local.get 0
    i32.const 1851536
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
      call $free
    end
    local.get 0
    i32.const 80
    i32.add
    local.get 0
    i32.const 1835004
    i32.store offset=80
    block  ;; label = @1
      local.get 0
      i32.load offset=236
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
      call $fn_744
      call $free
    end
    call $fn_656
    drop
    local.get 0
    call $free)
  ;; Function 3685
  (func $fn_3685 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load8_u offset=465
    local.tee 7
    i32.const 1
    i32.eq
    local.get 0
    i32.load offset=460
    local.tee 6
    local.get 2
    i32.eq
    i32.and
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.const 0
        local.get 7
        select
        local.tee 5
        local.get 2
        i32.lt_s
        if (result i32)  ;; label = @3
          local.get 2
          local.get 5
          i32.sub
          local.tee 6
          i32.const 1
          i32.sub
          local.get 6
          i32.const 3
          i32.and
          local.tee 6
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 8
              i32.const 1172
              i32.add
              local.get 5
              local.get 8
              i32.load offset=1168
              call_indirect (type 2)
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
          end
          i32.const 2
          i32.gt_u
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 4
              i32.const 1172
              i32.add
              local.get 5
              local.get 4
              i32.load offset=1168
              call_indirect (type 2)
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 4
              i32.const 1172
              i32.add
              local.get 5
              i32.const 1
              i32.add
              local.get 4
              i32.load offset=1168
              call_indirect (type 2)
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 4
              i32.const 1172
              i32.add
              local.get 5
              i32.const 2
              i32.add
              local.get 4
              i32.load offset=1168
              call_indirect (type 2)
              local.get 1
              i32.load offset=72
              i32.load offset=4
              local.tee 4
              i32.const 1172
              i32.add
              local.get 5
              i32.const 3
              i32.add
              local.get 4
              i32.load offset=1168
              call_indirect (type 2)
              local.get 5
              i32.const 4
              i32.add
              local.tee 5
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 0
          i32.load8_u offset=465
          local.set 7
          local.get 0
          i32.load offset=460
        else
          local.get 6
        end
        local.get 0
        i32.load offset=452
        local.get 7
        i32.const 1
        i32.and
        select
        local.tee 6
        local.get 2
        i32.le_s
        br_if 0 (;@2;)
        local.get 6
        local.get 2
        i32.sub
        local.tee 4
        i32.const 1
        i32.sub
        local.get 2
        local.set 5
        local.get 4
        i32.const 3
        i32.and
        local.tee 8
        if  ;; label = @3
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 1
            i32.load offset=72
            i32.load offset=4
            local.tee 9
            i32.const 952
            i32.add
            local.get 5
            local.get 9
            i32.load offset=948
            call_indirect (type 2)
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 3
        i32.lt_u
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 1
          i32.load offset=72
          i32.load offset=4
          local.tee 4
          i32.const 952
          i32.add
          local.get 5
          local.get 4
          i32.load offset=948
          call_indirect (type 2)
          local.get 1
          i32.load offset=72
          i32.load offset=4
          local.tee 4
          i32.const 952
          i32.add
          local.get 5
          i32.const 1
          i32.add
          local.get 4
          i32.load offset=948
          call_indirect (type 2)
          local.get 1
          i32.load offset=72
          i32.load offset=4
          local.tee 4
          i32.const 952
          i32.add
          local.get 5
          i32.const 2
          i32.add
          local.get 4
          i32.load offset=948
          call_indirect (type 2)
          local.get 1
          i32.load offset=72
          i32.load offset=4
          local.tee 4
          i32.const 952
          i32.add
          local.get 5
          i32.const 3
          i32.add
          local.get 4
          i32.load offset=948
          call_indirect (type 2)
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 2
      i32.store offset=460
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=8
      i32.load8_u offset=18
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=465
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.load8_u offset=464
        i32.xor
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i32.load offset=72
      i32.load offset=4
      local.tee 1
      i32.const 1152
      i32.const 932
      local.get 3
      select
      i32.add
      i32.const 36201
      local.get 1
      i32.const 1148
      i32.const 928
      local.get 3
      select
      i32.add
      i32.load
      call_indirect (type 2)
      local.get 0
      local.get 3
      i32.store8 offset=464
    end
    local.get 0
    i32.const 1
    i32.store8 offset=465)
  ;; Function 3686
  ;; Public source: skia_private::THashTable<SkLRUCache<GrProgramDesc const, GrProgramInfo const*, GrDDLContext::ProgramInfoMap::DescHash, SkNoOpPurge>::Entry*, GrProgramDesc const, SkLRUCache<GrProgramDesc const, GrProgramInfo const*, GrDDLContext::ProgramInfoMap::DescHash, SkNoOpPurge>::Traits>::find(GrProgramDesc const&) const | src/gpu/ganesh/GrDDLContext.cpp | match: exact
  (func $fn_3686 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=136
    local.get 1
    i32.load offset=140
    i32.const 2
    i32.shl
    i32.const 0
    call $fn_250
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 3
      local.get 3
      i32.const 1
      i32.le_u
      select
      local.tee 6
      local.get 4
      i32.const 1
      i32.sub
      i32.and
      local.set 3
      local.get 0
      i32.load offset=8
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=140
          local.tee 0
          i32.const 0
          i32.le_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 7
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 1
              i32.load
              local.tee 2
              i32.eqz
              if  ;; label = @6
                i32.const 0
                return
              end
              local.get 2
              local.get 6
              i32.eq
              if  ;; label = @6
                local.get 0
                local.get 1
                i32.load offset=4
                i32.load offset=140
                i32.eq
                br_if 3 (;@3;)
              end
              i32.const 0
              local.set 2
              local.get 3
              local.get 4
              i32.const 0
              local.get 3
              i32.const 0
              i32.le_s
              select
              i32.add
              i32.const 1
              i32.sub
              local.set 3
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 4
              i32.ne
              br_if 0 (;@5;)
              br 4 (;@1;)
            end
            unreachable
          end
          local.get 1
          i32.load offset=136
          local.set 8
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.tee 1
            i32.load
            local.tee 2
            i32.eqz
            if  ;; label = @5
              i32.const 0
              return
            end
            block  ;; label = @5
              local.get 2
              local.get 6
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              i32.load offset=4
              local.tee 2
              i32.load offset=140
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=136
              local.set 9
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 8
                local.get 2
                i32.const 2
                i32.shl
                local.tee 10
                i32.add
                i32.load
                local.get 9
                local.get 10
                i32.add
                i32.load
                i32.ne
                br_if 1 (;@5;)
                local.get 0
                local.get 2
                i32.const 1
                i32.add
                local.tee 2
                i32.ne
                br_if 0 (;@6;)
              end
              br 3 (;@2;)
            end
            i32.const 0
            local.set 2
            local.get 3
            local.get 4
            i32.const 0
            local.get 3
            i32.const 0
            i32.le_s
            select
            i32.add
            i32.const 1
            i32.sub
            local.set 3
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 1
        i32.const 4
        i32.add
        return
      end
      local.get 1
      i32.const 4
      i32.add
      local.set 2
    end
    local.get 2)
  ;; Function 3687
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>& skia_private::TArray<std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>, false>::emplace_back<char const*>(char const*&&) | src/gpu/ganesh/gl/builders/GrGLProgramBuilder.cpp | match: exact
  ;; Direct call path from pencil_typeface_provider_register_font
  (func $via_typeface_provider_register_font_3687 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i64)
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
        local.get 0
        i32.load offset=8
        i32.const 1
        i32.shr_u
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.load
          local.get 1
          i32.load
          local.tee 6
          call $fn_218
          local.tee 3
          i32.const 2147483640
          i32.ge_u
          br_if 2 (;@1;)
          local.get 2
          i32.const 12
          i32.mul
          i32.add
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 11
              i32.ge_u
              if  ;; label = @6
                local.get 3
                i32.const 7
                i32.or
                local.tee 4
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 2
                local.get 1
                local.get 4
                i32.const 2147483647
                i32.sub
                i32.store offset=8
                local.get 1
                local.get 2
                i32.store
                local.get 1
                local.get 3
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 1
              local.get 3
              i32.store8 offset=11
              local.get 1
              local.set 2
              local.get 3
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 6
            local.get 3
            memory.copy
          end
          local.get 2
          local.get 3
          i32.add
          i32.const 0
          i32.store8
          br 1 (;@2;)
        end
        local.get 2
        i32.const 357913941
        i32.ge_u
        if  ;; label = @3
          call $fn_230
          local.get 0
          i32.load offset=4
          local.set 2
        end
        local.get 5
        i64.const 357913941
        i64.store offset=24
        local.get 5
        i32.const 12
        i32.store offset=16
        local.get 5
        i32.const 8
        i32.add
        local.get 5
        i32.const 16
        i32.add
        local.get 2
        i32.const 1
        i32.add
        f64.const 0x1.8p+0 (;=1.5;)
        call $fn_220
        local.get 0
        i32.load offset=4
        local.set 2
        local.get 5
        i32.load offset=8
        local.get 1
        i32.load
        local.tee 6
        call $fn_218
        local.tee 3
        i32.const 2147483640
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 11
            i32.ge_u
            if  ;; label = @5
              local.get 3
              i32.const 7
              i32.or
              local.tee 4
              i32.const 1
              i32.add
              call $allocate_or_abort_207
              local.set 2
              local.get 1
              local.get 4
              i32.const 2147483647
              i32.sub
              i32.store offset=8
              local.get 1
              local.get 2
              i32.store
              local.get 1
              local.get 3
              i32.store offset=4
              br 1 (;@4;)
            end
            local.get 1
            local.get 3
            i32.store8 offset=11
            local.get 1
            local.set 2
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 6
          local.get 3
          memory.copy
        end
        i32.const 0
        local.set 1
        local.get 2
        local.get 3
        i32.add
        i32.const 0
        i32.store8
        local.get 5
        i64.load offset=8
        local.tee 7
        i32.wrap_i64
        local.set 3
        local.get 0
        i32.load offset=4
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 3
            local.get 1
            i32.const 12
            i32.mul
            local.tee 4
            i32.add
            local.tee 6
            local.get 0
            i32.load
            local.get 4
            i32.add
            local.tee 2
            i64.load align=4
            i64.store align=4
            local.get 6
            local.get 2
            i32.load offset=8
            i32.store offset=8
            local.get 2
            i64.const 0
            i64.store align=4
            local.get 2
            i32.const 0
            i32.store offset=8
            local.get 0
            i32.load
            local.get 4
            i32.add
            local.tee 2
            i32.load8_s offset=11
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.load offset=8
              drop
              local.get 2
              i32.load
              call $free
            end
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=4
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load8_u offset=8
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.load
          call $free_if_nonzero_208
        end
        local.get 0
        local.get 3
        i32.store
        local.get 0
        local.get 7
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 12
        i32.div_u
        i32.const 1
        i32.shl
        i32.const 1
        i32.or
        i32.store offset=8
      end
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=4
      local.get 5
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 3688
  ;; Public source: GrGLSLVaryingHandler::~GrGLSLVaryingHandler() | src/gpu/ganesh/GrSPIRVVaryingHandler.cpp (shared by several files) | match: exact
  ;; Initial table slot: 8837
  (func $fn_3688 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1850656
    i32.store
    local.get 0
    i32.const 256
    i32.add
    local.tee 1
    call $fn_1616
    local.get 1
    call $fn_520
    local.get 0
    i32.const 192
    i32.add
    local.tee 1
    call $fn_1616
    local.get 1
    call $fn_520
    local.get 0
    i32.const 128
    i32.add
    local.tee 1
    call $fn_1616
    local.get 1
    call $fn_520
    local.get 0
    i32.const -64
    i32.sub
    local.tee 1
    call $fn_1616
    local.get 1
    call $fn_520
    block  ;; label = @1
      local.get 0
      i32.const 8
      i32.add
      local.tee 6
      i32.load
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            i32.const 0
            local.get 1
            local.get 1
            i32.load offset=12
            i32.const 0
            i32.lt_s
            local.tee 3
            select
            local.set 1
            local.get 2
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.set 3
            br 2 (;@2;)
          end
          local.get 2
          i32.load offset=16
          local.tee 4
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 3
        br_if 1 (;@1;)
        block  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
            local.set 3
            local.get 1
            i32.load offset=16
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.set 1
              local.get 3
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
          end
          local.get 2
          i32.const 0
          local.get 3
          i32.const 0
          i32.ge_s
          select
          local.set 3
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=16
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        i32.const 0
        local.set 3
        local.get 1
        local.set 2
      end
      loop  ;; label = @2
        local.get 3
        local.set 5
        local.get 2
        i32.const 4
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          local.get 4
          i32.add
          call $fn_209
          drop
          local.get 4
          i32.const 12
          i32.sub
          local.tee 4
          i32.const 23
          i32.gt_s
          br_if 0 (;@3;)
        end
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 5
          i32.load offset=4
          local.tee 1
          if  ;; label = @4
            i32.const 0
            local.get 1
            local.get 1
            i32.load offset=12
            i32.const 0
            i32.lt_s
            local.tee 7
            select
            local.set 3
            local.get 5
            local.tee 2
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
          i32.const 0
          local.set 3
          local.get 5
          local.tee 2
          i32.load offset=16
          local.tee 4
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 7
        br_if 1 (;@1;)
        block  ;; label = @3
          loop  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            i32.const 0
            local.get 2
            local.get 2
            i32.load offset=12
            i32.const 0
            i32.lt_s
            local.tee 2
            select
            local.set 3
            local.get 1
            i32.load offset=16
            local.tee 4
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.set 1
              local.get 2
              br_if 4 (;@1;)
              br 1 (;@4;)
            end
          end
          local.get 1
          local.set 2
          br 1 (;@2;)
        end
        i32.const 0
        local.set 3
        local.get 1
        local.tee 2
        i32.load offset=16
        local.tee 4
        br_if 0 (;@2;)
      end
    end
    local.get 6
    call $fn_520
    local.get 6
    call $fn_520
    local.get 0)
  ;; Function 3689
  ;; Public source: GrGLProgramBuilder::computeCountsAndStrides(unsigned int, GrGeometryProcessor const&, bool) | src/gpu/ganesh/gl/builders/GrGLProgramBuilder.cpp | match: exact
  (func $fn_3689 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 2
    i32.load offset=16
    local.tee 5
    i32.store offset=1292
    local.get 0
    local.get 2
    i32.load offset=32
    local.tee 6
    i32.store offset=1296
    i32.const -1
    local.get 5
    local.get 6
    i32.add
    local.tee 5
    i32.const 4
    i32.shl
    local.get 5
    i32.const 268435455
    i32.gt_u
    select
    local.tee 5
    call $allocate_or_abort_207
    local.set 6
    local.get 5
    if  ;; label = @1
      local.get 6
      i32.const 0
      local.get 5
      memory.fill
    end
    local.get 0
    i32.load offset=1288
    local.set 5
    local.get 0
    local.get 6
    i32.store offset=1288
    local.get 5
    if  ;; label = @1
      local.get 5
      call $free
    end
    local.get 0
    local.get 2
    i32.load offset=20
    i32.store offset=1300
    local.get 4
    i32.const 36
    i32.add
    local.get 2
    i32.const 8
    i32.add
    call $fn_1426
    local.get 4
    i64.const 0
    i64.store offset=24 align=4
    local.get 4
    i32.const 0
    i32.store offset=32
    i32.const 0
    local.set 5
    block  ;; label = @1
      local.get 4
      i32.load offset=36
      local.get 4
      i32.load offset=24
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 36
          i32.add
          local.tee 8
          call $fn_1166
          local.get 0
          i32.load offset=1288
          local.get 5
          i32.const 4
          i32.shl
          i32.add
          local.tee 6
          local.get 4
          i32.load offset=12
          i32.store
          local.get 6
          local.get 4
          i32.load8_u offset=16
          i32.store8 offset=4
          local.get 4
          i32.load offset=20
          local.set 7
          local.get 6
          local.get 5
          i32.store offset=12
          local.get 6
          local.get 7
          i32.const 0
          local.get 7
          i32.const 1
          i32.ne
          select
          i32.store offset=8
          local.get 0
          i32.load offset=768
          i32.load offset=72
          i32.load offset=4
          local.tee 6
          i32.const 92
          i32.add
          local.get 1
          local.get 5
          local.get 4
          i32.load offset=8
          local.get 6
          i32.load offset=88
          call_indirect (type 6)
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 8
          call $fn_1165
          local.get 4
          i32.load offset=36
          local.get 4
          i32.load offset=24
          i32.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        i32.const 36
        i32.add
        local.tee 8
        call $fn_1166
        local.get 0
        i32.load offset=1288
        local.get 5
        i32.const 4
        i32.shl
        i32.add
        local.tee 6
        local.get 4
        i32.load offset=12
        i32.store
        local.get 6
        local.get 4
        i32.load8_u offset=16
        i32.store8 offset=4
        local.get 4
        i32.load offset=20
        local.set 7
        local.get 6
        local.get 5
        i32.store offset=12
        local.get 6
        local.get 7
        i32.const 0
        local.get 7
        i32.const 1
        i32.ne
        select
        i32.store offset=8
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        local.get 8
        call $fn_1165
        local.get 4
        i32.load offset=36
        local.get 4
        i32.load offset=24
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 2
    i32.load offset=36
    i32.store offset=1304
    local.get 4
    i32.const 36
    i32.add
    local.get 2
    i32.const 24
    i32.add
    call $fn_1426
    local.get 4
    i64.const 0
    i64.store offset=24 align=4
    local.get 4
    i32.const 0
    i32.store offset=32
    block  ;; label = @1
      local.get 4
      i32.load offset=36
      local.get 4
      i32.load offset=24
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          i32.const 8
          i32.add
          local.get 4
          i32.const 36
          i32.add
          local.tee 6
          call $fn_1166
          local.get 0
          i32.load offset=1288
          local.get 5
          i32.const 4
          i32.shl
          i32.add
          local.tee 2
          local.get 4
          i32.load offset=12
          i32.store
          local.get 2
          local.get 4
          i32.load8_u offset=16
          i32.store8 offset=4
          local.get 4
          i32.load offset=20
          local.set 3
          local.get 2
          local.get 5
          i32.store offset=12
          local.get 2
          local.get 3
          i32.const 0
          local.get 3
          i32.const 1
          i32.ne
          select
          i32.store offset=8
          local.get 0
          i32.load offset=768
          i32.load offset=72
          i32.load offset=4
          local.tee 2
          i32.const 92
          i32.add
          local.get 1
          local.get 5
          local.get 4
          i32.load offset=8
          local.get 2
          i32.load offset=88
          call_indirect (type 6)
          local.get 5
          i32.const 1
          i32.add
          local.set 5
          local.get 6
          call $fn_1165
          local.get 4
          i32.load offset=36
          local.get 4
          i32.load offset=24
          i32.ne
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        i32.const 36
        i32.add
        local.tee 3
        call $fn_1166
        local.get 0
        i32.load offset=1288
        local.get 5
        i32.const 4
        i32.shl
        i32.add
        local.tee 1
        local.get 4
        i32.load offset=12
        i32.store
        local.get 1
        local.get 4
        i32.load8_u offset=16
        i32.store8 offset=4
        local.get 4
        i32.load offset=20
        local.set 2
        local.get 1
        local.get 5
        i32.store offset=12
        local.get 1
        local.get 2
        i32.const 0
        local.get 2
        i32.const 1
        i32.ne
        select
        i32.store offset=8
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        local.get 3
        call $fn_1165
        local.get 4
        i32.load offset=36
        local.get 4
        i32.load offset=24
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 3690
  ;; Initial table slot: 8831
  (func $fn_3690 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1850620
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=1308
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
    i32.load offset=1288
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=1288
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free
    end
    local.get 0
    i32.const 1850552
    i32.store offset=1104
    local.get 0
    i32.load8_u offset=1280
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=1272
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 1192
    i32.add
    local.tee 1
    call $fn_1827
    local.get 1
    call $fn_520
    local.get 0
    i32.const 1112
    i32.add
    local.tee 1
    call $fn_1827
    local.get 1
    call $fn_520
    local.get 0
    i32.const 776
    i32.add
    call $fn_3688
    drop
    local.get 0
    call $fn_3897)
  ;; Function 3691
  ;; Public source: GrGLUniformHandler::getUniformVariable(GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>) const | src/gpu/ganesh/gl/GrGLUniformHandler.cpp | match: likely
  ;; Initial table slot: 8817, 8820, 8821
  (func $fn_3691 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 24
    i32.add
    local.set 0
    block  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load
        local.get 0
        i32.load offset=16
        local.tee 2
        if  ;; label = @3
          local.get 1
          i32.const 40
          i32.mul
          i32.const 24
          i32.add
          local.tee 4
          local.get 2
          i32.const 40
          i32.add
          i32.lt_s
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          i32.const 16
          i32.add
          i32.const 40
          i32.div_u
          i32.sub
          local.set 1
        end
        local.tee 0
        br_if 0 (;@2;)
      end
      unreachable
    end
    local.get 0
    local.get 4
    i32.add)
  ;; Function 3692
  ;; Public source: SkSL::GLSLCodeGenerator::~GLSLCodeGenerator() | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: exact
  ;; Initial table slot: 8810
  (func $fn_3692 (type 1) (param i32) (result i32)
    local.get 0
    i32.load8_s offset=143
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=140
      drop
      local.get 0
      i32.load offset=132
      call $free
    end
    local.get 0
    i32.const 1836984
    i32.store offset=100
    local.get 0
    i32.load8_s offset=131
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=128
      drop
      local.get 0
      i32.load offset=120
      call $free
    end
    local.get 0
    i32.const 104
    i32.add
    call $fn_341
    drop
    local.get 0
    i32.const 1836984
    i32.store offset=68
    local.get 0
    i32.load8_s offset=99
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=96
      drop
      local.get 0
      i32.load offset=88
      call $free
    end
    local.get 0
    i32.const 72
    i32.add
    call $fn_341
    drop
    local.get 0
    i32.const 1836984
    i32.store offset=36
    local.get 0
    i32.load8_s offset=67
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=64
      drop
      local.get 0
      i32.load offset=56
      call $free
    end
    local.get 0
    i32.const 40
    i32.add
    call $fn_341
    drop
    local.get 0
    i32.const 1850532
    i32.store
    local.get 0)
  ;; Function 3693
  ;; Public source: SkSL::GLSLCodeGenerator::writeFunctionDeclaration(SkSL::FunctionDeclaration const&) | src/sksl/codegen/SkSLGLSLCodeGenerator.cpp | match: close
  (func $fn_3693 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load offset=44
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=54
        br_if 0 (;@2;)
        local.get 2
        i32.load8_u offset=28
        i32.const 12
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=28
        i32.load8_u offset=26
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
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 2
            i32.const 115965
            local.get 2
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 2
        i32.const 114207
        i32.const 6
        local.get 2
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      call $fn_1152
      local.tee 2
      call $fn_218
      local.tee 5
      if  ;; label = @2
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
          loop  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 6
            i32.const 115965
            local.get 6
            i32.load
            i32.load offset=8
            call_indirect (type 2)
            local.get 3
            i32.const 1
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=148
            i32.lt_s
            br_if 0 (;@4;)
          end
        end
        local.get 0
        i32.load offset=32
        local.tee 3
        local.get 2
        local.get 5
        local.get 3
        i32.load
        i32.load offset=12
        call_indirect (type 4)
        local.get 0
        i32.const 0
        i32.store8 offset=152
      end
      local.get 4
      i32.const -64
      i32.sub
      local.tee 2
      local.get 0
      local.get 1
      i32.load offset=44
      call $fn_672
      local.get 4
      local.get 4
      i32.load offset=68
      local.get 4
      i32.load8_s offset=75
      local.tee 5
      local.get 5
      i32.const 0
      i32.lt_s
      local.tee 5
      select
      i32.store offset=92
      local.get 4
      local.get 4
      i32.load offset=64
      local.get 2
      local.get 5
      select
      i32.store offset=88
      local.get 4
      local.get 4
      i64.load offset=88 align=4
      i64.store offset=32
      local.get 0
      local.get 4
      i32.const 32
      i32.add
      call $fn_673
      local.get 4
      i32.load8_s offset=75
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 4
        i32.load offset=72
        drop
        local.get 4
        i32.load offset=64
        call $free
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
        local.set 3
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 2
          i32.const 115965
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 2)
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 0
          i32.load offset=148
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=32
      local.tee 2
      i32.const 115968
      i32.const 1
      local.get 2
      i32.load
      i32.load offset=12
      call_indirect (type 4)
    end
    local.get 0
    i32.const 0
    i32.store8 offset=152
    local.get 4
    i32.const -64
    i32.sub
    local.tee 2
    local.get 1
    call $fn_5412
    local.get 4
    local.get 4
    i32.load offset=68
    local.get 4
    i32.load8_s offset=75
    local.tee 5
    local.get 5
    i32.const 0
    i32.lt_s
    local.tee 5
    select
    i32.store offset=60
    local.get 4
    local.get 4
    i32.load offset=64
    local.get 2
    local.get 5
    select
    i32.store offset=56
    local.get 4
    local.get 4
    i64.load offset=56 align=4
    i64.store offset=24
    local.get 0
    local.get 4
    i32.const 24
    i32.add
    call $fn_673
    local.get 4
    i32.load8_s offset=75
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 4
      i32.load offset=72
      drop
      local.get 4
      i32.load offset=64
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=152
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=166
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=148
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 0
        i32.load offset=32
        local.tee 2
        i32.const 115965
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=148
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=32
    local.tee 2
    i32.const 111612
    i32.const 1
    local.get 2
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 0
    i32.const 0
    i32.store8 offset=152
    block  ;; label = @1
      i32.const 1853644
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853644
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.store offset=72
      local.get 4
      i64.const 0
      i64.store offset=64
      local.get 4
      i32.const 76
      i32.add
      i32.const 115773
      call $fn_862
      drop
      local.get 4
      i32.const -64
      i32.sub
      local.tee 2
      call $fn_919
      local.get 2
      call $fn_918
      i32.const 1853644
      i32.const 257
      i32.store16 align=1
    end
    local.get 4
    i32.const 1
    i32.store8 offset=55
    block  ;; label = @1
      local.get 1
      i32.load offset=36
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load8_u offset=55
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=32
          local.tee 5
          local.get 9
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 6
          block  ;; label = @4
            local.get 1
            i32.load8_u offset=54
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.load8_u offset=55
              i32.const 1
              i32.eq
              if (result i32)  ;; label = @6
                local.get 3
                i32.const 0
                i32.le_s
                br_if 3 (;@3;)
                local.get 5
                i32.load
              else
                i32.const 0
              end
              local.get 6
              i32.eq
              br_if 1 (;@4;)
            end
            i32.const 1853624
            i32.const 1853636
            local.get 2
            i32.const 1
            i32.and
            local.tee 2
            select
            i32.load
            i32.const 1853631
            i32.const 1853643
            local.get 2
            select
            i32.load8_s
            local.tee 5
            local.get 5
            i32.const 0
            i32.lt_s
            local.tee 5
            select
            local.tee 8
            if  ;; label = @5
              i32.const 1853620
              i32.const 1853632
              local.get 2
              select
              local.tee 2
              i32.load
              local.get 2
              local.get 5
              select
              local.set 2
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=166
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                i32.const 0
                local.set 3
                local.get 0
                i32.load offset=148
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 5
                  i32.const 115965
                  local.get 5
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 0
                  i32.load offset=148
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=32
              local.tee 5
              local.get 2
              local.get 8
              local.get 5
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              local.get 0
              i32.const 0
              i32.store8 offset=152
            end
            local.get 6
            i32.load offset=28
            local.set 2
            local.get 0
            i32.load offset=28
            i32.load8_u offset=39
            local.set 3
            i32.const 0
            local.set 5
            local.get 0
            local.get 6
            local.get 6
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            local.get 2
            i32.const -5
            i32.and
            local.get 2
            local.get 3
            select
            i32.const 0
            call $fn_1406
            local.get 6
            i32.load offset=20
            local.tee 2
            local.get 2
            i32.load
            i32.load offset=112
            call_indirect (type 1)
            if (result i32)  ;; label = @5
              local.get 2
              local.get 2
              i32.load
              i32.load offset=48
              call_indirect (type 1)
              local.set 3
              i32.const 4
              call $allocate_or_abort_207
              local.tee 5
              local.get 3
              i32.store
              local.get 2
              local.get 2
              i32.load
              i32.load offset=40
              call_indirect (type 1)
              local.set 2
              local.get 5
              i32.const 4
              i32.add
            else
              i32.const 0
            end
            local.set 8
            local.get 0
            local.get 2
            call $fn_1152
            local.tee 7
            call $fn_218
            local.tee 10
            if  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=152
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load8_u offset=166
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                i32.const 0
                local.set 3
                local.get 0
                i32.load offset=148
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 0
                  i32.load offset=32
                  local.tee 11
                  i32.const 115965
                  local.get 11
                  i32.load
                  i32.load offset=8
                  call_indirect (type 2)
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  local.get 0
                  i32.load offset=148
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              i32.load offset=32
              local.tee 3
              local.get 7
              local.get 10
              local.get 3
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              local.get 0
              i32.const 0
              i32.store8 offset=152
            end
            local.get 4
            i32.const -64
            i32.sub
            local.tee 3
            local.get 0
            local.get 2
            call $fn_672
            local.get 4
            local.get 4
            i32.load offset=68
            local.get 4
            i32.load8_s offset=75
            local.tee 2
            local.get 2
            i32.const 0
            i32.lt_s
            local.tee 2
            select
            i32.store offset=92
            local.get 4
            local.get 4
            i32.load offset=64
            local.get 3
            local.get 2
            select
            i32.store offset=88
            local.get 4
            local.get 4
            i64.load offset=88 align=4
            i64.store offset=16
            local.get 0
            local.get 4
            i32.const 16
            i32.add
            call $fn_673
            local.get 4
            i32.load8_s offset=75
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 4
              i32.load offset=72
              drop
              local.get 4
              i32.load offset=64
              call $free
            end
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=152
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              i32.load8_u offset=166
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              i32.const 0
              local.set 3
              local.get 0
              i32.load offset=148
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 0
                i32.load offset=32
                local.tee 2
                i32.const 115965
                local.get 2
                i32.load
                i32.load offset=8
                call_indirect (type 2)
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 0
                i32.load offset=148
                i32.lt_s
                br_if 0 (;@6;)
              end
            end
            local.get 0
            i32.load offset=32
            local.tee 2
            i32.const 115968
            i32.const 1
            local.get 2
            i32.load
            i32.load offset=12
            call_indirect (type 4)
            local.get 0
            i32.const 0
            i32.store8 offset=152
            block  ;; label = @5
              local.get 6
              i64.load offset=12 align=4
              i64.const 4294967296
              i64.ge_u
              if  ;; label = @6
                local.get 4
                i32.const 44
                i32.add
                local.get 6
                local.get 6
                i32.load
                i32.load offset=28
                call_indirect (type 2)
                local.get 4
                local.get 4
                i64.load offset=44 align=4
                i64.store offset=8
                local.get 0
                local.get 4
                i32.const 8
                i32.add
                call $fn_673
                br 1 (;@5;)
              end
              local.get 0
              i32.load offset=32
              local.tee 2
              i32.const 50315
              i32.const 17
              local.get 2
              i32.load
              i32.load offset=12
              call_indirect (type 4)
              local.get 0
              i32.const 0
              i32.store8 offset=152
              local.get 4
              i32.const -64
              i32.sub
              local.tee 3
              local.get 9
              call $fn_5903
              local.get 4
              i32.load offset=68
              local.get 4
              i32.load8_s offset=75
              local.tee 2
              local.get 2
              i32.const 0
              i32.lt_s
              local.tee 6
              select
              local.tee 7
              if (result i32)  ;; label = @6
                local.get 4
                i32.load offset=64
                local.get 3
                local.get 6
                select
                local.set 2
                block  ;; label = @7
                  local.get 0
                  i32.load8_u offset=152
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=166
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 3
                  local.get 0
                  i32.load offset=148
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=32
                    local.tee 6
                    i32.const 115965
                    local.get 6
                    i32.load
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 0
                    i32.load offset=148
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.load offset=32
                local.tee 3
                local.get 2
                local.get 7
                local.get 3
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 0
                i32.const 0
                i32.store8 offset=152
                local.get 4
                i32.load8_u offset=75
              else
                local.get 2
              end
              i32.extend8_s
              i32.const 0
              i32.ge_s
              br_if 0 (;@5;)
              local.get 4
              i32.load offset=72
              drop
              local.get 4
              i32.load offset=64
              call $free
            end
            local.get 5
            local.get 8
            i32.ne
            if  ;; label = @5
              local.get 0
              i32.load8_u offset=152
              local.set 3
              local.get 5
              local.set 2
              loop  ;; label = @6
                local.get 2
                i32.load
                local.set 6
                block  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=166
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 3
                  local.get 0
                  i32.load offset=148
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=32
                    local.tee 7
                    i32.const 115965
                    local.get 7
                    i32.load
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 0
                    i32.load offset=148
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.load offset=32
                local.tee 3
                i32.const 70310
                i32.const 1
                local.get 3
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                local.get 0
                i32.const 0
                i32.store8 offset=152
                block  ;; label = @7
                  local.get 6
                  i32.const -1
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -64
                  i32.sub
                  local.tee 7
                  local.get 6
                  call $fn_383
                  local.get 4
                  i32.load offset=68
                  local.get 4
                  i32.load8_s offset=75
                  local.tee 3
                  local.get 3
                  i32.const 0
                  i32.lt_s
                  local.tee 6
                  select
                  local.tee 10
                  if (result i32)  ;; label = @8
                    local.get 4
                    i32.load offset=64
                    local.get 7
                    local.get 6
                    select
                    local.set 6
                    block  ;; label = @9
                      local.get 0
                      i32.load8_u offset=152
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load8_u offset=166
                      i32.const 1
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 3
                      local.get 0
                      i32.load offset=148
                      i32.const 0
                      i32.le_s
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 0
                        i32.load offset=32
                        local.tee 7
                        i32.const 115965
                        local.get 7
                        i32.load
                        i32.load offset=8
                        call_indirect (type 2)
                        local.get 3
                        i32.const 1
                        i32.add
                        local.tee 3
                        local.get 0
                        i32.load offset=148
                        i32.lt_s
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 0
                    i32.load offset=32
                    local.tee 3
                    local.get 6
                    local.get 10
                    local.get 3
                    i32.load
                    i32.load offset=12
                    call_indirect (type 4)
                    local.get 0
                    i32.const 0
                    i32.store8 offset=152
                    local.get 4
                    i32.load8_u offset=75
                  else
                    local.get 3
                  end
                  i32.extend8_s
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=72
                    drop
                    local.get 4
                    i32.load offset=64
                    call $free
                  end
                  local.get 0
                  i32.load8_u offset=152
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load8_u offset=166
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 3
                  local.get 0
                  i32.load offset=148
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 0
                    i32.load offset=32
                    local.tee 6
                    i32.const 115965
                    local.get 6
                    i32.load
                    i32.load offset=8
                    call_indirect (type 2)
                    local.get 3
                    i32.const 1
                    i32.add
                    local.tee 3
                    local.get 0
                    i32.load offset=148
                    i32.lt_s
                    br_if 0 (;@8;)
                  end
                end
                local.get 0
                i32.load offset=32
                local.tee 3
                i32.const 70302
                i32.const 1
                local.get 3
                i32.load
                i32.load offset=12
                call_indirect (type 4)
                i32.const 0
                local.set 3
                local.get 0
                i32.const 0
                i32.store8 offset=152
                local.get 2
                i32.const 4
                i32.add
                local.tee 2
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            i32.const 0
            local.set 2
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            call $free
          end
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 1
          i32.load offset=36
          local.tee 3
          i32.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      unreachable
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=152
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=166
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=148
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 0
        i32.load offset=32
        local.tee 1
        i32.const 115965
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 2)
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=148
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=32
    local.tee 1
    i32.const 111313
    i32.const 1
    local.get 1
    i32.load
    i32.load offset=12
    call_indirect (type 4)
    local.get 0
    i32.const 0
    i32.store8 offset=152
    local.get 4
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 3694
  (func $fn_3694 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 6
    i32.const 12
    i32.add
    call $fn_2461
    local.tee 4
    if  ;; label = @1
      local.get 1
      local.get 4
      local.get 6
      i32.load offset=12
      call $fn_1392
    end
    local.get 0
    local.get 2
    call $fn_5097
    local.get 6
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 6
    i32.const 12
    i32.add
    call $fn_2461
    local.tee 2
    if  ;; label = @1
      local.get 1
      i32.const 24
      i32.add
      local.get 2
      local.get 6
      i32.load offset=12
      call $fn_1392
    end
    local.get 0
    i32.const 4
    call $fn_906
    drop
    local.get 0
    call $fn_541
    local.set 2
    block  ;; label = @1
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_541
      if  ;; label = @2
        local.get 0
        call $fn_541
        local.set 2
        local.get 3
        i32.load
        local.get 2
        i32.store8 offset=3
        local.get 0
        call $fn_541
        local.set 2
        local.get 3
        i32.load
        local.get 2
        i32.store8
        local.get 0
        call $fn_541
        local.set 2
        local.get 3
        i32.load
        local.get 2
        i32.store8 offset=1
        local.get 0
        call $fn_541
        local.set 2
        local.get 3
        i32.load
        local.get 2
        i32.store8 offset=35
      end
      block  ;; label = @2
        local.get 0
        call $fn_269
        local.tee 4
        local.get 3
        i32.const 4
        i32.add
        local.tee 5
        i32.load offset=4
        local.tee 2
        i32.gt_s
        if  ;; label = @3
          local.get 5
          local.get 4
          local.get 2
          if (result i32)  ;; label = @4
            local.get 2
          else
            local.get 5
            local.get 4
            f64.const 0x1p+0 (;=1;)
            call $fn_5326
            local.get 5
            i32.load offset=4
          end
          i32.sub
          local.tee 2
          f64.const 0x1.8p+0 (;=1.5;)
          call $fn_5326
          local.get 5
          local.get 5
          i32.load offset=4
          local.tee 4
          local.get 2
          i32.add
          i32.store offset=4
          local.get 2
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 2
          i32.const 12
          i32.mul
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 5
          i32.load
          local.get 4
          i32.const 12
          i32.mul
          i32.add
          i32.const 0
          local.get 2
          memory.fill
          br 1 (;@2;)
        end
        local.get 2
        local.get 4
        i32.le_s
        br_if 0 (;@2;)
        local.get 4
        local.get 2
        i32.sub
        local.set 8
        local.get 2
        local.set 4
        block  ;; label = @3
          loop  ;; label = @4
            local.get 4
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            local.get 2
            local.get 4
            i32.lt_s
            br_if 1 (;@3;)
            local.get 5
            i32.load
            local.get 4
            i32.const 1
            i32.sub
            local.tee 4
            i32.const 12
            i32.mul
            i32.add
            local.tee 7
            i32.load8_s offset=11
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 7
              i32.load offset=8
              drop
              local.get 7
              i32.load
              call $free
              local.get 5
              i32.load offset=4
              local.set 2
            end
            local.get 4
            local.get 2
            local.get 8
            i32.add
            local.tee 7
            i32.gt_s
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 7
          i32.store offset=4
          br 1 (;@2;)
        end
        unreachable
      end
      local.get 3
      i32.load offset=8
      local.tee 4
      if  ;; label = @2
        local.get 3
        i32.load offset=4
        local.tee 2
        local.get 4
        i32.const 12
        i32.mul
        i32.add
        local.set 4
        loop  ;; label = @3
          local.get 6
          i32.const 0
          i32.store offset=8
          local.get 0
          local.get 6
          i32.const 8
          i32.add
          call $fn_2461
          local.tee 5
          if  ;; label = @4
            local.get 2
            local.get 5
            local.get 6
            i32.load offset=8
            call $fn_1392
          end
          local.get 2
          i32.const 12
          i32.add
          local.tee 2
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      local.get 0
      call $fn_541
      i32.store8 offset=16
    end
    i32.const 1
    local.set 2
    local.get 0
    i32.load8_u offset=97
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_s offset=11
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 1
          i32.load
          i32.const 0
          i32.store8
          local.get 1
          i32.const 0
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.store8 offset=11
        local.get 1
        i32.const 0
        i32.store8
      end
      local.get 1
      local.get 1
      i32.load offset=12
      i32.store offset=16
      block  ;; label = @2
        local.get 1
        i32.load8_s offset=35
        i32.const 0
        i32.ge_s
        if  ;; label = @3
          local.get 1
          i32.const 0
          i32.store8 offset=35
          local.get 1
          i32.const 0
          i32.store8 offset=24
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=24
        i32.const 0
        i32.store8
        local.get 1
        i32.const 0
        i32.store offset=28
      end
      local.get 1
      local.get 1
      i32.load offset=36
      i32.store offset=40
      local.get 0
      i32.load8_u offset=97
      i32.const 1
      i32.xor
      local.set 2
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    i32.const 1
    i32.and)
  ;; Function 3695
  ;; Public source: SkTDStorage::calculateSizeOrDie(int)::$_0::operator()() const | src/core/SkTDArray.cpp | match: likely
  (func $fn_3695 (type 25)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    i32.const 220
    i32.store offset=4
    local.get 0
    i32.const 69389
    i32.store offset=8
    local.get 0
    i32.const 43074
    i32.store
    i32.const 125774
    local.get 0
    call $fn_231
    unreachable)
  ;; Function 3696
  (func $fn_3696 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 6
    i64.load align=4
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          i32.load
          local.tee 6
          i32.const 34036
          i32.le_s
          if  ;; label = @4
            local.get 6
            i32.eqz
            br_if 3 (;@1;)
            local.get 6
            i32.const 3553
            i32.ne
            br_if 1 (;@3;)
            i32.const 1
            local.set 6
            br 3 (;@1;)
          end
          local.get 6
          i32.const 34037
          i32.eq
          br_if 1 (;@2;)
          local.get 6
          i32.const 36197
          i32.ne
          br_if 0 (;@3;)
          i32.const 3
          local.set 6
          br 2 (;@1;)
        end
        unreachable
      end
      i32.const 2
      local.set 6
    end
    block  ;; label = @1
      local.get 5
      i32.load
      local.tee 8
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 1849468
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 8
      i32.const 1
      i32.atomic.rmw.add
      drop
      local.get 7
      i32.const 1849468
      i32.store offset=8
      local.get 8
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 7
    local.get 4
    v128.load align=4
    v128.store offset=12 align=4
    local.get 7
    local.get 8
    i32.store offset=28
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.const 1
    i32.store8
    local.get 9
    i64.const 9223372002495037440
    i64.lt_u
    if  ;; label = @1
      local.get 9
      i64.const 32
      i64.shr_u
      local.tee 10
      i32.wrap_i64
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          local.get 9
          i64.const 47244640256
          i64.ge_u
          if  ;; label = @4
            local.get 1
            i32.const 7
            i32.or
            local.tee 2
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 5
            local.get 0
            local.get 2
            i32.const 2147483647
            i32.sub
            i32.store offset=20
            local.get 0
            local.get 5
            i32.store offset=12
            local.get 0
            local.get 1
            i32.store offset=16
            br 1 (;@3;)
          end
          local.get 0
          i32.const 12
          i32.add
          local.set 5
          local.get 0
          local.get 10
          i64.store8 offset=23
          local.get 9
          i64.const 4294967296
          i64.lt_u
          br_if 1 (;@2;)
        end
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        local.get 9
        i32.wrap_i64
        local.get 1
        memory.copy
      end
      local.get 1
      local.get 5
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      i32.const 1849468
      i32.store offset=40
      local.get 0
      local.get 6
      i32.store offset=32
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      local.get 3
      i32.store8 offset=24
      local.get 0
      local.get 7
      v128.load offset=12 align=4
      v128.store offset=44 align=4
      block  ;; label = @2
        local.get 7
        i32.load offset=28
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=216
          local.get 0
          i32.const 0
          i32.store offset=60
          br 1 (;@2;)
        end
        local.get 1
        i32.const 1
        i32.atomic.rmw.add
        drop
        local.get 0
        i32.const 1
        i32.store8 offset=216
        local.get 0
        local.get 1
        i32.store offset=60
        local.get 1
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        call $free
      end
      block  ;; label = @2
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 8
        call $free
      end
      local.get 7
      i32.const 32
      i32.add
      global.set 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 3697
  (func $fn_3697 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    if  ;; label = @1
      block  ;; label = @2
        i32.const 1868560
        i32.atomic.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        i32.const 1868560
        call $fn_215
        i32.eqz
        br_if 0 (;@2;)
        i32.const 28
        call $allocate_or_abort_207
        local.tee 1
        i32.const 0
        i32.store offset=12
        local.get 1
        i64.const 0
        i64.store offset=4 align=4
        local.get 1
        i32.const 4
        i32.store
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 1
        i32.const 0
        i32.store8 offset=20
        local.get 1
        i32.const 1
        i32.store offset=16
        i32.const 1868556
        local.get 1
        i32.store
        i32.const 1868560
        i32.const 257
        i32.store16 align=1
      end
      i32.const 1868556
      i32.load
      local.tee 1
      i32.const 16
      i32.add
      local.set 2
      local.get 1
      i32.const 1
      i32.atomic.rmw.sub offset=16
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 2
        call $fn_253
      end
      local.get 0
      i32.const 36
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        local.set 6
        loop  ;; label = @3
          local.get 6
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 3
          i32.eq
          if  ;; label = @4
            local.get 1
            local.get 5
            call $via_path_contains_1066
            br 2 (;@2;)
          end
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 2
        i32.const 1
        call $fn_255
      end
      local.get 3
      i32.const 12
      i32.add
      call $fn_339
      drop
      local.get 3
      i32.load8_u offset=8
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 3
        i32.load
        call $free_if_nonzero_208
      end
      local.get 0
      i32.load offset=20
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=20
      local.get 2
      if  ;; label = @2
        local.get 2
        i32.const 4
        i32.sub
        local.tee 7
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 2
          local.get 1
          i32.const 5
          i32.shl
          i32.add
          local.set 1
          loop  ;; label = @4
            local.get 1
            i32.const 32
            i32.sub
            local.tee 3
            i32.load
            if  ;; label = @5
              local.get 1
              i32.const 12
              i32.sub
              local.set 6
              local.get 1
              i32.const 8
              i32.sub
              i32.load
              local.tee 4
              if  ;; label = @6
                local.get 6
                i32.load
                local.tee 5
                local.get 4
                i32.const 2
                i32.shl
                i32.add
                local.set 8
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load
                    local.tee 4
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
                  i32.const 4
                  i32.add
                  local.tee 5
                  local.get 8
                  i32.lt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 1
              i32.const 4
              i32.sub
              i32.load8_u
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 6
                i32.load
                call $free_if_nonzero_208
              end
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 3
            local.tee 1
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        call $free
      end
      local.get 0
      call $free
    end)
  ;; Function 3698
  ;; Public source: GrThreadSafeCache::dropUniqueRefs(GrResourceCache*) | src/gpu/ganesh/GrThreadSafeCache.cpp | match: likely
  (func $fn_3698 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.const 1
    i32.atomic.rmw8.xchg_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      call $fn_435
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.set 6
      local.get 2
      i32.load offset=8
      local.set 3
      local.get 1
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=72
              local.tee 3
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 2
                i32.load offset=60
                i32.atomic.load offset=4
                i32.const 1
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 3
              i32.const 2
              i32.ne
              br_if 1 (;@4;)
              local.get 2
              i32.load offset=60
              i32.atomic.load
              i32.const 1
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 6
            local.get 2
            i32.const 16
            i32.add
            call $fn_2732
            local.get 2
            i32.load offset=12
            local.set 3
            block  ;; label = @5
              local.get 2
              i32.load offset=8
              local.tee 4
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.store offset=12
                br 1 (;@5;)
              end
              local.get 0
              local.get 3
              i32.store offset=16
            end
            block  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 3
                local.get 4
                i32.store offset=8
                br 1 (;@5;)
              end
              local.get 0
              local.get 4
              i32.store offset=20
            end
            local.get 2
            i64.const 0
            i64.store offset=8
            local.get 2
            call $fn_1828
            local.get 2
            local.get 0
            i32.load offset=5160
            i32.store offset=12
            local.get 0
            local.get 2
            i32.store offset=5160
          end
          local.get 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=8
          local.set 3
          local.get 1
          local.set 2
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 1
      i32.load offset=84
      local.get 1
      i32.load offset=72
      i32.le_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=72
            local.tee 4
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.load offset=60
              i32.atomic.load offset=4
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 4
            i32.const 2
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=60
            i32.atomic.load
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 6
          local.get 2
          i32.const 16
          i32.add
          call $fn_2732
          local.get 2
          i32.load offset=12
          local.set 4
          block  ;; label = @4
            local.get 2
            i32.load offset=8
            local.tee 5
            if  ;; label = @5
              local.get 5
              local.get 4
              i32.store offset=12
              br 1 (;@4;)
            end
            local.get 0
            local.get 4
            i32.store offset=16
          end
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 4
              local.get 5
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get 0
            local.get 5
            i32.store offset=20
          end
          local.get 2
          i64.const 0
          i64.store offset=8
          local.get 2
          call $fn_1828
          local.get 2
          local.get 0
          i32.load offset=5160
          i32.store offset=12
          local.get 0
          local.get 2
          i32.store offset=5160
        end
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        local.tee 2
        i32.load offset=8
        local.set 3
        local.get 1
        i32.load offset=84
        local.get 1
        i32.load offset=72
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.atomic.store8)
  ;; Function 3699
  (func $fn_3699 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 1
    i32.atomic.rmw8.xchg_u
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      call $fn_435
    end
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.load offset=12
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=12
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
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=12
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 0
          local.get 3
          i32.store offset=16
        end
        block  ;; label = @3
          local.get 3
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store offset=20
        end
        local.get 1
        i64.const 0
        i64.store offset=8
        local.get 1
        call $fn_1828
        local.get 1
        local.get 0
        i32.load offset=5160
        i32.store offset=12
        local.get 0
        local.get 1
        i32.store offset=5160
        local.get 0
        i32.load offset=16
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.atomic.store8)
